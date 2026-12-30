// Run inside 'lake env'. Each block is a standalone Lean client.
import {spawnSync} from 'node:child_process';
import {readdirSync} from 'node:fs';
import {read} from './Catalog.mjs';

const guides=['README.md', ...readdirSync('docs',{recursive:true}).sort().filter(f=>f.endsWith('.md') &&
  !['API.md','Comparisons.md','Theorems.md'].includes(f)).map(f=>'docs/'+f)];
let count=0;
for (const path of guides) {
  for (const m of read(path).matchAll(/^\x60{3}lean\n([\s\S]*?)^\x60{3}/gm)) {
    const result=spawnSync('lean',['-DautoImplicit=false','-DwarningAsError=true','--stdin'],{input:m[1], encoding:'utf8'});
    if(result.error) throw result.error;
    if(result.status!==0)throw Error('Lean example in '+path+'\n'+result.stdout+result.stderr);
    count++;
  }
}
if(!count) throw Error('No Lean examples');
console.log('Compiled %d independent Lean documentation examples.', count);
