// Independent finite checks for docs/RightsScope.md. No project imports or file I/O.
import assert from 'node:assert/strict';

const orders = ['abc', 'acb', 'bac', 'bca', 'cab', 'cba'];
const edges = ['ab', 'ba', 'ac', 'ca', 'bc', 'cb'];
const menus = ['a', 'b', 'c', 'ab', 'ac', 'bc', 'abc'];
const prefers = (order, [x, y]) => order.indexOf(x) < order.indexOf(y);
const profiles = orders.flatMap(l => orders.map(p => ({
  id: l + '/' + p,
  votes: Object.fromEntries(edges.map(e => [e, Number(prefers(l,e))*2 + Number(prefers(p,e))])),
})));

// Self-loops are excluded by all four tests. A missing diagonal bit reads as false.
const relations = Array.from({length: 64}, (_, mask) =>
  Object.fromEntries(edges.map((e,i) => [e, Boolean(mask & (1 << i))])));
const asymmetric = r => edges.every(([x,y]) => !r[x+y] || !r[y+x]);
const viable = r => menus.every(m => [...m].some(x => [...m].every(y => !r[y+x])));
const strict = r => orders.some(o => edges.every(e => r[e] === prefers(o,e)));
const partial = r => asymmetric(r) && orders.every(([x,y,z]) => !r[x+y] || !r[y+z] || r[x+z]);
const rights = (v,r) => ['bc','cb'].every(e => r[e] === Boolean(v[e] & 2)) &&
  ['ac','ca'].every(e => r[e] === Boolean(v[e] & 1));

// Compute all locally admissible outputs first, then test simultaneous IIA directly.
function check(test, pareto, expected) {
  const outputs = relations.filter(test);
  const options = profiles.map(({votes: v}) => outputs.filter(r =>
    rights(v,r) && (!pareto || edges.every(e => v[e] !== 3 || r[e]))));
  const feasible = profiles.filter((_,i) => options[i].length).map(p => p.id);
  const conflicts = [];
  let pairs = 0;
  for (const [i,p] of profiles.entries()) {
    for (let j = i+1; j < profiles.length; j++) {
      if (!options[i].length || !options[j].length) continue;
      pairs++;
      const q = profiles[j];
      const fixed = edges.filter(e => p.votes[e] === q.votes[e]);
      if (!options[i].some(r => options[j].some(s => fixed.every(e => r[e] === s[e]))))
        conflicts.push([p.id, q.id]);
    }
  }
  const row = [outputs.length, feasible.length, pairs, pairs - conflicts.length];
  assert.deepEqual(row, expected, test.name + ' Pareto=' + pareto);
  console.log(test.name, 'Pareto=' + pareto, ...row);
  return {feasible, conflicts};
}

console.log('Output Pareto Relations Profiles Pairs PairsWithIIA');
const ranked = check(strict, true, [6,34,561,553]);
assert.deepEqual(check(viable, true, [25,34,561,561]).feasible, ranked.feasible);
check(asymmetric, true, [27,36,630,630]);
assert.deepEqual(check(partial, true, [19,34,561,553]), ranked);
const safe = id => ranked.feasible.includes(id);
assert.deepEqual(profiles.map(p => p.id).filter(id => !safe(id)), ['abc/cab','cba/bac']);
const unanimous = n => n === 0 || n === 3;
assert.equal(profiles.filter(p => unanimous(p.votes.ab)).length, 18);
assert.ok(profiles.every(p => safe(p.id) || unanimous(p.votes.ab)));

const blocks = [
  [['abc/bca','abc/cba'], ['acb/bac','cab/bac']],
  [['bac/cab','bca/cab'], ['cba/abc','cba/acb']],
];
assert.deepEqual(ranked.conflicts, blocks.flatMap(([left,right]) =>
  left.flatMap(x => right.map(y => [x,y]))));
const deferring = profiles.filter(({votes:v}) => unanimous(v.ac) || unanimous(v.bc)).map(p => p.id);
assert.equal(deferring.length, 26);
assert.ok(deferring.every(safe));
assert.deepEqual(ranked.conflicts.filter(pair => pair.every(x => deferring.includes(x))),
  [['abc/bca','acb/bac'], ['bca/cab','cba/acb']]);

// Enumerate subsets of the eight nonisolated vertices. Every isolate is optional
// for independence and mandatory for maximality. Sufficiency uses strict_domains.
const active = [...new Set(ranked.conflicts.flat())];
const isolated = ranked.feasible.length - active.length;
assert.equal(isolated, 26);
const independent = set => !ranked.conflicts.some(pair => pair.every(x => set.includes(x)));
const subsets = active.reduce((sets,x) => sets.concat(sets.map(s => [...s,x])), [[]]);
const good = subsets.filter(independent);
const maximal = good.filter(s => active.every(x => s.includes(x) || !independent([...s,x])));
assert.equal(good.length * 2**isolated, 7**2 * 2**26);
assert.deepEqual(maximal.map(s => s.length + isolated), [30,30,30,30]);

// Remove unanimity globally, then restrict back to the original safe domain.
const relaxed = check(strict, false, [6,36,630,614]);
assert.deepEqual(check(partial, false, [19,36,630,614]), relaxed);
assert.deepEqual(relaxed.conflicts.filter(pair => pair.every(safe)), ranked.conflicts);
check(viable, false, [25,36,630,630]);
console.log('Verified two K2,2 blocks, 26 isolates, four maximal domains of size 30.');
console.log('All eight strict conflicts on the safe domain survive removal of Pareto.');
