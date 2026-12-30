// Exercise the contributor route without changing a checkout or a review.
import assert from 'node:assert/strict';
import {clientLines,exampleCount} from './ClientChecks.mjs';
import {catalog,load,matchReadings,read} from './Catalog.mjs';
import {topicInputs,topicRecords} from './Topics.mjs';

const db=catalog();
const records=topicRecords(load);
const chosen='PhilLib.Logic.SuccessorTests';
const path='PhilLibTest/Logic/SuccessorTests.lean';
const sample=records.find(x=>x.module===chosen);
assert.equal(db.inputs.files.get(chosen),sample.path);
assert.ok(read('docs/Audit.md').includes('(../'+sample.path+')'));
for(const {module,record} of records){
  for(const group of record.readings){
    const key=group.results[0].name;
    assert.equal(db.linked.get(key).module,module);
    for(const {name,origin} of group.results){
      assert.equal(db.originByName.get(name).role,origin);
      assert.equal(db.linked.get(name),db.linked.get(key));
    }
    for(const id of group.topics)assert.ok(db.register.subjects.get(key).includes(id));
  }
  for(const item of record.comparisons??[]){
    assert.notEqual(db.implicit.has(item.theorem),db.limits.has(item.theorem));
    const entry=db.implicit.get(item.theorem)??db.limits.get(item.theorem);
    assert.deepEqual(entry.probes.map(p=>p.id),item.probes);
    assert.ok(entry.probes.every(p=>p.url.startsWith('../PhilLibTest/'+module.split('.').slice(1).join('/')+'.lean#L')));
  }
}
const mutate=(change,client=s=>s)=>{
  const copy=structuredClone(records);
  change(copy.find(x=>x.module===chosen).record,copy);
  return topicInputs(load,f=>f===path?client(read(f)):read(f),db.rows,copy);
};
assert.throws(()=>mutate((r,xs)=>xs.push(sample)),/Duplicate topic/);
assert.throws(()=>mutate(r=>r.readings[0].results[0].origin=''),/Declare a name and origin/);
assert.throws(()=>mutate(r=>r.reviewed=true),/Unexpected field/);
assert.throws(()=>mutate(r=>r.readings[0].topics=['absent']),/Unknown theory/);
assert.throws(()=>mutate(r=>r.readings[0].results[0].origin='adapted'),/primary source/);
assert.throws(()=>mutate(r=>r.readings[0].evidence.supplement='lewis-1973'),/source or context/);
assert.throws(()=>mutate(r=>r.readings[0].evidence.source='lewis-1973'),/Use context/);
assert.throws(()=>mutate(r=>delete r.readings[1].evidence.passage),/Missing passage/);
assert.throws(()=>mutate(r=>r.comparisons.pop()),/Document assumptions/);
assert.throws(()=>mutate(r=>r.comparisons.push(r.comparisons[0])),/Unexpected comparison/);
assert.throws(()=>mutate(r=>r.comparisons[0].test='Changed class'),/Unexpected field/);
assert.throws(()=>mutate(r=>r.comparisons[2].term='Other'),/Unexpected field/);
assert.throws(()=>mutate(r=>r.comparisons[0].probes=['absent']),/Unknown client probe/);
assert.throws(()=>mutate(()=>{},s=>s.replace('import '+chosen,'import PhilLib')),/direct topic import/);
assert.throws(()=>mutate(()=>{},s=>s+'\n-- Extra\n-- probe: unlinked\nexample : True := trivial\n'),/Unlinked/);
assert.throws(()=>mutate(()=>{},s=>s.replace('-- probe: sr_limit','-- probe: sr_two_rows')),/duplicate probe/);
assert.throws(()=>mutate(()=>{},s=>s.replace('-- probe: sr_limit','-- probe: sr_limit\n')),/precede an example/);
assert.throws(()=>matchReadings(mutate(r=>r.readings[0].results.pop()).groups,db.rows),/Missing reading/);

assert.throws(()=>mutate(()=>{},s=>s.replace('-- probe: sr_limit','/- /- nested -/\n-- probe: sr_limit')
  .replace('-- The two constant tests','-/\n-- The two constant tests')),/Unknown client probe sr_limit/);
assert.throws(()=>mutate(()=>{},s=>'/-\n'+s.split('\n')[0]+'\n-/\n'+s.slice(s.indexOf('\n'))),/direct topic import/);
const client='-- /- annotation\n/- /- nested -/\nexample : False := by skip\n-/\nexample : True := trivial\n';
assert.equal(exampleCount(client),1);
assert.equal(clientLines(client)[4],'example : True := trivial');
assert.equal(exampleCount('def t := "/-"\nexample : True := trivial\n'),1);

// A module with no comparison requires no probe labels or concept family.
// Keep the fixture out of the compiled catalog and all public attribution data.
const module='PhilLib.Logic.ExampleOnly';
const name='PhilLib.ExampleOnly.universal';
const fixture={module,path:'catalog/topics/Logic.ExampleOnly.json',record:{
  metadata:{kind:'infrastructure',scope:'Test only',sources:[],guide:'Models.md',reviewQuestion:'Which domain?'},
  readings:[{label:'Test',topics:['frames'],interpretation:'Universal truth',limit:'No frame constraints',
    results:[{name,origin:'local'}],evidence:{locator:name,scope:'Unfold Box',action:'retain'}}],
  boundary:{risk:'domain',result:name,term:'PhilLib.Box',assumption:'Empty rows allowed',probe:'Try an empty row'}
}};
const extra=topicInputs(load,f=>f==='PhilLibTest/Logic/ExampleOnly.lean'?
  'import '+module+'\nexample : True := trivial\n':read(f),
  [...db.rows,{name,mod:module,comparison:{}}],[...records,fixture]);
assert.equal(extra.files.size,records.length+1);
assert.equal(extra.register.checks.at(-1).basis,'internal');
assert.equal(extra.register.theories.frames.groups.at(-1),name);
assert.equal(extra.limits.entries.length,db.limits.size);
assert.equal(extra.implicit.entries.length,db.implicit.size);
console.log('Verified topic records (%d), optional fields and 20 malformed submissions.',records.length);
