// Render from the extracted Lean API and the maintained source catalog.
import assert from 'node:assert/strict';
import {writeFileSync} from 'node:fs';
import {catalog, glossary, isTheorem, read, sourcePath} from './Catalog.mjs';
import {censusBelief} from './CensusBelief.mjs';
import {censusRavens} from './CensusRavens.mjs';
import {censusFission} from './CensusFission.mjs';
import {censusRights} from './CensusRights.mjs';
import {vocabularyData,renderVocabulary} from './Vocabulary.mjs';
import {matrixData,renderPanels,panelLinks} from './Matrix.mjs';
import {renderCounters} from './Countermodels.mjs';
import {renderStudies,studyLinks} from './CaseStudies.mjs';
import {renderImplicit} from './Implicit.mjs';
import {renderAssumptions} from './Assumptions.mjs';
import {renderRegister} from './BuildRegister.mjs';
import {renderFidelity} from './Fidelity.mjs';
import {groupReviewLink,renderGroupReview} from './GroupReview.mjs';
import {boundaryLink,renderBoundaries} from './SemanticAudit.mjs';
import {originLink,renderOrigins,attributionData} from './Origins.mjs';
import {renderImports} from './Imports.mjs';
import {renderFinder} from './Finder.mjs';
const db=catalog();
const matrix=matrixData(db);
const vocabulary=vocabularyData(db);
const argumentsWithNotes=[...db.studies,...db.counters];
const {rows,modules,sources,groups,baseline,toolchain,version,linked,names,states,
       reviews,comparisons,theorems,facades}=db;
const namesOf = xs => [...xs].sort();
const code = s => '`'+s.replace(/\s+/g,' ')+'`';
const fence = s => '```lean\n'+s+'\n```\n';
const anchor = m => m.toLowerCase().replaceAll('.','');
const register=renderRegister(db,anchor);
const topic = (m,target='Audit.md') => `[${m}](${target}#${anchor(m)})`;
const src = m => `[Source](../${sourcePath(m)})`;
const model = m => `[Guide](${modules[m].guide})`;
const sourceLinks = m => modules[m].sources.map(id=>`[${id}](Bibliography.md#${id})`).join(' · ') ||
  'Internal mathematical definitions';
const proofLink = r => `[${code(r.name)}](${r.url})`;
const byName = new Map(rows.map(r=>[r.name,r]));
const expand = r => r.sig===r.explicitSig ? '' :
  `\n<details><summary>Show implicit arguments</summary>\n\n${fence(r.explicitSig)}\n</details>\n`;
const entries = new Map(names.map(m=>[m,rows.filter(r=>r.mod===m).sort((a,b)=>a.first-b.first)]));
const headers = r => (r.comparison.kind ?
  `**Compared over** ${code(r.comparison.carrier)} · [Diagram](Graph.html#${r.name})\n\n` : '');
const top = '[Home](../README.md) · [Finder](Finder.html) · [Theories](Theories.md) · [Concepts](Concepts.md) · [API](API.md) · [Imports](Imports.md) · [Theorems](Theorems.md) · [Comparisons](Comparisons.md) · [Audit](Audit.md) · [Bibliography](Bibliography.md)';
const toc = list => list.map(m=>`- [${m}](#${anchor(m)})`).join('\n')+'\n';
const linkGroup = r => {
  const origin=db.originByName.get(r.name);
  return `[Interpretation and limits](Audit.md#${anchor(linked.get(r.name).theorems[0])})`+
    studyLinks(argumentsWithNotes,r.name).map(c=>' · ['+c.title+']('+c.note+')').join('')+
    (origin?' · [Attribution · '+origin.role+']('+origin.note+')':'');
};
const count = n => `${n} theorem${n===1?'':'s'}`;
const summary = `${version} · ${names.length} topic modules · ${theorems.length} theorems · ${comparisons.length} comparisons`;
const brief = (m, length) =>
  `\n## ${m}\n\n${src(m)} · ${model(m)} · ${topic(m)} · ${length} entries\n\n${modules[m].scope}\n`;

