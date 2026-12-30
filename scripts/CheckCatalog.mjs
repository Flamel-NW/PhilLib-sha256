// Run after 'lake env lean scripts/Index.lean'. The checks do not contact external sites.
import {strict as assert} from 'node:assert';
import {existsSync, readdirSync} from 'node:fs';
import {dirname, join, relative, resolve} from 'node:path';
import {createHash} from 'node:crypto';
import {readReassessments,validateReassessments,groupReviewLink} from './GroupReview.mjs';
import {validateOrigins,originLink} from './Origins.mjs';
import {catalog, load, read, matchReadings, maturity, validateAPI, sourcePath} from './Catalog.mjs';
import {readCounters,validateCounters,renderCounters} from './Countermodels.mjs';
import {caseTests,validateStudies,renderStudies,studyLinks} from './CaseStudies.mjs';
import {validateRegister} from './Register.mjs';
import {validateImplicit,renderImplicit} from './Implicit.mjs';
import {validateAssumptions,renderAssumptions} from './Assumptions.mjs';
import {boundaryLink,validateBoundaries} from './SemanticAudit.mjs';
import {validateFidelity} from './Fidelity.mjs';

import {clientLines,exampleCount} from './ClientChecks.mjs';
import {inspectImports,renderImports} from './Imports.mjs';

const db = catalog();
const {rows, names, groups, baseline, comparisons, theorems, states, sources, inputs} = db;
// Validate the compiled import graph, including accidental broad imports
// that could be invisible to clients loading the entire library.
const graph = load('.lake/phillib-imports.json');
const contract = load('catalog/foundation-contract.json');
const graphWith = (m,child) => ({...graph,[m]:[...graph[m],child]});
const {reach} = inspectImports(db,graph,contract);
assert.equal(Object.keys(contract.public).length,233,'Review changes to the foundation baseline');
assert.equal(reach.get('PhilLib.Foundations').size,12);
assert.equal(read('docs/Imports.md'),renderImports(db).trimEnd()+'\n');
assert.throws(()=>inspectImports(db,graphWith('PhilLib.Logic.Basic','PhilLib.Ethics'),contract),/Broad import/);
assert.throws(()=>inspectImports(db,graphWith('PhilLib.Logic.Basic','PhilLib.Ethics.Alternatives'),contract),/outside the core/);
assert.throws(()=>inspectImports(db,graphWith('PhilLib.Logic.Basic','PhilLib.Logic.Frames'),contract),/Import cycle/);
assert.throws(()=>inspectImports(db,graphWith('PhilLib.Logic','PhilLib.Mind.Identity'),contract),/membership/);
assert.throws(()=>inspectImports(db,graphWith('PhilLib.Logic.Basic','Unknown.Library'),contract),/External or missing/);
const workshop = 'examples/Workshop/';
assert.equal(read(workshop+'lean-toolchain').trim(),db.toolchain);
const workshopPackage = load(workshop+'lake-manifest.json');
assert.deepEqual(workshopPackage.packages.map(p=>[p.type,p.name,p.dir]),[['path','PhilLib','../..']]);
const exercises = readdirSync(workshop+'Workshop').filter(f=>f.endsWith('.lean'));
assert.ok(exercises.length >= 4);
for (const f of exercises) {
  const code = read(workshop+'Workshop/'+f);
  assert.ok(read(workshop+'Workshop.lean').includes('import Workshop.'+f.slice(0,-5)+'\n'));
  assert.ok(!/\b(sorry|admit|axiom|unsafe|native_decide)\b/.test(code), 'Unchecked workshop code in '+f);
  assert.ok(exampleCount(code)>0,'Missing exercise in '+f);
}
assert.deepEqual([...read(workshop+'Workshop/Selection.lean').matchAll(/^import (\S+)$/gm)].map(m=>m[1]),
  ['PhilLib.Logic.Counterfactual']);
assert.ok(read('lakefile.toml').includes('license = "Apache-2.0"') &&
  read('CITATION.cff').includes('license: Apache-2.0') && read('LICENSE').includes('Apache License'));
console.log('Verified %d foundation signatures, %d compiled imports and %d workshop clients.',
  Object.keys(contract.public).length,reach.size,exercises.length);

