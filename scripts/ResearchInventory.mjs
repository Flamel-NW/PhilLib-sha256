// Run after lake env lean scripts/Index.lean. No remote calls or source changes.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {load, read} from './Catalog.mjs';
import {currentSignature,liftWorlds} from './Worlds.mjs';

const api = load('.lake/phillib-api.json');
const isResult = d => ['theorem', 'lemma'].includes(d.category);
const all = api.filter(isResult);
const byName = new Map(all.map(t => [t.name, t]));
const groups = load('docs/Attributions.json').groups;
const origins = new Map(groups.flatMap(g => g.results.map(r => [r.name, r.role])));
const letters = {attested:'A', adapted:'R', local:'L', unresolved:'U'};
const cases = ['Epistemology.BeliefScope', 'Science.RavenScope',
  'Metaphysics.FissionScope', 'Ethics.RightsScope'].map(m => 'PhilLib.' + m);
const selected = all.filter(t => cases.includes(t.mod));
const names = new Set(selected.map(t => t.name));
const pilotGroups = groups.filter(g => g.results.some(r => names.has(r.name)));
const link = t => '[`' + t.name.split('Scope.').at(-1) + '`](../' +
  t.mod.replaceAll('.', '/') + '.lean#L' + t.first + ') ' + letters[origins.get(t.name)] +
  (t.comparison.kind ? '†' : '');
const lines = read('docs/CaseRegister.md').split('\n').filter(l => l.startsWith('| [`'));
const expected = pilotGroups.map(g => g.results.map(r => link(byName.get(r.name))).join(' · '));
assert.deepEqual(lines.map(l => l.split(' | ')[0].slice(2)).sort(), expected.sort());
assert.equal(pilotGroups.flatMap(g => g.results).length, selected.length);
console.log('Checked %d register groups and %d result links.', lines.length, selected.length);

// A digest of the listed topic sources only, independent of docs and checkout paths.
const hash = createHash('sha256');
const modules = [...new Set(api.map(r=>r.mod))].sort();
for (const mod of modules) {
  const path = mod.replaceAll('.', '/') + '.lean';
  hash.update(path + '\0' + read(path) + '\0');
}
console.log('%d topic files, SHA-256 %s', modules.length, hash.digest('hex'));

const common = new Set([
  'Logic.Comparison', 'Logic.Background', 'Logic.Interactions', 'Logic.MinimalConflict',
  'Foundations.Alignment', 'Foundations.Reflection', 'Foundations.Regions',
  'Foundations.Semantics', 'Foundations.Translation', 'Foundations.WitnessTransfer'
].map(m => 'PhilLib.' + m));
const broad = new Set(modules.filter(m => /^PhilLib\.(Logic|Foundations)\./.test(m)));
const distinct = xs => new Set(xs).size;
const proofRefs = (t, index) => t.uses.filter(n => !t.signatureUses.includes(n)).map(n => index.get(n))
  .filter(d => d && d.mod !== t.mod);
const refs = t => proofRefs(t, byName);
function show(label, rows, pool = common) {
  const uses = t => refs(t).filter(d => pool.has(d.mod));
  const linked = rows.filter(t => uses(t).length);
  console.log(label, rows.length, rows.filter(t => t.comparison.kind).length,
    ...Object.keys(letters).map(k => rows.filter(t => origins.get(t.name) === k).length),
    rows.filter(t => refs(t).length).length, linked.length,
    distinct(linked.map(t => t.mod)), distinct(linked.flatMap(t => uses(t).map(d => d.name))));
}
console.log('Sample Results Comparisons A R L U OtherModule Pool Consumers Lemmas');
show('Library', all);
show('OutsideCommon', all.filter(t => !common.has(t.mod)));
for (const m of cases) show(m, selected.filter(t => t.mod === m));
show('Cases', selected);
show('CasesBroad', selected, broad);
for (const t of selected)
  for (const d of refs(t).filter(d => common.has(d.mod))) console.log(t.name, '<-', d.name);

