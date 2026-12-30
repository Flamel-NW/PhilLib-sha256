// Exercise the old interface in Lean, including the original explicit binder
// order. No level arguments are supplied at old call sites. The new calls pin
// each universe and test independent choices in both orders for individuals.
import assert from 'node:assert/strict';
import {spawnSync} from 'node:child_process';
import {createHash} from 'node:crypto';
import {load,read,validateAPI} from './Catalog.mjs';
import {oldWorlds,liftWorlds} from './Worlds.mjs';

assert.equal(createHash('sha256').update(JSON.stringify(oldWorlds)).digest('hex'),
  '0e2a539e2c0ff156be64a0db9a24191d936aaad7ff0a22b7e3506256b3aaf1c8',
  'Review the previous world signatures before changing the contract');
assert.equal(oldWorlds.toolchain,read('lean-toolchain').trim());
const entries=Object.entries(oldWorlds.public);
const api=load('.lake/phillib-api.json');
validateAPI(api,oldWorlds);
for(const [file,count] of [['api-0.2.0',90],['foundation-contract',39]]){
  const baseline=load('catalog/'+file+'.json');
  const common=entries.filter(([name])=>Object.hasOwn(baseline.public,name));
  assert.equal(common.length,count,file);
  for(const [name,def] of common)assert.deepEqual(def,baseline.public[name]);
}
// Fail closed for a missing type level and for a newly coupled individual type.
for(const [name,mutate] of [
  ['PhilLib.Intension',s=>s.replace(/Type u$/, 'Type')],
  ['PhilLib.Quantified.All',s=>s.replace('D : Type v','D : Type u')],
  ['PhilLib.Box',s=>s.replace('{W : Type u}', '(W : Type u)')]]){
  assert.throws(()=>validateAPI(api.map(r=>r.name===name?{...r,explicitSig:mutate(r.explicitSig)}:r),
    oldWorlds),/Public API changed/);
}

function typeOf(signature) {
  const s=signature.slice(signature.indexOf(' ')+1);
  let depth=0;
  for(let i=0;i<s.length;i++){
    if('([{'.includes(s[i]))depth++;
    if(')]}'.includes(s[i]))depth--;
    if(!depth && s.slice(i,i+3)===' : ')return '∀ '+s.slice(0,i)+', '+s.slice(i+3);
  }
  throw Error('Missing result type in '+signature);
}

const modules=[...new Set(entries.map(([,r])=>r[0]))];
let previous=0,large=0;
for(const mod of modules){
  // Printed telescope names are part of the contract even on nondependent arrows.
  const tests=['import '+mod, 'set_option autoImplicit false', 'set_option linter.unusedVariables false'];
  for(const [name,[owner,,sig]] of entries){
    if(mod!==owner)continue;
    tests.push('example : '+typeOf(sig)+' := @'+name);
    previous++;
    const lifted=liftWorlds(name,sig);
    const two=lifted.startsWith(name+'.{u, v}');
    assert.ok(two||lifted.startsWith(name+'.{u}'));
    const body=typeOf(lifted.replace(two?'.{u, v}':'.{u}',''));
    for(const [u,v] of two?[[0,1],[1,0],[1,2]]:[[1,0]]){
      const type=body.replaceAll('Type (max u v)','Type '+Math.max(u,v))
        .replaceAll('Type u','Type '+u).replaceAll('Type v','Type '+v);
      tests.push('example : '+type+' := @'+name+'.{'+(two?u+', '+v:u)+'}');
      large++;
    }
  }
  const run=spawnSync('lean',['--stdin','-DwarningAsError=true'],{input:tests.join('\n')+'\n',encoding:'utf8'});
  if(run.error)throw run.error;
  if(run.status!==0)throw Error(mod+'\n'+run.stdout+run.stderr);
}
console.log('Verified %d prior world signatures by elaboration and %d larger or mixed-universe specializations in %d modules.',
  previous,large,modules.length);