let api = `# Public API\n\n${top}\n\n${summary}\n\n`;
api += `Import \`PhilLib\` for the complete collection, \`PhilLib.Foundations\` for shared tools, or any subject below. This reference covers ${rows.length-theorems.length} named definitions, abbreviations, structures and inductive types. Follow the source link for fields and constructors. The [theorem index](Theorems.md) completes the set of ${rows.length} author-declared signatures.\n\n`;
api += '## Import paths\n\n';
for (const f of facades) {
  const children=[...read(sourcePath(f)).matchAll(/^import ([\w.]+)/gm)].map(m=>m[1]);
  api += `- [${code('import '+f)}](../${sourcePath(f)}) — ${children.map(m=>`[${m.split('.').at(-1)}](#${anchor(m)})`).join(', ')}\n`;
}
api += '\nWhen a file exports only theorems, follow its theorem link for the full list. Import paths name files. The declaration namespace may differ.\n';
let th=`# PhilLib theorem index\n\n${top}\n\n${summary}\n\nEach item links to its source, scope review and logical dependencies. Expand the explicit signature before generalizing over an implicit carrier. A module guide provides context for interpretation.\n\n${toc(names)}`;
for (const [m,all] of entries) {
  const ts=all.filter(isTheorem), defs=all.filter(r=>!isTheorem(r));
  api+=brief(m,defs.length)+`\n[${count(ts.length)} in this module](Theorems.md#${anchor(m)})\n`;
  for (const r of defs) {
    api+=`\n### ${proofLink(r)}\n\n${code(r.category)} · ${r.doc}\n\n${fence(r.sig)}${expand(r)}`;
  }
  th+=brief(m,ts.length);
  for (const r of ts) {
    th+=`\n### ${proofLink(r)}\n\n${r.doc}\n\n${headers(r)}${fence(r.sig)}${expand(r)}\n**Axiom dependencies**  ${r.deps} · ${linkGroup(r)}\n`;
  }
}

let audit=`# Scope and review register\n\n${top}\n\n${summary}\n\n`;
const baseTheorems=Object.values(baseline.public).filter(v=>['theorem','lemma'].includes(v[1])).length;
audit+=`Each theorem belongs to exactly one of ${groups.length} interpretive groups. The register covers all ${baseTheorems} baseline theorems and ${theorems.length-baseTheorems} additions. The interpretations and review questions are AI-assisted working notes. They require independent human assessment. Bibliography entries provide context for a module and do not attribute every theorem to those authors.\n\n`;
audit+=`The [review policy](../FORMALIZATION_GUIDELINES.md) distinguishes machine checks, documented interpretation and independent human review. A fingerprint covers the module, imported local sources, toolchain, guide, interpretations, focal assessments and source records. Approvals refer to one fingerprint.\n\n`;
audit+=register.score;
audit+='| Topic | Results | Maturity | Technical review | Philosophical review |\n| --- | ---: | --- | --- | --- |\n';
const approval = sign => sign ? `[${sign.reviewer}, ${sign.date}](../${sign.evidence})` : 'Pending';
for (const m of names) {
  audit+=`| ${topic(m,'')} | ${entries.get(m).filter(isTheorem).length} | ${states.get(m).level} | ${approval(reviews[m]?.technical)} | ${approval(reviews[m]?.philosophical)} |\n`;
}
for (const m of names) {
  const v=modules[m];
  audit+=`\n## ${m}\n\n${src(m)} · ${model(m)}${db.inputs.files.has(m)?' · [Topic record](../'+db.inputs.files.get(m)+')':''} · [Semantic boundary](${boundaryLink(m)}) · ${v.kind} · ${states.get(m).level}\n\n${v.scope}\n\n**Review question**  ${v.reviewQuestion}\n\n**Source context**  ${sourceLinks(m)}\n\n**Review fingerprint**  ${code(states.get(m).fingerprint)}\n`;
  for (const group of groups.filter(g=>g.module===m)) {
    audit+=`\n<a id="${anchor(group.theorems[0])}"></a>\n\n### ${group.label}\n\n${group.interpretation}\n\n**Limit**  ${group.limit}\n\n${register.note(group.theorems[0])}\n${group.theorems.map(n=>proofLink(byName.get(n))).join(' · ')}\n`;
  }
}
let bib=`# Bibliography\n\n${top}\n\n${Object.keys(sources).length} contextual references linked to the audit register. Consult the original work for interpretation, and the formal source for the exact claim. Dates follow the work or manuscript identified in the record. Edition notes distinguish reprints and reading copies.\n`;
bib+=register.authors;
for (const id of namesOf(Object.keys(sources))) {
  const s=sources[id];
  bib+=`\n## ${id}\n\n[${s.title}](${s.url})${s.authors?' · '+s.authors:''}${s.year?' · '+s.year:''}\n\n`;
  if(s.edition) bib+=s.edition+' [Edition record]('+s.editionUrl+')\n\n';
  if(s.textUrl) bib+='[Consulted text]('+s.textUrl+')\n\n';
  bib+=names.filter(m=>modules[m].sources.includes(id)).map(m=>topic(m)).join(' · ')+'\n';
  const uses=db.register.checks.filter(c=>c.source===id);
  if(uses.length) bib+='\n**Passage notes**  '+uses.map(c=>register.groupLink(c.key)).join(' · ')+'\n';
  const context=[...db.origins.values()].filter(r=>r.source===id&&r.results.every(t=>!db.originByName.get(t.name).source));
  if(context.length)bib+='\n**Background only**  '+context.map(r=>'['+db.register.readings.get(r.key).label+']('+originLink(r.key)+')').join(' · ')+'\n';
}
let cmp=`# Theory comparisons\n\n${top}\n\n${comparisons.length} checked results. [Browse offline](Explorer.html) · [Explore diagrams](Graph.html) · [Read the graph guide](GraphGuide.md)\n\n`;
cmp+=`Each result has a comparison as its outer conclusion in an application module. Hypotheses and carriers belong to the individual theorem. Rules of the comparison calculus appear in the full theorem index.\n\n`;
cmp+='[Machine-readable relationships](Relationships.json) include full signatures and topic tags. The tags index results and never assert an unproved implication between entire theories.\n\n';
let body='';
for (const [kind,meaning] of glossary) {
  const subset=comparisons.filter(r=>r.kind===kind);
  if (!subset.length) continue;
  cmp+=`- [${kind}](#${kind.toLowerCase()}) (${subset.length})\n`;
  body+=`\n## ${kind}\n\n${meaning}\n`;
  for (const r of subset) {
    const decl=byName.get(r.name);
    body+=`\n### ${proofLink(r)}\n\n${r.doc}\n\n${headers(decl)}${fence(r.sig)}${expand(r)}\n${linkGroup(decl)} · [Module guide](${r.guide})\n`;
  }
}
cmp+=body;
// Keep evidence per reading, since several comparisons often share one note.
const readings={},membership={};
for(const c of comparisons){
  const g=linked.get(c.name),key=g.theorems[0];
  membership[c.name]=key;
  if(readings[key])continue;
  const check=db.register.evidence.get(key),review=db.reassessments.get(key);
  const origin=db.origins.get(key);
  readings[key]={audit:'Audit.md#'+anchor(key),label:g.label,limit:g.limit,
    semanticReview:boundaryLink(g.module),basis:check.basis,source:check.source,locator:origin.locator,finding:origin.analysis,
    history:review?groupReviewLink(key):undefined,rival:review?.rival,related:review?.repair};
}
const html=(file,marker)=>{
  const origins=Object.fromEntries(comparisons.filter(r=>db.originByName.has(r.name))
    .map(r=>[r.name,db.originByName.get(r.name)]));
  const extra=file==='Graph.html'?{
    caseLinks:Object.fromEntries(comparisons.map(r=>[r.name,[...studyLinks(argumentsWithNotes,r.name),...panelLinks(db.panels,r.name)]]).filter(([,cs])=>cs.length)),
    readings,membership,origins,limits:Object.fromEntries(db.limits),
    implicit:Object.fromEntries(db.implicit)}:{};
  const payload=JSON.stringify(file==='Matrix.html'?matrix:{rows:comparisons,glossary,...extra}).replaceAll('<','\\u003c');
  const template=read('scripts/'+file);
  assert.equal(template.split(marker).length,2,'One payload marker required');
  return template.replace(marker,()=>payload);
};
const census = [
  '# Finite checks for the four research cases',
  '[Case guide](Pilots.md) · [Review register](Audit.md) · [Reproduction](../CONTRIBUTING.md#reproduce-a-private-snapshot)',
  'These tables are computed by four Node programs that implement small models separately from Lean. They check selected implications against direct searches and help locate counterexamples. Counts describe labeled inputs in the stated ranges. They provide no sampling estimates, philosophical endorsement or independent human validation.',
  ...[censusBelief,censusRavens,censusFission,censusRights].map(run=>run().trim()),
  '## Reproduction details',
  'Run `node scripts/BuildDocs.mjs --check` after extraction. Review the [frame](../scripts/CensusBelief.mjs), [count table](../scripts/CensusRavens.mjs), [stage graph](../scripts/CensusFission.mjs) and [social relation](../scripts/CensusRights.mjs) implementations. Each enumeration is deterministic. The general results are the Lean statements linked by the case guides.'
].join('\n\n');
const output={
  'Finder.html':renderFinder(db),
  'Imports.md':renderImports(db),
  'CaseFidelity.md':renderStudies(db.studies),
  'Vocabulary.md':renderVocabulary(vocabulary),
  'Vocabulary.json':JSON.stringify(vocabulary,null,2),
  'Matrix.html':html('Matrix.html','__MATRIX__'),
  'Matrix.json':JSON.stringify(matrix,null,2),
  'Matrix.md':renderPanels(matrix),
  'Countermodels.md':renderCounters(db.counters),
  'Countermodels.json':JSON.stringify({version:db.version,countermodels:db.counters},null,2),
  'CaseStudies.json':JSON.stringify({version:db.version,studies:db.studies},null,2),
  'GroupReview.md':renderGroupReview(db),
  'Derivations.md':renderOrigins(db),
  'Attributions.json':attributionData(db),
  'SemanticAudit.md':renderBoundaries(db),
  'Implicit.md':renderImplicit(db),
  'Assumptions.md':renderAssumptions(db),
  'SourceReview.md':renderFidelity(db),
  'Theories.md':register.pages,'Concepts.md':register.glossary,'Relationships.json':register.relations,
  'PilotData.md':census,
  'Theorems.md':th,'API.md':api,'Audit.md':audit,'Bibliography.md':bib,'Comparisons.md':cmp,
  'Explorer.html':html('Explorer.html','__PHILLIB_DATA__'),'Graph.html':html('Graph.html','__PHILLIB_GRAPH__')
};
for (const [file,content] of Object.entries(output)) {
  const path='docs/'+file;
  const clean=content.trimEnd()+'\n';
  if (process.argv.includes('--check')) {
    if (read(path)!==clean) throw Error('Stale generated file '+path);
  } else writeFileSync(path,clean);
}
console.log(`${summary} · ${rows.length} signatures · ${groups.length} interpretive groups · ${Object.keys(sources).length} references`);
