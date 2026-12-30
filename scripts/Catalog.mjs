// Local validation and reproducible review evidence. Uses only Node built-ins.
import {readFileSync, readdirSync, existsSync} from 'node:fs';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
import {currentSignature,oldWorlds} from './Worlds.mjs';
import {readPanels} from './Matrix.mjs';
import {readCounters,validateCounters} from './Countermodels.mjs';
import {caseTests,validateStudies} from './CaseStudies.mjs';
import {topicInputs} from './Topics.mjs';
import {validateRegister} from './Register.mjs';
import {readFidelity,validateFidelity} from './Fidelity.mjs';
import {readReassessments,validateReassessments} from './GroupReview.mjs';
import {validateImplicit} from './Implicit.mjs';
import {validateAssumptions} from './Assumptions.mjs';
import {validateBoundaries} from './SemanticAudit.mjs';
import {validateOrigins} from './Origins.mjs';

export const read = path => readFileSync(path, 'utf8').replaceAll('\r\n', '\n');
export const load = path => JSON.parse(read(path));
export const sourcePath = name => name.replaceAll('.', '/') + '.lean';
export const isTheorem = r => ['theorem', 'lemma'].includes(r.category);
const normalize = s => s.replace(/\s+/g, ' ').trim();
const digest = s => createHash('sha256').update(s).digest('hex');
const sorted = values => [...values].sort();
const nonempty = x => typeof x === 'string' && x.trim().length > 0;
const theoremKinds = new Set(['propext','Classical.choice','Quot.sound']);
const areas = ['infrastructure', 'reconstruction', 'comparison'];
export const glossary = [
  ['Strict','P implies Q. P is realizable and some Q fails P.'],
  ['Equivalent','P and Q agree on every admissible model.'],
  ['Conflict','Each position is realizable but there is no joint model.'],
  ['Trilemma','Every pair has a model but no model satisfies all three.'],
  ['MinimalConflict','Background B is possible. Under B the whole family F is impossible and every single deletion restores a model.'],
  ['MinimalSufficient','Under B the family F is realizable and entails G. Each single deletion admits a countermodel to G.'],
  ['Independent','All four truth-value combinations occur.'],
  ['Incomparable','Each direction of implication has a countermodel.'],
  ['Separates','Some model satisfies P and fails Q.'],
  ['Implies','P implies Q. This alone leaves the converse open.'],
  ['Compatible','At least one model satisfies both positions.'],
  ['Reversal','Two rankings give opposite verdicts on one pair.']
];

export function validateAPI(rows, baseline) {
  const byName = new Map(rows.map(r=>[r.name,r]));
  assert.equal(byName.size, rows.length, 'Duplicate declarations');
  for (const [name, [mod, kind, signature]] of Object.entries(baseline.public)) {
    const r = byName.get(name);
    assert.ok(r, 'Missing baseline declaration '+name);
    assert.deepEqual([r.mod,r.category,normalize(r.explicitSig)], [mod,kind,currentSignature(name,mod,kind,signature)],
      'Public API changed since '+baseline.tag+' at '+name);
  }
}

export function matchReadings(groups, rows) {
  const expected = new Map(rows.filter(isTheorem).map(r=>[r.name,r.mod]));
  const linked = new Map();
  for (const g of groups) {
    assert.ok([g.module,g.label,g.interpretation,g.limit].every(nonempty) && g.theorems.length,
      'Incomplete interpretation in '+g.module);
    for (const n of g.theorems) {
      assert.equal(expected.get(n),g.module,'Unknown theorem or incorrect module for '+n);
      assert.ok(!linked.has(n),'Duplicate reading for '+n);
      linked.set(n,g);
    }
  }
  for (const name of expected.keys()) assert.ok(linked.has(name),'Missing reading for '+name);
  return linked;
}

// The content hash includes imported local modules, so dependencies can invalidate a review.
const tree = new Map();
function sourceDigest(mod) {
  if (tree.has(mod)) return tree.get(mod);
  const src = read(sourcePath(mod));
  const imports = [...src.matchAll(/^import (PhilLib(?:Test)?\.[\w.]+)/gm)].map(m=>m[1]);
  const hash = digest(JSON.stringify([src,...imports.map(sourceDigest)]));
  tree.set(mod,hash);
  return hash;
}