// Optional same-cohort comparison. The older index is a local artifact from
// scripts/Index.lean. Never drop a changed signature or a lost result silently.
if (process.argv.length > 2) {
  assert.equal(process.argv.length, 4, 'Expected --baseline path/to/phillib-api.json');
  assert.equal(process.argv[2], '--baseline');
  const baseline = load(process.argv[3]);
  assert.ok(Array.isArray(baseline) && baseline.length, 'Expected a nonempty API index');
  const current = new Map(api.map(d => [d.name, d]));
  const prior = new Set(baseline.map(d => d.name));
  assert.equal(prior.size, baseline.length, 'Duplicate baseline names');
  const reduced = [];
  const generalizations = [];
  const normalize = s => s.replace(/\s+/g,' ').trim();
  for (const old of baseline) {
    const next = current.get(old.name);
    assert.ok(next, 'Missing declaration ' + old.name);
    for (const key of ['mod', 'category']) {
      assert.equal(next[key], old[key], 'Changed ' + key + ' for ' + old.name);
    }
    if (next.explicitSig===old.explicitSig) {
      assert.equal(next.sig,old.sig,'Changed compact signature for '+old.name);
    } else {
      const expected=currentSignature(old.name,old.mod,old.category,normalize(old.explicitSig));
      assert.notEqual(expected,normalize(old.explicitSig),'Unexpected type change for '+old.name);
      assert.equal(normalize(next.explicitSig),expected,'Changed explicit type for '+old.name);
      assert.equal(normalize(next.sig),liftWorlds(old.name,normalize(old.sig)),'Changed compact type for '+old.name);
      generalizations.push(old.name);
    }
    assert.deepEqual(next.comparison, old.comparison, 'Changed comparison data for ' + old.name);
    assert.deepEqual(next.signatureUses, old.signatureUses, 'Changed signature references for ' + old.name);
    for (const axiom of next.deps) {
      assert.ok(old.deps.includes(axiom), old.name + ' now depends on ' + axiom);
    }
    if (old.deps.length > next.deps.length) reduced.push(old.name);
  }
  console.log('Matched %d signatures exactly and %d by the world generalization contract. Reduced axiom dependencies on %d.',
    prior.size-generalizations.length,generalizations.length,reduced.length);
  const previous = new Map(baseline.filter(isResult).map(d => [d.name, d]));
  const cohort = [...previous.values()];
  assert.ok(cohort.length, 'Expected theorems in baseline');
  const added = new Set(all.filter(d => !prior.has(d.name)).map(d => d.name));
  // Keep the module selection fixed even if the set of available lemmas changes.
  const foundations = new Set([...read('PhilLib/Foundations.lean').matchAll(/^import (PhilLib\.\S+)$/gm)]
    .map(m => m[1]));
  assert.ok(foundations.size);
  const consumers = (rows, source, keep) => rows.filter(t =>
    proofRefs(source.get(t.name), source).some(keep));
  console.log('Cohort Theorems Before After NewlyLinked NoLongerLinked');
  function compare(label, rows, keep) {
    const before = new Set(consumers(rows, previous, keep).map(t => t.name));
    const after = new Set(consumers(rows, byName, keep).map(t => t.name));
    const retained = rows.filter(t => before.has(t.name) && after.has(t.name)).length;
    console.log(label, rows.length, before.size, after.size, after.size - retained, before.size - retained);
  }
  const pilots = cohort.filter(t => cases.includes(t.mod));
  compare('OtherModule', cohort, () => true);
  compare('Common', cohort, d => common.has(d.mod));
  compare('Foundations', cohort.filter(t => !foundations.has(t.mod)), d => foundations.has(d.mod));
  compare('CasesCommon', pilots, d => common.has(d.mod));
  const clients = consumers(cohort, byName, d => added.has(d.name));
  console.log('%d previous theorems in %d modules directly use new theorems from another module.',
    clients.length, distinct(clients.map(t => t.mod)));
}
