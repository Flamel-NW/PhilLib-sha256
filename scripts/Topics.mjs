// Expand one contributor record into the existing validators' inputs. New
// records never replace centrally recorded topics, evidence, or review status.
import assert from 'node:assert/strict';
import {clientLines} from './ClientChecks.mjs';
import {readdirSync} from 'node:fs';
import {readRegister} from './Register.mjs';
import {readOrigins} from './Origins.mjs';
import {readImplicit} from './Implicit.mjs';
import {readAssumptions,selected} from './Assumptions.mjs';
import {readBoundaries} from './SemanticAudit.mjs';

const dir='catalog/topics';
const nonempty=x=>typeof x==='string' && x.trim().length>0;
function fields(obj,names,at){
  assert.ok(obj && typeof obj==='object' && !Array.isArray(obj),'Expected record at '+at);
  for(const k of Object.keys(obj))assert.ok(names.includes(k),'Unexpected field '+k+' at '+at);
}
function list(xs,at){
  assert.ok(Array.isArray(xs)&&xs.length,'Expected a nonempty list at '+at);
  return xs;
}

export function topicRecords(load){
  return readdirSync(dir).filter(f=>f.endsWith('.json')).sort().map(file=>{
    assert.match(file,/^[A-Z][A-Za-z0-9_]*\.[A-Z][A-Za-z0-9_]*\.json$/,'Use Area.Topic.json');
    const path=dir+'/'+file;
    return {module:'PhilLib.'+file.slice(0,-5),path,record:load(path)};
  });
}

function testsFor(module,read){
  const suite=module.slice('PhilLib.'.length).replaceAll('.','/');
  const path='PhilLibTest/'+suite+'.lean';
  const lines=clientLines(read(path));
  const tests=new Map();
  assert.ok(lines.includes('import '+module),'Test the direct topic import in '+path);
  assert.ok(lines.some(l=>/^example\b/.test(l)),'Missing client examples in '+path);
  for(const [i,l] of lines.entries()){
    if(!l.includes('-- probe:'))continue;
    const id=l.match(/^-- probe: ([a-z][a-z0-9_]*)$/)?.[1];
    assert.ok(id && !tests.has(id),'Invalid or duplicate probe in '+path+' at '+(i+1));
    assert.match(lines[i+1]??'',/^example\b/,'Probe must precede an example in '+path);
    let a=i;
    while(a>0 && lines[a-1].startsWith('-- '))a--;
    const description=lines.slice(a,i).map(s=>s.slice(3).trim()).join(' ');
    assert.ok(description,'Explain probe '+id+' in '+path);
    tests.set(id,{suite,description,url:'../'+path+'#L'+(i+2)});
  }
  return {suite,tests};
}

function attachReading(data,module,group){
  fields(group,['label','interpretation','limit','topics','results','evidence','related'],module);
  const {label,interpretation,limit,topics,results,evidence,related=[]}=group;
  const theorems=list(results,module).map(r=>{
    fields(r,['name','origin'],module);
    assert.ok(nonempty(r.name)&&['attested','adapted','local','unresolved'].includes(r.origin),
      'Declare a name and origin in '+module);
    return r.name;
  });
  const key=theorems[0];
  data.groups.push({module,label,interpretation,limit,theorems});
  list(topics,key);
  assert.equal(new Set(topics).size,topics.length,'Duplicate subject at '+key);
  for(const id of topics){
    assert.ok(Object.hasOwn(data.register.theories,id),'Unknown theory '+id+' at '+key);
    data.register.theories[id].groups.push(key);
  }
  fields(evidence,['locator','scope','action','source','passage','context','supplement'],key);
  const {locator,scope,action,source,passage,context,supplement}=evidence;
  const credited=results.some(t=>['attested','adapted'].includes(t.origin));
  if(credited)assert.ok(nonempty(source)&&context===undefined,'Direct attribution needs a primary source at '+key);
  else assert.equal(source,undefined,'Use context instead of direct attribution for local results at '+key);
  if(supplement!==undefined)assert.ok(credited || context!==undefined,'Provide a source or context before a supplement at '+key);
  if(credited || context!==undefined)assert.ok(nonempty(passage),'Missing passage for '+key);
  if(context!==undefined)fields(context,['source','locator'],key);
  const check={key,basis:credited?'primary':'internal',source:source??null,locator,scope,action,members:theorems};
  data.register.checks.push(check);
  data.origins.additions.push(check);
  data.origins.extensions.push({key,results,source,context,passage,supplement,related});
}

// Use Lean's conclusion head, proof arguments and carrier, never an author's
// guessed relation label, to select the appropriate assumptions audit.
function attachProbes(data,module,probes,rows,read){
  const {suite,tests}=testsFor(module,read);
  const used=new Set();
  const expected=new Map(rows.filter(r=>r.mod===module&&r.comparison.kind).map(r=>[r.name,r.comparison]));
  assert.ok(Array.isArray(probes),'Expected a comparisons list in '+module);
  for(const item of probes){
    const c=expected.get(item.theorem);
    assert.ok(c,'Unexpected comparison '+item.theorem+' in '+module);
    expected.delete(item.theorem);
    const explicit=selected(c);
    fields(item,['theorem','analysis','lemmas','probes',...(explicit?['test']:['term','kind'])],item.theorem);
    const target=explicit?data.limits:data.implicit;
    for(const id of list(item.probes,item.theorem)){
      assert.ok(tests.has(id),'Unknown client probe '+id+' in '+module);
      assert.ok(!target.examples.has(id)||target.examples.get(id)===tests.get(id),'Repeated probe id '+id);
      target.examples.set(id,tests.get(id));
      used.add(id);
    }
    target.entries.push({...item,suite});
  }
  assert.equal(expected.size,0,'Document assumptions for '+[...expected.keys()].join(', '));
  for(const id of tests.keys())assert.ok(used.has(id),'Unlinked client probe '+id);
}

export function topicInputs(load,read,rows,records=topicRecords(load)){
  const data={modules:load('catalog/modules.json'),groups:load('catalog/readings.json'),
    register:readRegister(load),origins:readOrigins(load),boundaries:readBoundaries(load),
    implicit:readImplicit(load,read),limits:readAssumptions(load,read),files:new Map()};
  const suites=new Map();
  for(const {examples} of [data.implicit,data.limits]){
    for(const [id,item] of examples)suites.set(id,item.suite);
  }
  for(const {module,path,record} of records){
    assert.ok(!Object.hasOwn(data.modules,module),'Duplicate topic '+module);
    data.files.set(module,path);
    fields(record,['metadata','readings','boundary','concepts','comparisons'],path);
    fields(record.metadata,['scope','reviewQuestion','guide','sources','kind'],path);
    fields(record.boundary,['risk','term','result','assumption','probe'],path);
    data.modules[module]=record.metadata;
    data.boundaries.push({...record.boundary,module});
    for(const g of list(record.readings,path))attachReading(data,module,g);
    assert.ok(Array.isArray(record.concepts??[]),'Expected a concepts list at '+path);
    for(const c of record.concepts??[]){
      fields(c,['title','terms','scope'],path);
      data.register.concepts.push(c);
    }
    attachProbes(data,module,record.comparisons??[],rows,read);
    for(const item of record.comparisons??[]){
      for(const id of item.probes){
        assert.ok(!suites.has(id)||suites.get(id)===module,'Repeated probe id '+id);
        suites.set(id,module);
      }
    }
  }
  return data;
}