const original = Object.keys(baseline.public);
assert.equal(original.length,862,'Unexpected change to 0.2.0 baseline');
assert.equal(baseline.commit,'ae48bc5a3a2365f379372be4707b73b07894aa0abd8f50929b0f0d845d34a575');
assert.equal(Object.values(baseline.public).filter(x=>x[1]==='theorem').length,464);
const root = read('PhilLib.lean');
for(const m of db.facades) assert.ok(root.includes('import '+m+'\n'),m);
// The public area imports must expose all their topics, even if an unrelated
// import happens to make a missing topic visible through the root.
for(const m of names){
  const area=m.split('.').slice(0,2).join('.');
  assert.ok(db.facades.includes(area)&&read(sourcePath(area)).includes('import '+m+'\n'),
    'Missing import of '+m+' in '+area);
}
assert.deepEqual(JSON.parse(read('lake-manifest.json')).packages,[],'Revisit the dependency assessment');
const imports = new Map();
for (const m of ['PhilLib',...names,...db.facades]){
  const children=[...read(sourcePath(m)).matchAll(/^import\s+(\S+)/gm)].map(r=>r[1]);
  imports.set(m,children);
  for (const child of children) assert.ok(child==='Std'||child.startsWith('PhilLib.'),'External import in '+m);
}
const core=new Set();
function visit(m){
  if(m==='Std'||core.has(m))return;
  core.add(m);
  assert.ok(/^PhilLib\.(Foundations(?:\.|$)|Logic\.(Basic|Comparison|Background|MinimalConflict|Determination|Frames)$)/.test(m),
    'Unexpected topic import in Foundations: '+m);
  for(const child of imports.get(m))visit(child);
}
visit('PhilLib.Foundations');
const importsOfTests=new Set(clientLines(read('PhilLibTest.lean')));
const tests = readdirSync('PhilLibTest',{recursive:true}).filter(f=>f.endsWith('.lean'));
let examples=0;
for(const file of tests) {
  const mod = 'PhilLibTest.'+file.slice(0,-5).replace(/[\\/]/g,'.');
  assert.ok(importsOfTests.has('import '+mod),'Unimported tests in '+file);
  examples += exampleCount(read('PhilLibTest/'+file));
}
const home = read('README.md');
const reg=db.register;
const topics=Object.values(reg.theories);
const scoped=topics.filter(t=>t.groups.length>0).length;
assert.ok(home.includes(topics.length+' entries') && (scoped===topics.length
  ? home.includes('All '+scoped+' entries')
  : home.includes(scoped+' have scoped') && home.includes((topics.length-scoped)+' are planned')),
  'Update the theory register counts in README');
// Lock the original source notes as well as their ordered memberships.
const cohort=readReassessments(load);
assert.equal(cohort.original.length,186);
assert.equal(cohort.original.flatMap(g=>g.members).length,576);
assert.equal(createHash('sha256').update(JSON.stringify(cohort.original)).digest('hex'),
  'a1eea7b661567b077dce7b210061e917a360c8cdba304a5cf6e8e8d8093b15f4','Changed historical evidence');
