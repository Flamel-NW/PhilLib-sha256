// A standalone index of every public declaration. Group-level interpretations
// and result-level attributions are keyed independently to avoid over-crediting.
import assert from 'node:assert/strict';
import {read,sourcePath} from './Catalog.mjs';

export function finderData(db) {
  const {rows,version,register,origins,originByName,sources,modules,states}=db;
  const subjects=Object.entries(register.theories);
  const caseNames=Object.values(register.cases);
  const topics=subjects.map(([id,{title,aliases}])=>({id,title,aliases}));
  const files=new Map(db.names.map(m=>[m,read(sourcePath(m)).split('\n')]));
  const areas=Object.fromEntries(db.names.map(m=>[m,{
    guide:modules[m].guide,scope:modules[m].scope,level:states.get(m).level,
    refs:modules[m].sources,question:modules[m].reviewQuestion
  }]));
  const readings=Object.fromEntries(db.groups.map(g=>{
    const key=g.theorems[0], o=origins.get(key);
    return [key,{label:g.label,interpretation:g.interpretation,limit:g.limit,names:g.theorems,
      reference:o.source,locator:o.locator,assessment:o.analysis,passage:o.passage,
      topics:topics.filter((_,i)=>subjects[i][1].groups.includes(key)).map(t=>t.id),
      cases:caseNames.filter(c=>c.groups.includes(key)).map(c=>c.title)}];
  }));
  const byName=new Map(rows.map((r,i)=>[r.name,i]));
  const refs=names=>[...new Set(names.filter(n=>byName.has(n)).map(n=>byName.get(n)))];
  const entries=rows.map(r=>{
    const origin=originByName.get(r.name), review=db.limits.get(r.name)||db.implicit.get(r.name);
    const key=db.linked.get(r.name)?.theorems[0];
    if (origin?.source) assert.equal(origin.source,readings[key].reference);
    return {name:r.name,mod:r.mod,category:r.category,sig:r.sig,doc:r.doc,url:r.url,
      explicit:r.explicitSig===r.sig?undefined:r.explicitSig,axioms:r.deps,
      body:files.get(r.mod).slice(r.first-1,r.last).join('\n'),
      kind:r.comparison.kind||undefined,key,role:origin?.role,source:origin?.source,
      context:origin?.context,note:origin?.note,review:review&&{
        note:review.note,analysis:review.analysis,probes:review.probes},
      signature:refs(r.signatureUses),bodyRefs:refs(r.uses.filter(n=>!r.signatureUses.includes(n))),
      concepts:register.concepts.filter(c=>c.terms.includes(r.name)).map(c=>c.title)};
  });
  return {version,areas,topics,sources,readings,entries};
}

export function renderFinder(db) {
  const payload=JSON.stringify(finderData(db)).replaceAll('<','\\u003c');
  return read('scripts/Finder.html').replace('__CATALOG__',()=>payload);
}
