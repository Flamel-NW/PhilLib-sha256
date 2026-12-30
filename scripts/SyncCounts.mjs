// Only the marked numerical phrases change. Read the same inputs as the index.
import assert from 'node:assert/strict';
import {readdirSync,writeFileSync} from 'node:fs';
import {catalog,read} from './Catalog.mjs';
import {exampleCount} from './ClientChecks.mjs';
import {vocabularyData} from './Vocabulary.mjs';

const write=process.argv[2]==='--write';
assert.ok(process.argv.length===2 || (write && process.argv.length===3),
  'Usage: node scripts/SyncCounts.mjs [--write]');
const db=catalog();
const examples=readdirSync('PhilLibTest',{recursive:true}).filter(f=>f.endsWith('.lean'))
  .reduce((total,path)=>total+exampleCount(read('PhilLibTest/'+path)),0);
const {overlaps}=vocabularyData(db);
const count=kind=>db.comparisons.filter(c=>c.kind===kind).length;
const update=new Map();
function sync(file,phrases){
  let text=read(file);
  for(const [pattern,next] of phrases){
    const match=text.match(pattern);
    assert.ok(match && match.length===1,'Expected one count in '+file+' matching '+pattern);
    text=text.replace(pattern,next);
  }
  if(text!==read(file))update.set(file,text);
}
sync('README.md',[
  [/\d+ topic modules, \d+ named theorems and \d+ regression examples/g,
    db.names.length+' topic modules, '+db.theorems.length+' named theorems and '+examples+' regression examples'],
  [/search \d+ declarations by name/g,'search '+db.rows.length+' declarations by name'],
  [/\d+ names shared by \d+ declarations/g,
    overlaps.length+' names shared by '+overlaps.flatMap(g=>g.terms).length+' declarations'],
  [/classifies all \d+ theorems in \d+ groups/g,
    'classifies all '+db.theorems.length+' theorems in '+db.groups.length+' groups'],
  [/links \d+ comparisons to \d+ Lean tests/g,
    'links '+db.limits.size+' comparisons to '+db.inputs.limits.examples.size+' Lean tests'],
  [/remaining \d+ comparisons to \d+ tests/g,
    'remaining '+db.implicit.size+' comparisons to '+db.inputs.implicit.examples.size+' tests'],
  [/\d+ comparison results/g,db.comparisons.length+' comparison results'],
  ...Object.entries({Equivalent:'equivalences',Strict:'strict implications',Conflict:'binary conflicts',
    Trilemma:'three-way conflicts',Independent:'independence results'})
    .map(([kind,label])=>[new RegExp('\\d+ '+label,'g'),count(kind)+' '+label])
]);
if(update.size && !write)
  throw Error('Run node scripts/SyncCounts.mjs --write for '+[...update.keys()].join(', '));
for(const [file,text] of update)writeFileSync(file,text);
console.log('Verified topic, signature, example, vocabulary, attribution and comparison totals. Updated %d files.',update.size);
