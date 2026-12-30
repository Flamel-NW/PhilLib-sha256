// Install the published walkthrough only into a new local exercise copy.
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {copyFileSync,mkdirSync,mkdtempSync,writeFileSync} from 'node:fs';
import {dirname,join,resolve} from 'node:path';
import {read} from './Catalog.mjs';
import {manifest} from './Snapshot.mjs';

const check=process.argv[2]==='--check';
assert.ok(process.argv.length===2 || (check && process.argv.length===3),
  'Usage: node scripts/TryTopic.mjs [--check]');
const guide=read('docs/ContributeTopic.md');
function block(language){
  const fence=String.fromCharCode(96).repeat(3);
  const parts=guide.split(fence+language+'\n');
  assert.equal(parts.length,2,'Expected one '+language+' block');
  return parts[1].split('\n'+fence)[0]+'\n';
}
const parts=block('lean').split('-- Client section\n');
assert.equal(parts.length,2);
const record=JSON.parse(block('json'));
const name='Logic.EmptyAccess';
const extra=new Map([
  ['PhilLib/Logic/EmptyAccess.lean',parts[0].trimEnd()+'\n'],
  ['PhilLibTest/Logic/EmptyAccess.lean','import PhilLib.'+name+'\n\n'+parts[1]],
  ['catalog/topics/'+name+'.json',JSON.stringify(record,null,2)+'\n']
]);
const files=manifest('.');
assert.ok(files.every(([file])=>!extra.has(file)),'The exercise is already installed');
mkdirSync('.lake',{recursive:true});
const root=mkdtempSync(resolve('.lake','topic-'));
for(const [file] of files){
  const dst=join(root,file);
  mkdirSync(dirname(dst),{recursive:true});
  if(file==='PhilLib/Logic.lean'||file==='PhilLibTest.lean'){
    const prefix=file==='PhilLibTest.lean'?'PhilLibTest':'PhilLib';
    writeFileSync(dst,'import '+prefix+'.'+name+'\n'+read(file),{flag:'wx'});
  }else copyFileSync(file,dst);
}
for(const [file,body] of extra){
  const dst=join(root,file);
  mkdirSync(dirname(dst),{recursive:true});
  writeFileSync(dst,body,{flag:'wx'});
}
console.log('Exercise copy',root);
if(!check){
  console.log('Run the verification steps in docs/ContributeTopic.md inside this copy.');
}else{
  const env={...process.env};
  for(const key of ['LEAN_PATH','LEAN_SRC_PATH','LAKE_HOME','LAKE_PKG_URL_MAP'])delete env[key];
  const steps=['lake build','lake test','lake env lean scripts/Index.lean',
    'node scripts/SyncCounts.mjs --write','node scripts/BuildDocs.mjs --check',
    'node scripts/CheckCatalog.mjs','node scripts/CheckTopics.mjs','node scripts/CheckPaths.mjs --source'];
  // Compare to the guide, but execute only the allowlisted commands above.
  assert.deepEqual(block('sh').trim().split('\n'),steps,'Walkthrough commands changed');
  for(const step of steps){
    const [cmd,...args]=step.split(' ');
    console.log(step);
    execFileSync(cmd==='node'?process.execPath:cmd,args,{cwd:root,env,stdio:'inherit'});
  }
  const key=record.readings[0].results[0].name;
  const expected={'API.md':record.boundary.term,'Theorems.md':key,'Audit.md':key,
    'Derivations.md':key.slice('PhilLib.'.length)};
  for(const [view,entry] of Object.entries(expected)){
    assert.ok(read(join(root,'docs',view)).includes(entry),'Missing '+entry+' in '+view);
  }
  console.log('Verified the full topic exercise in its isolated copy.');
}
