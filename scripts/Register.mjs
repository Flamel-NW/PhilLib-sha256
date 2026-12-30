// Validate links between the philosophical register and the extracted Lean declarations.
import {strict as assert} from 'node:assert';
import {readdirSync} from 'node:fs';

const text = x => typeof x==='string' && x.trim().length>0;
const key = x => /^[a-z][a-z0-9-]*$/.test(x);
const unique = xs => Array.isArray(xs) && new Set(xs).size===xs.length;

export function readRegister(load) {
  const checks=readdirSync('catalog/checks').filter(f=>f.endsWith('.json')).sort()
    .flatMap(f=>load('catalog/checks/'+f));
  return {checks,disciplines:load('catalog/disciplines.json'),theories:load('catalog/theories.json'),
    people:load('catalog/philosophers.json'),cases:load('catalog/arguments.json'),
    concepts:load('catalog/concepts.json')};
}

export function validateRegister(reg,groups,modules,sources,rows) {
  const {checks,disciplines,theories,people,cases,concepts}=reg;
  const readings=new Map(groups.map(g=>[g.theorems[0],g]));
  const evidence=new Map(), subjects=new Map();
  const names=new Map(rows.map(r=>[r.name,r]));
  for(const c of checks) {
    const g=readings.get(c.key);
    assert.ok(g,'Unknown audit key '+c.key);
    assert.ok(!evidence.has(c.key),'Duplicate check '+c.key);
    assert.deepEqual(c.members,g.theorems,'Recheck changed members of '+c.key);
    assert.ok(['primary','secondary','internal'].includes(c.basis),'Unknown basis '+c.key);
    assert.ok(['retain','qualify','correct'].includes(c.action),'Unknown action '+c.key);
    assert.ok(text(c.locator)&&text(c.scope),'Missing audit note '+c.key);
    if(c.basis==='internal') assert.equal(c.source,null,'Internal claim cannot attribute a source');
    else assert.ok(Object.hasOwn(sources,c.source)&&modules[g.module].sources.includes(c.source),
      'Unregistered source for '+c.key);
    evidence.set(c.key,c);
  }
  const titles=new Set();
  for(const [id,t] of Object.entries(theories)){
    assert.ok(key(id)&&text(t.title)&&text(t.next)&&Object.hasOwn(disciplines,t.discipline),
      'Incomplete topic '+id);
    assert.ok(unique(t.groups)&&unique(t.aliases||[]),'Repeated group or alias for '+id);
    for(const title of [t.title,...t.aliases||[]]){
      assert.ok(text(title)&&!titles.has(title.toLowerCase()),'Ambiguous term '+title);
      titles.add(title.toLowerCase());
    }
    for(const k of t.groups){
      assert.ok(readings.has(k),'Unknown topic evidence '+k);
      if(!subjects.has(k)) subjects.set(k,[]);
      subjects.get(k).push(id);
    }
  }
  for(const [id,title] of Object.entries(disciplines)){
    assert.ok(text(title)&&Object.values(theories).some(t=>t.discipline===id),'Empty discipline '+id);
  }
  for(const k of readings.keys()){
    assert.ok(evidence.has(k),'Missing scope check '+k);
    assert.ok(subjects.has(k),'Unclassified result '+k);
  }
  for(const [id,c] of Object.entries(cases)){
    assert.ok(key(id)&&text(c.title)&&unique(c.groups)&&c.groups.length,'Invalid case '+id);
    for(const k of c.groups) assert.ok(readings.has(k),'Unknown case result '+k);
  }
  for(const c of concepts){
    assert.ok(text(c.title)&&text(c.scope)&&unique(c.terms)&&c.terms.length,'Incomplete concept '+c.title);
    for(const n of c.terms) assert.ok(names.has(n)&&!['theorem','lemma'].includes(names.get(n).category),
      'Unknown concept declaration '+n);
  }
  for(const [person,ids] of Object.entries(people)){
    assert.ok(text(person)&&unique(ids)&&ids.length,'Missing works for '+person);
    for(const id of ids) assert.ok(sources[id]?.authors?.includes(person),'Unmatched author '+person+' in '+id);
  }
  for(const [id,s] of Object.entries(sources)) if(s.authors)
    assert.ok(Object.values(people).some(ids=>ids.includes(id)),'No author indexed for '+id);
  return {...reg,readings,evidence,subjects};
}