export function maturity(record, fingerprint, label, documented) {
  if (!record) return documented ? 'Documented' : 'Verified';
  assert.ok(Object.keys(record).every(k=>['experimental','technical','philosophical','stable'].includes(k)),
    'Unknown review field for '+label);
  for (const role of ['technical','philosophical']) {
    const sign = record[role];
    if (!sign) continue;
    assert.equal(sign.fingerprint, fingerprint, 'Stale '+role+' review of '+label);
    assert.ok(nonempty(sign.reviewer) && sign.independent===true && sign.decision==='approve',
      'Independent approval required for '+label);
    assert.ok(/^\d{4}-\d\d-\d\d$/.test(sign.date) &&
      new Date(sign.date).toISOString().slice(0,10)===sign.date,'Invalid review date for '+label);
    assert.ok(/^docs\/reviews\/[\w-]+\.md$/.test(sign.evidence) &&
      !/\/readme\.md$/i.test(sign.evidence) && existsSync(sign.evidence), 'Missing review evidence for '+label);
    const report = read(sign.evidence);
    assert.ok(report.includes(label) && report.includes(fingerprint) && report.toLowerCase().includes(role),
      'Review report must identify the topic, fingerprint and role for '+label);
  }
  const reviewed = documented && record.technical && record.philosophical;
  if (record.stable) {
    assert.ok(reviewed && !record.experimental && nonempty(record.stable.version) &&
      nonempty(record.stable.rationale),'Stability requires two reviews and a release decision for '+label);
    return 'Stable';
  }
  if (record.experimental) return 'Experimental';
  return reviewed ? 'Reviewed' : documented ? 'Documented' : 'Verified';
}