const groupPage=read('docs/GroupReview.md');
const reviewedGroups=new Map([...groupPage.matchAll(/<a id="(group-[\w-]+)"><\/a>([\s\S]*?)(?=<a id="groups?-|$)/g)]
  .map(m=>[m[1],m[2]]));
assert.equal(reviewedGroups.size,cohort.original.length,'Wrong number of group reassessments');
const proofLinks=new Map(rows.map(r=>[r.name,r.url]));
const audit=read('docs/Audit.md');
const relatedLinks=[...groupPage.split('<a id="groups-')[0].matchAll(/\(Graph\.html#([\w.]+)\)/g)];
assert.deepEqual(relatedLinks.map(m=>m[1]).sort(),cohort.notes.map(n=>n.repair).filter(Boolean).sort());
for(const [key,item] of db.reassessments){
  const link=groupReviewLink(key);
  const section=reviewedGroups.get(link.split('#')[1]);
  const c=reg.evidence.get(key);
  if(c.action==='correct')assert.ok(item.repair,'Missing comparison for corrected reading '+key);
  assert.ok(section?.includes(c.scope)&&section.includes(item.rival)&&section.includes(c.locator),key);
  assert.ok(section.includes('Bibliography.md#'+item.old.source+')')&&section.includes(item.old.locator),key);
  if(item.additional)assert.ok(section.includes('Bibliography.md#'+item.additional+')'),key);
  if(sources[c.source].textUrl)assert.ok(section.includes('('+sources[c.source].textUrl+')'),key);
  assert.ok(audit.includes('('+link+')'),'Missing audit history for '+key);
  const proofNames=[...section.matchAll(/\[\x60([\w.]+)\x60\]\((\.\.\/PhilLib\/[^)]+)\)/g)]
    .map(([,name,url])=>['PhilLib.'+name,url]);
  assert.deepEqual(proofNames,[...c.members,item.repair].filter(Boolean).map(n=>[n,proofLinks.get(n)]),key);
}
const checkHistory=(patch,register=reg)=>validateReassessments({...cohort,...patch},register,rows,sources);
const [sample,...otherNotes]=cohort.notes;
const inject=patch=>checkHistory({notes:[{...sample,...patch},...otherNotes]});
assert.throws(()=>checkHistory({notes:otherNotes}),/Missing reassessment/);
assert.throws(()=>checkHistory({notes:[...cohort.notes,sample]}),/Repeated reassessment/);
assert.throws(()=>inject({rival:' '}),/Missing competing reading/);
assert.throws(()=>inject({additional:'unknown'}),/Missing additional source/);
assert.throws(()=>inject({repair:sample.key}),/Missing independent comparison/);
const foreign=comparisons.find(c=>!reg.subjects.get(db.linked.get(c.name).theorems[0])
  .some(id=>reg.subjects.get(sample.key).includes(id)));
assert.throws(()=>inject({repair:foreign.name}),/Unrelated comparison/);
const changeCurrent=patch=>{
  const evidence=new Map(reg.evidence);
  evidence.set(sample.key,{...evidence.get(sample.key),...patch});
  return checkHistory({},{...reg,evidence});
};
assert.throws(()=>changeCurrent({members:[]}),/Review cohort changed/);
assert.throws(()=>changeCurrent({basis:'primary',source:db.reassessments.get(sample.key).old.source}),
  /Relabeled secondary source/);
// A primary group can contain local counterexamples. Check attribution
// against the individual proof links, including results outside the graph.
const auditOrigins=inputs.origins;
assert.equal(auditOrigins.primary.length,349);
assert.equal(auditOrigins.primary.flatMap(c=>c.members).length,1083);
assert.equal(createHash('sha256').update(JSON.stringify(auditOrigins.primary)).digest('hex'),
  'e2188852d9f609be120110ae88c96176000edfb17b2cc058d9456ad20b40ba95','Changed primary baseline');
assert.equal(db.originByName.size,theorems.length);
assert.equal(db.origins.size,groups.length);
const full=load('docs/Attributions.json');
assert.equal(full.version,db.version);
const allEntries=new Map(full.groups.map(g=>[g.key,g]));
assert.equal(allEntries.size,groups.length);
assert.equal(full.groups.length,groups.length);
assert.equal(auditOrigins.original.length,244);
assert.equal(auditOrigins.original.flatMap(c=>c.members).length,707);
assert.equal(createHash('sha256').update(JSON.stringify(auditOrigins.original)).digest('hex'),
  'a8174365d2db28b1e4bdc933a33e359eb1804e9472fe71a5ceefde0ea7af8955','Changed internal baseline');
const caseData=load('catalog/case-studies.json'),clients=caseTests(read);
const [firstCase,...restCases]=caseData;
const checkCases=(c,tests=clients)=>validateStudies([c,...restCases],tests,db);
assert.throws(()=>checkCases({...firstCase,target:''}),/Incomplete case/);
assert.throws(()=>checkCases({...firstCase,rival:firstCase.assumptions}),/Incomplete case/);
assert.throws(()=>checkCases({...firstCase,sources:[{...firstCase.sources[0],key:'hobbes-1655'}]}),/Unlinked case source/);
assert.throws(()=>checkCases({...firstCase,proofs:[restCases.at(-1).proofs[0]]}),/Unrelated case theorem/);
assert.throws(()=>checkCases(firstCase,clients.filter(t=>t.id!==firstCase.id)),/No case tests/);
assert.throws(()=>validateStudies(restCases,clients,db),/Unlinked case test/);
assert.throws(()=>caseTests(f=>read(f).replace(/^-- case: .+$/m,'')),/Missing case/);
assert.equal(read('docs/CaseStudies.json'),JSON.stringify({version:db.version,studies:db.studies},null,2)+'\n');
assert.equal(read('docs/CaseFidelity.md'),renderStudies(db.studies));
for(const c of db.studies){
  for(const p of c.proofs)assert.equal(p.url,proofLinks.get(p.name),p.name);
  for(const t of c.tests){
    const [file,n]=t.url.slice(3).split('#L');
    assert.equal(read(file).split('\n')[Number(n)-2],'-- case: '+c.id);
  }
}
console.log('Verified %d classic case records and %d linked client tests.',db.studies.length,clients.length);
const further=readCounters(load,read);
const [item,...otherItems]=further.entries;
const modifyCounter=change=>validateCounters({...further,entries:[{...item,...change},...otherItems]},db);
assert.throws(()=>validateCounters({...further,entries:otherItems},db),/argument coverage/);
assert.throws(()=>modifyCounter({id:firstCase.id}),/argument coverage/);
assert.throws(()=>modifyCounter({source:'ellsberg-1961'}),/Invalid argument reference/);
assert.throws(()=>modifyCounter({access:'unknown'}),/Invalid argument reference/);
assert.throws(()=>modifyCounter({proofs:[firstCase.proofs[0]]}),/Unrelated argument proof/);
assert.throws(()=>modifyCounter({transfer:item.limit}),/Incomplete argument/);
assert.throws(()=>modifyCounter({related:[item.id]}),/Invalid related argument/);
assert.throws(()=>validateCounters({...further,tests:further.tests.filter(t=>t.id!==item.id)},db),/Missing argument test/);
assert.throws(()=>validateCounters({...further,tests:[{...further.tests[0],suite:'Wrong'}]},db),/Unlinked argument test/);
assert.equal(read('docs/Countermodels.md'),renderCounters(db.counters));
assert.equal(read('docs/Countermodels.json'),JSON.stringify({version:db.version,countermodels:db.counters},null,2)+'\n');
const argumentIndex=read('docs/Concepts.md');
const notesById=new Map([...db.studies,...db.counters].map(c=>[c.id,c.note]));
for(const c of db.counters){
  assert.ok(argumentIndex.includes('('+c.note+')'),c.id);
  for(const t of c.tests){
    const [file,n]=t.url.slice(3).split('#L');
    assert.equal(read(file).split('\n')[Number(n)-2],'-- argument: '+c.id);
  }
  for(const p of c.proofs)assert.equal(p.url,proofLinks.get(p.name),p.name);
  for(const r of c.related)assert.equal(r.note,notesById.get(r.id),c.id);
}
console.log('Verified %d further arguments and %d compiled example links.',db.counters.length,further.tests.length);
const rowsByName=new Map(rows.map(r=>[r.name,r]));
const originPage=read('docs/Derivations.md');
const sectionsByOrigin=new Map([...originPage.matchAll(/<a id="(origin-[\w-]+)"><\/a>([\s\S]*?)(?=<a id="origins?-|$)/g)]
  .map(m=>[m[1],m[2]]));
assert.equal(sectionsByOrigin.size,db.origins.size);
for(const [key,r] of db.origins){
  const link=originLink(key),section=sectionsByOrigin.get(link.split('#')[1]);
  if(db.reassessments.has(key))assert.equal(r.round,'primary',key);
  const entry=allEntries.get(key);
  assert.deepEqual([entry.round,entry.note,entry.reference,entry.locator,entry.assessment,entry.supplement],
    [r.round,link,r.source,r.locator,r.analysis,r.supplement],key);
  assert.deepEqual(entry.results,r.results.map(({name,origin})=>{
    const direct=['attested','adapted'].includes(origin);
    return {name,role:origin,source:direct?r.source:null,context:direct?null:r.source};
  }),key);
  assert.ok(audit.includes('('+link+')')&&section?.includes(r.analysis)&&section.includes(r.locator),key);
  if(r.old)assert.ok(section.includes(r.old.locator),key);
  if(r.source){
    assert.ok(section.includes('Bibliography.md#'+r.source+')'),key);
    if(r.passage)assert.ok(section.includes(r.passage),key);
    if(r.supplement)assert.ok(section.includes('Bibliography.md#'+r.supplement+')'),key);
    assert.ok(section.includes('('+sources[r.source].url+')'),key);
    if(sources[r.source].textUrl)assert.ok(section.includes('('+sources[r.source].textUrl+')'),key);
  }
  const claims=[...section.matchAll(/^- \*\*(\w+)\*\* · \[\x60([\w.]+)\x60\]\(([^)]+)\)/gm)]
    .map(([,role,n,url])=>[role,'PhilLib.'+n,url]);
  assert.deepEqual(claims,r.results.map(t=>[t.origin,t.name,proofLinks.get(t.name)]),key);
  const graphs=[...section.matchAll(/\(Graph\.html#([\w.]+)\)/g)].map(m=>m[1]);
  assert.deepEqual(graphs,[...r.results.map(t=>t.name).filter(n=>rowsByName.get(n).comparison.kind),...r.related],key);
}
const checkOrigins=notes=>validateOrigins({...auditOrigins,notes},reg,rows,db.modules,sources);
const [head,...tail]=auditOrigins.attributions;
const verifyPrimary=attributions=>validateOrigins({...auditOrigins,attributions},reg,rows,db.modules,sources);
const patchPrimary=fields=>verifyPrimary([{...head,...fields},...tail]);
assert.throws(()=>verifyPrimary(tail),/Missing origin record/);
assert.throws(()=>verifyPrimary([head,head,...tail]),/Duplicate origin record/);
assert.throws(()=>patchPrimary({source:null}),/Changed primary reference/);
assert.throws(()=>patchPrimary({assessment:''}),/Missing theorem assessment/);
assert.throws(()=>patchPrimary({locator:''}),/Missing theorem assessment/);
assert.throws(()=>patchPrimary({results:[]}),/Wrong origin membership/);
assert.throws(()=>patchPrimary({supplement:head.source}),/Invalid supplement/);
const pending=patchPrimary({results:head.results.map(t=>({...t,origin:'unresolved'}))});
assert.equal(pending.originByName.get(head.key).source,null);
assert.equal(pending.originByName.get(head.key).context,head.source);
const srcNotes=auditOrigins.notes;
const changeOrigin=(entry,patch)=>checkOrigins(srcNotes.map(n=>n===entry?{...n,...patch}:n));
const citedNote=srcNotes.find(n=>n.source&&n.results.length>1);
const background=srcNotes.find(n=>n.context);
assert.throws(()=>checkOrigins(srcNotes.slice(1)),/Missing origin record/);
assert.throws(()=>checkOrigins([...srcNotes,citedNote]),/Duplicate origin record/);
assert.throws(()=>changeOrigin(citedNote,{results:citedNote.results.toReversed()}),/Wrong origin membership/);
assert.throws(()=>changeOrigin(citedNote,{passage:''}),/Missing passage/);
assert.throws(()=>changeOrigin(citedNote,{source:'unknown'}),/Changed origin source/);
assert.throws(()=>changeOrigin(citedNote,{related:[citedNote.key]}),/Missing comparison/);
assert.throws(()=>changeOrigin(background,{context:{...background.context,source:'unknown'}}),/Unknown origin source/);
assert.throws(()=>changeOrigin(background,{results:background.results.map(t=>({...t,origin:'attested'}))}),
  /Origin attribution mismatch/);
assert.throws(()=>changeOrigin(citedNote,{results:citedNote.results.map(t=>({...t,origin:'novel'}))}),
  /Unknown result origin/);
const derivationCounts=Object.groupBy(auditOrigins.notes.flatMap(n=>n.results),t=>t.origin);
console.log('Verified %d original groups (%d attested, %d adapted, %d local) and %d follow-up groups.',
  auditOrigins.original.length,derivationCounts.attested.length,derivationCounts.adapted.length,
  derivationCounts.local.length,auditOrigins.extensions.length);
const manifest=JSON.parse(read('docs/Relationships.json'));
const boundaries=inputs.boundaries;
const hiddenTests=inputs.implicit;
const [exampleReview,...remaining]=hiddenTests.entries;
const verifyHidden=entries=>validateImplicit({...hiddenTests,entries},rows);
const changeHidden=patch=>verifyHidden([{...exampleReview,...patch},...remaining]);
assert.throws(()=>verifyHidden(remaining),/Missing implicit reviews/);
assert.throws(()=>verifyHidden([...hiddenTests.entries,exampleReview]),/Duplicate or unexpected/);
assert.throws(()=>changeHidden({theorem:db.limits.keys().next().value}),/Duplicate or unexpected/);
assert.throws(()=>changeHidden({term:exampleReview.theorem}),/Expected a model or definition/);
assert.throws(()=>changeHidden({term:'PhilLib.Statute.intent'}),/Unconnected declaration/);
assert.throws(()=>changeHidden({analysis:''}),/Missing or repeated/);
assert.throws(()=>changeHidden({kind:'unverified'}),/Unknown focus/);
assert.throws(()=>changeHidden({probes:[]}),/Invalid tests/);
assert.throws(()=>changeHidden({probes:['broken']}),/Invalid implicit probe/);
assert.throws(()=>changeHidden({lemmas:[exampleReview.term]}),/Invalid refinement/);
assert.throws(()=>validateImplicit({...hiddenTests,examples:new Map([...hiddenTests.examples,
  ['orphan',{}]])},rows),/Unlinked implicit probe/);
assert.equal(db.implicit.size+db.limits.size,comparisons.length);
assert.equal(read('docs/Implicit.md'),renderImplicit(db));
console.log('Verified %d implicit reviews and %d distinct Lean tests.',db.implicit.size,hiddenTests.examples.size);
const auditTests=inputs.limits;
const [firstLimit,...otherLimits]=auditTests.entries;
const validateLimits=entries=>validateAssumptions({...auditTests,entries},rows);
const editLimit=patch=>validateLimits([{...firstLimit,...patch},...otherLimits]);
assert.throws(()=>validateLimits(otherLimits),/Missing assumption records/);
assert.throws(()=>validateLimits([...auditTests.entries,firstLimit]),/Duplicate or unexpected/);
assert.throws(()=>editLimit({test:''}),/Incomplete assumption/);
assert.throws(()=>editLimit({probes:[]}),/Missing or duplicate/);
assert.throws(()=>editLimit({probes:['missing_test']}),/Unrecognized probe/);
assert.throws(()=>editLimit({lemmas:[firstLimit.theorem]}),/Unknown refinement/);
assert.throws(()=>validateAssumptions({...auditTests,examples:new Map([...auditTests.examples,
  ['orphan',{suite:firstLimit.suite}]])},rows),/Unreferenced probe/);
assert.equal(read('docs/Assumptions.md'),renderAssumptions(db));
console.log('Verified %d restriction reviews and %d distinct Lean probes.',db.limits.size,auditTests.examples.size);
const boundaryPage=read('docs/SemanticAudit.md');
const perModule=new Map([...boundaryPage.matchAll(/<a id="(scope-[\w-]+)"><\/a>([\s\S]*?)(?=<a id="(?:scope|field)-|$)/g)]
  .map(m=>[m[1],m[2]]));
assert.equal(perModule.size,names.length);
for(const b of boundaries){
  const link=boundaryLink(b.module),body=perModule.get(link.split('#')[1]);
  assert.ok(audit.includes('('+link+')')&&body?.includes(b.assumption)&&body.includes(b.probe),b.module);
  for(const name of [b.term,b.result])assert.ok(body.includes('('+proofLinks.get(name)+')'),name);
}
const [boundary,...restBoundaries]=boundaries;
const testBounds=rs=>validateBoundaries(rs,db.modules,rows);
assert.throws(()=>testBounds(restBoundaries),/Missing semantic review/);
assert.throws(()=>testBounds([...boundaries,boundary]),/Duplicate or unknown semantic review/);
assert.throws(()=>testBounds([{...boundary,term:boundary.result},...restBoundaries]),/Unknown semantic term/);
assert.throws(()=>testBounds([{...boundary,probe:''},...restBoundaries]),/Incomplete semantic review/);
assert.throws(()=>testBounds([{...boundary,result:restBoundaries[0].result},...restBoundaries]),/Missing semantic result/);
const restricted=rowsByName.get('PhilLib.Interactions.ties_conflict').comparison;
assert.ok(restricted.subtypeCarrier);
assert.deepEqual(restricted.premises.map(p=>p.position),[3,4]);
assert.equal(rowsByName.get('PhilLib.Interactions.fitch_collapse').comparison.premises.length,0);
assert.ok(rowsByName.get('PhilLib.Interactions.fitch_collapse').comparison.subtypeCarrier);
console.log('Verified attribution for %d theorems and semantic boundaries for %d modules.',
  db.originByName.size,db.boundaries.size);
assert.equal(manifest.records.length,comparisons.length);
assert.equal(manifest.toolchain,db.toolchain);
for(const [i,c] of comparisons.entries()){
  const row=manifest.records[i], key=db.linked.get(c.name).theorems[0];
  assert.deepEqual(row.caseStudies??[],studyLinks(db.studies,c.name));
  assert.deepEqual(row.countermodels??[],studyLinks(db.counters,c.name));
  const extracted=rowsByName.get(c.name).comparison;
  assert.equal(row.semanticReview,boundaryLink(c.module));
  assert.equal(Boolean(row.assumptionReview),extracted.subtypeCarrier||extracted.premises.length>0);
  assert.deepEqual(row.assumptionReview,db.limits.get(c.name),c.name);
  assert.deepEqual(row.implicitReview,db.implicit.get(c.name),c.name);
  assert.notEqual(Boolean(row.implicitReview),Boolean(row.assumptionReview),c.name);
  if(row.implicitReview){
    const a=row.implicitReview;
    assert.equal(a.path[0],c.name);
    assert.equal(a.path.at(-1),a.term);
    for(const [i,n] of a.path.slice(1).entries()){
      const parent=rowsByName.get(a.path[i]);
      assert.ok(parent.signatureUses.includes(n)||parent.uses.includes(n),c.name+' missing dependency '+n);
    }
    for(const p of a.refinements)assert.equal(db.originByName.get(p.name).role,'local');
  }
  for(const p of row.assumptionReview?.refinements??[]){
    assert.equal(p.url,proofLinks.get(p.name));
  }
  assert.equal(row.subtypeCarrier,extracted.subtypeCarrier);
  assert.deepEqual(row.premises,extracted.premises);
  for(const [j,p] of row.premises.entries()){
    assert.ok(Number.isInteger(p.position)&&p.position>(row.premises[j-1]?.position??0)&&
      typeof p.proposition==='string'&&p.proposition.trim()&&typeof p.occurs==='boolean',c.name);
  }
  const origin=db.origins.get(key);
  if(origin){
    const role=origin.results.find(t=>t.name===c.name).origin;
    assert.deepEqual(row.origin,{role,note:originLink(key),related:origin.related,
      source:['local','unresolved'].includes(role)?null:origin.source,
      context:['local','unresolved'].includes(role)?origin.source:null},c.name);
  }else assert.ok(!Object.hasOwn(row,'origin'),'Unexpected result origin '+c.name);
  assert.deepEqual([row.theorem,row.signature,row.carrier,row.arguments,row.kind,row.reading,row.topics],
    [c.name,c.explicitSig,c.carrier,c.terms,c.kind,key,reg.subjects.get(key)],c.name);
  const note=db.reassessments.get(key);
  if(note){
    const current=reg.evidence.get(key);
    assert.deepEqual(row.groupReview,{
      note:groupReviewLink(key),originalSource:note.old.source,
      source:current.source,basis:current.basis,...note.repair?{related:note.repair}:{}
    },'Wrong group reassessment for '+c.name);
  } else assert.ok(!Object.hasOwn(row,'groupReview'),'Unexpected reassessment for '+c.name);
  const expectedNotes=[...db.fidelity].filter(([,r])=>r.result===c.name||r.repair===c.name);
  assert.deepEqual(row.assessments.map(a=>a.topic).sort(),expectedNotes.map(([id])=>id).sort(),c.name);
  for(const a of row.assessments){
    const r=db.fidelity.get(a.topic);
    assert.deepEqual([a.result,a.repair,a.role,a.basis,a.action,a.review],
      [r.result,r.repair,r.result===c.name?'focal':'revision',r.basis,r.action,'SourceReview.md#review-'+a.topic],c.name);
  }
}
const registers=read('docs/Theories.md');
const reviewPage=read('docs/SourceReview.md');
const focal=new Map([...reviewPage.matchAll(/<a id="review-([\w-]+)"><\/a>([\s\S]*?)(?=<a id="(?:review|source)-|$)/g)]
  .map(m=>[m[1],m[2]]));
assert.equal(focal.size,scoped,'Missing source review sections');
const sections=new Map([...registers.matchAll(/<a id="topic-([\w-]+)"><\/a>([\s\S]*?)(?=<a id="(?:topic|area)-|$)/g)]
  .map(m=>[m[1],m[2]]));
for(const [id,t] of Object.entries(reg.theories)){
  assert.ok(sections.has(id),'Missing topic '+id);
  const expected=manifest.records.filter(r=>r.topics.includes(id)).map(r=>r.theorem);
  const displayed=[...sections.get(id).matchAll(/\(Graph\.html#([\w.]+)\)/g)].map(m=>m[1]);
  assert.deepEqual(displayed.sort(),expected.sort(),'Wrong comparison links for '+id);
  if(t.groups.length) {
    const r=db.fidelity.get(id);
    assert.ok(sections.get(id).includes('(SourceReview.md#review-'+id+')'),'Missing review link for '+id);
    const body=focal.get(id);
    assert.ok(body?.includes(r.finding)&&body.includes(r.rival)&&body.includes(r.locator),id);
    const links=[...body.matchAll(/\(Graph\.html#([\w.]+)\)/g)].map(m=>m[1]);
    assert.deepEqual(links,[r.result,r.repair].filter(Boolean),'Wrong source review comparisons for '+id);
  }
}
// A follow-up reading must not hide the loss of the original comparison.
for(const [guide,pass,count] of [['CoreRelations','core-relations',7],['Expansion','expansion',52]]){
  const readings=new Set(JSON.parse(read('catalog/checks/'+pass+'.json')).map(g=>g.key));
  const entries=[...read('docs/'+guide+'.md').matchAll(/\(Theories\.md#topic-([\w-]+)\)/g)]
    .map(m=>m[1]).filter(id=>id!=='individual');
  assert.equal(entries.length,count,guide+' topic count');
  assert.equal(new Set(entries).size,count,guide+' duplicate topic');
  for(const id of entries){
    const rows=manifest.records.filter(r=>readings.has(r.reading)&&r.topics.includes(id));
    assert.ok(rows.length>=2,'Missing comparisons for '+id+' in '+guide);
    if(guide==='Expansion')assert.ok(reg.theories[id].groups.some(k=>readings.has(k)&&
      reg.evidence.get(k).source),'Missing source-backed reading for '+id);
  }
}
assert.ok(manifest.records.some(r=>r.topics.includes('individual')),'Missing supervenience comparison');
assert.ok(!manifest.records.some(r=>r.theorem==='PhilLib.Evil.removal'),'Misclassified deletion witness');
for(const name of ['PhilLib.Positions.transport','PhilLib.SocialChoice.narrow']){
  assert.ok(rows.some(r=>r.name===name&&r.category==='def'),'Missing noncomputable definition '+name);
}
// An existing graph link may still lead to evidence for the wrong theory.
const completion=new Set(JSON.parse(read('catalog/checks/p2-completion.json')).map(c=>c.key));
const byName=new Map(manifest.records.map(row=>[row.theorem,row]));
const covered=new Set();
for(const line of read('docs/P2.md').split('\n')){
  const id=line.match(/\(Theories\.md#topic-([\w-]+)\)/)?.[1];
  if(!id)continue;
  const name=line.match(/\(Graph\.html#([\w.]+)\)/)?.[1];
  const row=byName.get(name);
  assert.ok(row?.topics.includes(id)&&completion.has(row.reading),'Check P2 evidence for '+id);
  assert.ok(!covered.has(id),'Duplicate P2 entry '+id);
  covered.add(id);
}
assert.equal(covered.size,25,'Expected 25 comparisons linked to distinct P2 entries');
for(const n of ['Theories','Concepts','SourceReview','GroupReview','Derivations','SemanticAudit','Assumptions','Implicit','CaseFidelity','Countermodels','Matrix','Vocabulary']){
  const keys=[...read('docs/'+n+'.md').matchAll(/<a id="([^"]+)"/g)].map(m=>m[1]);
  assert.equal(new Set(keys).size,keys.length,'Duplicate anchors in '+n);
}
assert.ok(home.includes('**'+db.version+'**'));
assert.ok(read('CITATION.cff').includes('version: "'+db.version+'"'));
for (const [n,label] of [[names.length,'topic modules'],[theorems.length,'named theorems'],
    [examples,'regression examples'],[comparisons.length,'comparison results']]) {
  assert.ok(home.includes(n+' '+label),'README count for '+label);
}

// A concrete model parameter can be elided in the printer's ordinary mode.
// Test the actual source statements and both views of the explicit type.
const markdown=read('docs/Theorems.md'), api=read('docs/API.md');
const sourceLines = new Map();
function lines(path) {
  const key=resolve(path);
  if(!sourceLines.has(key)) sourceLines.set(key,read(key).split('\n'));
  return sourceLines.get(key);
}
let hidden=0;
for(const r of rows) {
  const index=['theorem','lemma'].includes(r.category) ? markdown : api;
  const section=index.split('### [\x60'+r.name+'\x60]('+r.url+')')[1]?.split('\n### ')[0];
  assert.ok(section?.includes(r.sig) && section.includes(r.explicitSig),'Signature rendering for '+r.name);
  const line=lines(sourcePath(r.mod))[r.first-1];
  assert.ok(line.includes(r.name.split('.').at(-1)),'Wrong declaration link for '+r.name);
}
for(const r of comparisons) {
  const header=r.proof.split(/ :=(?: by|\s*\n)/)[0];
  if (/\bBool\b/.test(header) && !/\bBool\b/.test(r.sig)) {
    assert.match(r.explicitSig,/\bBool\b/,r.name);
    hidden++;
  }
  const region=markdown.split('### [\x60'+r.name+'\x60]')[1].split('\n### ')[0];
  assert.ok(region.includes(r.carrier.replace(/\s+/g,' ')),'Missing carrier for '+r.name);
}
const example=comparisons.find(r=>r.name==='PhilLib.Interactions.s5_kd45');
assert.equal(example.carrier,'PhilLib.Relation Bool');
assert.deepEqual(example.terms,['PhilLib.Frame.S5','PhilLib.Epistemology.KD45']);
assert.ok(comparisons.some(r=>r.name==='PhilLib.Epistemology.FrameScope.strict_of_distinct'));

// All local source links, generated anchors and per-theorem graph links must resolve.
const documents=['examples/Workshop/README.md',...readdirSync('.').filter(f=>f.endsWith('.md')),
  ...readdirSync('docs',{recursive:true}).filter(f=>f.endsWith('.md')).map(f=>join('docs',f))];
const graphNames=new Set(comparisons.map(r=>r.name));
const readingIds=[...read('docs/Audit.md').matchAll(/<a id="([^"]+)"/g)].map(m=>m[1]);
assert.equal(readingIds.length,groups.length,'Missing interpretation anchors');
assert.equal(new Set(readingIds).size,groups.length,'Ambiguous interpretation anchor');
const anchors=new Map();
let links=0;
for(const f of documents) {
  for(const [,url] of read(f).matchAll(/\]\(([^)\s]+)\)/g)) {
    if(/^https?:\/\//.test(url)) continue;
    const [path,hash]=url.split('#');
    const dst=path?resolve(dirname(f),path):resolve(f);
    assert.ok(!relative('.',dst).startsWith('..')&&existsSync(dst),f+' points to '+url);
    links++;
    if(!hash)continue;
    if(dst.endsWith('Finder.html')) assert.ok(rows.some(r=>r.name===hash),url);
    else if(dst.endsWith('Graph.html')) assert.ok(graphNames.has(hash),url);
    else if(dst.endsWith('.lean')) {
      assert.match(hash,/^L[1-9]\d*$/);
      assert.ok(lines(dst)[Number(hash.slice(1))-1]?.trim(),url);
    } else if(dst.endsWith('.md')) {
      if(!anchors.has(dst)){
        const content=read(dst);
        anchors.set(dst,new Set([
          ...[...content.matchAll(/^#+ (.+)$/gm)].map(m=>m[1].toLowerCase().replace(/[^\p{L}\p{N}_ -]/gu,'').replaceAll(' ','-')),
          ...[...content.matchAll(/<a id="([^"]+)"/g)].map(m=>m[1])
        ]));
      }
      assert.ok(anchors.get(dst).has(hash),'Unresolved fragment '+url+' from '+f);
    }
  }
}

// Test negative paths without altering the working tree or inventing review evidence.
const [[subject,entry],...others]=[...db.fidelity];
const validateNotes=entries=>validateFidelity(entries,reg,db.linked,rows);
const adjust=patch=>validateNotes([[subject,{...entry,...patch}],...others]);
assert.throws(()=>validateNotes(others),/Missing source review/);
assert.throws(()=>validateNotes([[subject,entry],...db.fidelity]),/Duplicate review/);
assert.throws(()=>adjust({rival:' '}),/Missing rival/);
assert.throws(()=>adjust({basis:'primary',url:null}),/Missing text link/);
assert.throws(()=>adjust({action:'revise',repair:entry.result}),/Missing distinct revision/);
const unrelated=manifest.records.find(r=>!r.topics.includes(subject)).theorem;
assert.throws(()=>adjust({result:unrelated}),/Wrong review topic/);
assert.throws(()=>adjust({action:'revise',repair:unrelated}),/Wrong review topic/);
assert.throws(()=>validateAPI(rows.filter(r=>r.name!==original[0]),baseline),/Missing baseline/);
assert.throws(()=>validateAPI(rows.map(r=>r.name===original[0]?{...r,explicitSig:'changed'}:r),baseline),/Public API changed/);
assert.throws(()=>matchReadings([...groups,groups[0]],rows),/Duplicate reading/);
assert.throws(()=>matchReadings(groups.slice(1),rows),/Missing reading/);
const check = patch=>validateRegister({...reg,...patch},groups,db.modules,sources,rows);
const [first,...rest]=reg.checks;
assert.throws(()=>check({checks:rest}),/Missing scope check/);
assert.throws(()=>check({checks:[first,...reg.checks]}),/Duplicate check/);
assert.throws(()=>check({checks:[{...first,members:[]},...rest]}),/Recheck changed members/);
assert.throws(()=>check({checks:[{...first,basis:'primary',source:null},...rest]}),/Unregistered source/);
assert.throws(()=>check({checks:[{...first,locator:''},...rest]}),/Missing audit note/);
assert.throws(()=>check({theories:{...reg.theories,jtb:{...reg.theories.jtb,groups:['unproved']}}}),
  /Unknown topic evidence/);
assert.throws(()=>check({concepts:[{title:'Test',scope:'Test',terms:[first.key]}]}),/Unknown concept/);
assert.equal(maturity(undefined,'x','test',false),'Verified');
assert.equal(maturity({experimental:true},'x','test',true),'Experimental');
assert.throws(()=>maturity({stable:true},'x','test',true),/Stability/);
assert.throws(()=>maturity({technical:{fingerprint:'stale'}},'x','test',true),/Stale/);
assert.throws(()=>maturity({philosophical:{fingerprint:'x'}},'x','test',true),/Independent/);
assert.throws(()=>maturity({technical:{fingerprint:'x',reviewer:'test',date:'2000-01-01',
  independent:true,decision:'approve',evidence:'docs/reviews/README.md'}},'x','test',true),/Missing review evidence/);
console.log('Verified %d reassessments and %d linked comparisons.',db.reassessments.size,manifest.records.filter(r=>r.groupReview).length);
const approved=[...states.values()].filter(s=>['Reviewed','Stable'].includes(s.level)).length;
console.log('Verified %d focal comparisons by topic and %d revision links.',
  db.fidelity.size,[...db.fidelity.values()].filter(r=>r.repair).length);
console.log('Verified %d prior signatures, %d readings, %d references, %d local links and %d examples.',
  original.length,groups.length,Object.keys(sources).length,links,examples);
console.log('Explicit Bool recovered in %d compact comparisons. Reviewed or stable modules: %d.',hidden,approved);
console.log('Checked %d scoped and %d planned entries, %d concepts, %d cases and %d author records.',
  scoped,topics.length-scoped,reg.concepts.length,Object.keys(reg.cases).length,Object.keys(reg.people).length);
