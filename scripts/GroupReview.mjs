// Reassess the fixed cohort that relied on secondary sources at the start
// of the group review. Prior evidence remains available for comparison.
import {strict as assert} from 'node:assert';
import {readdirSync} from 'node:fs';

export function readReassessments(load) {
  const files=readdirSync('catalog/reassessment').filter(f=>f.endsWith('.json')).sort();
  return {
    original:load('catalog/secondary-baseline.json'),
    notes:files.flatMap(f=>load('catalog/reassessment/'+f))
  };
}

export function validateReassessments({original,notes},register,rows,sources) {
  const baseline=new Map(original.map(c=>[c.key,c]));
  assert.equal(baseline.size,original.length,'Repeated baseline key');
  const {evidence,subjects,readings}=register;
  const byName=new Map(rows.map(r=>[r.name,r]));
  const owner=new Map([...readings].flatMap(([key,g])=>g.theorems.map(t=>[t,key])));
  const index=new Map();
  for(const item of notes){
    const {key,work,rival,repair}=item;
    const old=baseline.get(key),current=evidence.get(key);
    assert.ok(old&&current,'Unknown reassessment '+key);
    assert.ok(!index.has(key),'Repeated reassessment '+key);
    assert.ok(old.basis==='secondary'&&sources[old.source]&&old.locator&&old.scope,
      'Missing historical evidence for '+key);
    assert.deepEqual(current.members,old.members,'Review cohort changed for '+key);
    assert.ok(['primary','secondary'].includes(current.basis),'Missing literature for '+key);
    assert.ok(typeof work==='string'&&work.trim(),'Missing work for '+key);
    assert.ok(typeof rival==='string'&&rival.trim()&&rival!==current.scope,'Missing competing reading for '+key);
    assert.notEqual(old.scope,current.scope,'Missing new assessment for '+key);
    if(current.basis==='primary') assert.notEqual(current.source,old.source,'Relabeled secondary source '+key);
    if(Object.hasOwn(item,'additional')){
      assert.ok(Object.hasOwn(sources,item.additional)&&item.additional!==current.source,
        'Missing additional source for '+key);
    }
    if(Object.hasOwn(item,'repair')){
      assert.ok(byName.get(repair)?.comparison.kind&&owner.get(repair)!==key,
        'Missing independent comparison for '+key);
      const related=subjects.get(owner.get(repair));
      assert.ok(subjects.get(key).some(id=>related.includes(id)),'Unrelated comparison for '+key);
    }
    index.set(key,{...item,old});
  }
  for(const key of baseline.keys()) assert.ok(index.has(key),'Missing reassessment '+key);
  return index;
}

export const groupReviewLink=key=>'GroupReview.md#group-'+key.toLowerCase().replaceAll('.','');

export function renderGroupReview(db){
  const {reassessments,register:{evidence,readings},sources,rows}=db;
  const byName=new Map(rows.map(r=>[r.name,r]));
  const all=[...reassessments.keys()].map(k=>evidence.get(k));
  const areas=Object.groupBy(all,c=>readings.get(c.key).module.split('.')[1]);
  const levels=['primary','secondary'];
  const actions=['retain','qualify','correct'];
  const row=(label,xs)=>{
    const count=(field,a)=>xs.filter(c=>c[field]===a).length;
    const values=[label,xs.length,xs.flatMap(c=>c.members).length,...levels.map(v=>count('basis',v)),
      ...actions.map(v=>count('action',v)),xs.filter(c=>reassessments.get(c.key).repair).length];
    return '| '+values.join(' | ')+' |\n';
  };
  const proof=name=>{
    const r=byName.get(name);
    const relation=r.comparison.kind;
    return '[`'+name.slice(8)+'`]('+r.url+')'+(relation?' ['+relation+'](Graph.html#'+name+')':'');
  };
  const entry=key=>'['+readings.get(key).label+']('+groupReviewLink(key)+')';
  let out='# Reassessment of groups formerly supported by secondary literature\n\n';
  out+='[Method](Fidelity.md) · [Original cohort](../catalog/secondary-baseline.json) · [Current group register](Audit.md) · [Entry reviews](SourceReview.md)\n\n';
  out+='The cohort fixes the original members of every affected group. Each reading below assesses the listed results together. Follow the proof names to inspect the quantifiers. A comparison link opens its formal relation. A related result may test a rival interpretation or show what survives after changing the assumptions. The link itself asserts no implication.\n\n';
  out+='Primary means a passage in a work advancing the cited formulation. This may be a later formalization, an excerpt or a translation. It does not establish priority or attribute the Lean proof to the author. Secondary means that direct support for this reading is still incomplete. Retain keeps the interpretation, qualify restricts it and correct changes the reading or adds a missing distinction. These notes are AI-assisted and carry no independent approval.\n\n';
  out+='| Area | Groups | Theorems | Primary | Secondary | Retain | Qualify | Correct | With comparison |\n';
  out+='| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |\n';
  for(const a of Object.keys(areas).sort()) out+=row('['+a+'](#groups-'+a.toLowerCase()+')',areas[a]);
  out+=row('Total',all);
  const pending=all.filter(c=>c.basis==='secondary');
  out+='\n## Comparisons testing another reading\n\n';
  out+='These links lead from the original group to a separate formal result. The classification in the last column belongs to that result. Its hypotheses and carrier can differ from the original group.\n\n';
  out+='| Original group | Action | Related result | Relation |\n| --- | --- | --- | --- |\n';
  for(const action of ['correct','qualify','retain']){
    for(const c of all.filter(g=>g.action===action)){
      const {repair}=reassessments.get(c.key);
      if(!repair)continue;
      const r=byName.get(repair);
      out+='| '+entry(c.key)+' | '+action+' | [`'+repair.slice(8)+'`](Graph.html#'+repair+') | '+r.comparison.kind+' |\n';
    }
  }
  if(pending.length){
    out+='\n## Direct evidence still needed\n\n';
    for(const c of pending) out+='- '+entry(c.key)+' · '+readings.get(c.key).module+'\n';
  }
  for(const area of Object.keys(areas).sort()){
    out+='\n<a id="groups-'+area.toLowerCase()+'"></a>\n\n## '+area+'\n';
    for(const c of areas[area]){
      const {key,source,basis,locator,scope,action,members}=c;
      const {work,rival,repair,old,additional}=reassessments.get(key);
      const group=readings.get(key), ref=sources[source];
      const anchor=groupReviewLink(key).split('#')[1];
      out+='\n<a id="'+anchor+'"></a>\n\n### '+group.label+'\n\n';
      out+='['+group.module+'](Audit.md#'+anchor.slice(6)+') · **'+action+'** · **'+basis+'**\n\n';
      out+='['+work+']('+ref.url.replaceAll('(','%28').replaceAll(')','%29')+') · '+
        (ref.authors?ref.authors+' · ':'')+locator+'\n\n';
      if(ref.textUrl) out+='[Consulted text]('+ref.textUrl+')\n\n';
      if(additional) out+='Additional text · ['+sources[additional].title+'](Bibliography.md#'+additional+')\n\n';
      out+=scope+'\n\n**Competing reading**  '+rival+'\n\n';
      out+='**Original evidence**  ['+old.source+'](Bibliography.md#'+old.source+') · '+old.locator+'\n\n';
      out+='**Results checked**  '+members.map(proof).join(' · ')+'\n';
      if(repair) out+='\n**Related comparison**  '+proof(repair)+' · [Guide]('+db.modules[byName.get(repair).mod].guide+')\n';
    }
  }
  return out;
}