export function catalog() {
  const rows = load('.lake/phillib-api.json');
  const inputs=topicInputs(load,read,rows);
  const {modules,groups}=inputs;
  const sources = load('catalog/sources.json');
  const reviews = load('catalog/reviews.json');
  const baseline = load('catalog/api-0.2.0.json');
  const toolchain = read('lean-toolchain').trim();
  const version = read('lakefile.toml').match(/^version = "([^"]+)"/m)[1];
  validateAPI(rows,baseline);
  validateAPI(rows,oldWorlds);
  const linked = matchReadings(groups,rows);
  const register = validateRegister(inputs.register,groups,modules,sources,rows);
  const studies=validateStudies(load('catalog/case-studies.json'),caseTests(read),
    {register,sources,modules,linked,rows});
  const counters=validateCounters(readCounters(load,read),{studies,register,sources,modules,linked,rows});
  const fidelity = validateFidelity(readFidelity(load),register,linked,rows);
  const reassessments=validateReassessments(readReassessments(load),register,rows,sources);
  const {origins,originByName}=validateOrigins(inputs.origins,register,rows,modules,sources);
  const implicit=validateImplicit(inputs.implicit,rows);
  const limits=validateAssumptions(inputs.limits,rows);
  const boundaries=validateBoundaries(inputs.boundaries,modules,rows);
  const names = sorted(Object.keys(modules));
  const files = readdirSync('PhilLib',{recursive:true}).map(f=>f.replaceAll('\\','/')).filter(f=>f.endsWith('.lean'));
  const topics = files.filter(f=>f.includes('/')).map(f=>'PhilLib.'+f.slice(0,-5).replaceAll('/','.'));
  assert.deepEqual(names,sorted(topics),'Catalog and topic files disagree');
  assert.deepEqual(names,sorted(new Set(rows.map(r=>r.mod))),'Missing umbrella import or undocumented module');
  for (const name of Object.keys(reviews)) assert.ok(names.includes(name),'Unknown review target '+name);
  const cited = new Set();
  const states = new Map(), texts = new Map();
  for (const m of names) {
    const topic = modules[m];
    assert.ok(nonempty(topic.scope) && nonempty(topic.reviewQuestion) && areas.includes(topic.kind),m);
    assert.ok(/^[\w-]+\.md$/.test(topic.guide) && existsSync('docs/'+topic.guide),'Missing guide for '+m);
    assert.ok(Array.isArray(topic.sources) && new Set(topic.sources).size===topic.sources.length,m);
    if (topic.kind!=='infrastructure') assert.ok(topic.sources.length,'Missing source for '+m);
    for (const id of topic.sources) {
      assert.ok(Object.hasOwn(sources,id),'Unknown source '+id+' in '+m);
      cited.add(id);
    }
    const readings = groups.filter(g=>g.module===m);
    const notes = [...fidelity].filter(([,r])=>[r.result,r.repair].some(n=>linked.get(n)?.module===m));
    const history=readings.map(g=>reassessments.get(g.theorems[0])).filter(Boolean)
      .map(r=>[r,sources[r.old.source],r.additional&&sources[r.additional],
        r.repair&&sourceDigest(linked.get(r.repair).module)]);
    const derivations=readings.map(g=>origins.get(g.theorems[0])).filter(Boolean)
      .map(r=>[r,r.related.map(n=>sourceDigest(linked.get(n).module))]);
    const cases=[...studies,...counters].filter(c=>c.proofs.some(p=>linked.get(p.name).module===m))
      .map(c=>[c,sourceDigest('PhilLibTest.'+c.suite)]);
    const fingerprint = digest(JSON.stringify([toolchain,sourceDigest(m),topic,readings,
      readings.map(g=>register.evidence.get(g.theorems[0])),notes,history,derivations,boundaries.get(m),
      readings.flatMap(g=>g.theorems.map(n=>limits.get(n)??implicit.get(n)).filter(Boolean)).map(a=>[a,
        a.probes.map(p=>sourceDigest(p.url.slice(3,p.url.indexOf('.lean#')).replaceAll('/','.'))),
        a.refinements.map(p=>sourceDigest(linked.get(p.name).module))]),
      topic.sources.map(id=>sources[id]),topic.guide==='CaseFidelity.md'?null:read('docs/'+topic.guide),
      ...(inputs.files.has(m)?[sourceDigest('PhilLibTest.'+m.slice('PhilLib.'.length)),
        inputs.files.get(m),load(inputs.files.get(m))]:[]),
      ...cases]));
    const level = maturity(reviews[m],fingerprint,m,Boolean(readings.length));
    states.set(m,{level,fingerprint});
    texts.set(m,read(sourcePath(m)).split('\n'));
  }
  const urls = new Set();
  for (const [id,s] of Object.entries(sources)) {
    assert.ok(/^[\w-]+$/.test(id) && nonempty(s.title) && new URL(s.url).protocol==='https:',id);
    assert.ok(!urls.has(s.url),'Duplicate URL '+s.url);
    if(s.textUrl!==undefined) {
      assert.ok(new URL(s.textUrl).protocol==='https:'&&s.textUrl!==s.url&&!urls.has(s.textUrl),
        'Invalid or duplicate reading copy for '+id);
      urls.add(s.textUrl);
    }
    if(s.edition!==undefined||s.editionUrl!==undefined)
      assert.ok(nonempty(s.edition)&&new URL(s.editionUrl).protocol==='https:','Incomplete edition note for '+id);
    assert.ok(cited.has(id),'Unreferenced source '+id);
    if (s.year!==undefined) assert.ok(Number.isInteger(s.year) && s.year>0,id);
    urls.add(s.url);
  }
  const kinds = new Map(glossary);
  const theorems = rows.filter(isTheorem);
  const declared = new Set(theorems.map(r=>r.name));
  const comparisons = [];
  for (const r of rows) {
    const {mod,name,first,last,category,comparison:c}=r;
    const body = texts.get(mod).slice(first-1,last);
    assert.ok(body[0]?.includes(category+' ') && body[0].includes(name.split('.').at(-1)),
      'Source location mismatch for '+name+'. Run lake build.');
    assert.ok(nonempty(r.doc) && nonempty(r.sig) && nonempty(r.explicitSig),'Undocumented '+name);
    assert.ok(r.deps.every(ax=>theoremKinds.has(ax)),'Unsupported axiom in '+name);
    r.url = '../'+sourcePath(mod)+'#L'+first;
    r.deps = r.deps.join(', ') || 'none';
    if (!c.kind) continue;
    assert.ok(kinds.has(c.kind) && c.carrier && c.terms.every(nonempty),'Bad comparison '+name);
    const arity = {Trilemma:3,MinimalConflict:3,MinimalSufficient:4};
    assert.equal(c.terms.length,arity[c.kind]??2,'Unexpected arity for '+name);
    const {scope,guide} = modules[mod];
    comparisons.push({...c,area:mod.split('.')[1],module:mod,scope,guide,name,doc:r.doc,
      sig:r.sig,explicitSig:r.explicitSig,proof:body.join('\n'),url:r.url,deps:r.deps,uses:r.uses.filter(n=>declared.has(n))});
  }
  assert.ok(comparisons.length,'No checked comparisons');
  const panels=readPanels(read,load,comparisons,theorems);
  return {inputs,panels,studies,counters,rows,modules,sources,groups,baseline,toolchain,version,linked,names,states,reviews,register,fidelity,reassessments,
    limits,implicit,boundaries,origins,originByName,comparisons,theorems,facades:sorted(files.filter(f=>!f.includes('/')).map(f=>'PhilLib.'+f.slice(0,-5)))};
}
