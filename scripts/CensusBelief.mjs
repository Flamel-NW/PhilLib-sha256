// Enumerate relations by row bitsets and test the modal schemas on every
// one-letter valuation. No theorem data is used to decide a schema.
import assert from 'node:assert/strict';

const range = n => Array.from({length:n}, (_,i)=>i);
const subset = (x,y) => (x & y) === x;

function frames(n) {
  const worlds = range(n), propositions = range(2**n);
  const result = [];
  for (const code of range(2**(n*n))) {
    const row = worlds.map(w=>(code >> (n*w)) & (2**n-1));
    const box = propositions.map(p=>worlds.reduce((s,w)=>s | (subset(row[w],p) ? 1<<w : 0),0));
    const T = propositions.every(p=>subset(box[p],p));
    const D = propositions.every(p=>subset(box[p],(2**n-1)^box[(2**n-1)^p]));
    const four = propositions.every(p=>subset(box[p],box[box[p]]));
    const five = propositions.every(p=>subset((2**n-1)^box[p],box[(2**n-1)^box[p]]));
    result.push({row,box,T,kd45:D && four && five,s4:T && four,s5:T && four && five});
  }
  return result;
}

export function censusBelief() {
  const lines = [];
  for(const n of range(4)) {
    const relations = frames(n);
    let count = 0, strict = 0, independent = 0, expansions = 0;
    for(const b of relations.filter(r=>r.kd45)) {
      count++;
      const s5 = [], cases = new Set();
      let lower = false, separation = false;
      for(const k of relations.filter(r=>r.s4)) {
        const inclusion = k.box.every((kp,p)=>subset(kp,b.box[p]));
        const awareness = b.box.every(bp=>subset(bp,k.box[bp]));
        const reverse = b.box.every((bp,p)=>subset(bp,b.box[k.box[p]]));
        if(k.s5) {
          cases.add(Number(inclusion)*2 + Number(awareness));
          if(!b.T) assert.ok(!inclusion || !reverse);
        }
        if(!inclusion || !awareness) continue;
        expansions++;
        if(k.s5) s5.push(k);
        else separation = true;
        if(k.box.every((kp,p)=>kp===(p & b.box[p]))) lower = true;
      }
      assert.ok(lower);
      assert.equal(s5.length,1);
      const k = s5[0];
      for(const w of range(n)) for(const v of range(n)) {
        assert.equal(Boolean(k.row[w] & (1<<v)),b.row[w]===b.row[v]);
      }
      assert.equal(separation,!b.T);
      // Two valuations agree on the reflexive belief cone but disagree on Kp.
      const hidden = range(n).some(w=>!subset(k.row[w],b.row[w] | (1<<w)));
      assert.equal(hidden,!b.T);
      const cells = new Set(b.row).size;
      assert.equal(cases.size===4,cells>1 && cells<n);
      if(separation) strict++;
      if(cases.size===4) independent++;
    }
    lines.push('| '+[n,relations.length,count,expansions,strict,independent].join(' | ')+' |');
  }
  return [
    '## Knowledge and belief',
    'For each labeled world set evaluate D, T, 4, 5 and the three interaction schemas on all subsets of worlds. Keep KD45 belief relations fixed while varying S4 knowledge. Count a bridged S4 expansion once per pair (B, K). The last two columns count belief relations admitting a bridged non-S5 expansion or all four bridge combinations under S5, respectively.',
    ['| Worlds | Relations | KD45 | Bridged S4 pairs | S4 separates | Independent bridges |',
      '| ---: | ---: | ---: | ---: | ---: | ---: |',...lines].join('\n'),
    'Each KD45 relation yielded one bridged S5 expansion. Its box can see beyond the current world and belief successors exactly in the nonfactive cases. This is a finite check of the obstruction. [The proof by induction on formulas](BeliefScope.md) covers unbounded modal depth.'
  ].join('\n\n');
}
