// Test ordered pairs of individual ballots against all binary social relations.
import assert from 'node:assert/strict';

const candidates = [0,1,2];
const pairs = candidates.flatMap(x=>candidates.map(y=>[x,y]));
const menus = Array.from({length:7},(_,i)=>candidates.filter(x=>((i+1)>>x)&1));
const edge = (r,x,y) => Boolean(r & (1 << (3*x+y)));
const everyPair = f => pairs.every(([x,y])=>f(x,y));

function asymmetric(r) {
  return everyPair((x,y)=>!edge(r,x,y) || !edge(r,y,x));
}
function ranking(r) {
  return asymmetric(r) && everyPair((x,y)=>
    (x===y || edge(r,x,y) || edge(r,y,x)) &&
    candidates.every(z=>!edge(r,x,y) || !edge(r,y,z) || edge(r,x,z)));
}
function viable(r) {
  return menus.every(m=>m.some(x=>m.every(y=>!edge(r,y,x))));
}
function demands([l,p],r) {
  return everyPair((x,y)=>{
    if(edge(l,x,y) && edge(p,x,y) && !edge(r,x,y)) return false;
    if(x+y===3 && edge(l,x,y) && !edge(r,x,y)) return false;
    if(x+y===2 && x!==y && edge(p,x,y) && !edge(r,x,y)) return false;
    return true;
  });
}
function same(u,v,x,y) {
  return u.every((r,i)=>edge(r,x,y)===edge(v[i],x,y));
}
function iia(u,v,r,s) {
  return everyPair((x,y)=>!same(u,v,x,y) || edge(r,x,y)===edge(s,x,y));
}
const chainA = ([l,p])=>edge(p,0,2) && edge(l,2,1);
const chainB = ([l,p])=>edge(l,1,2) && edge(p,2,0);
function safe(u) {
  return !(chainA(u) && u.every(r=>edge(r,1,0))) &&
         !(chainB(u) && u.every(r=>edge(r,0,1)));
}

export function censusRights() {
  const relations = Array.from({length:512},(_,i)=>i);
  const orders = relations.filter(ranking);
  assert.equal(orders.length,6);
  const profiles = orders.flatMap(l=>orders.map(p=>[l,p]));
  const checks = [['Strict ranking',ranking],['Undominated choice on every menu',viable],
    ['Asymmetry',asymmetric]];
  const rows = [];
  for(const [label,test] of checks) {
    const outputs = relations.filter(test);
    const choices = profiles.map(u=>outputs.filter(r=>demands(u,r)));
    let local = 0, across = 0;
    for(const [i,u] of profiles.entries()) {
      assert.equal(choices[i].length>0,test===asymmetric || safe(u));
      for(let j=0;j<i;j++) {
        const v = profiles[j];
        const possible = choices[i].some(r=>choices[j].some(s=>iia(u,v,r,s)));
        const coherent = !(same(u,v,0,1) && ((chainA(u) && chainB(v)) || (chainB(u) && chainA(v))));
        assert.equal(possible,test===asymmetric || (safe(u) && safe(v) && (test!==ranking || coherent)));
        if(choices[i].length && choices[j].length) local++;
        if(possible) across++;
      }
    }
    rows.push('| '+[label,outputs.length,choices.filter(c=>c.length).length,local,across].join(' | ')+' |');
    if(test===ranking) assert.ok(across<local);
  }
  return [
    '## Rights and unanimity',
    'Each person submits one of six strict rankings. At each of the 36 ordered profiles, filter all 512 binary relations by the [two protected pairs and unanimity](RightsScope.md). For each of the 630 unordered pairs of distinct profiles, search for two outputs that preserve each social verdict whenever both individual votes on that pair are unchanged.',
    ['| Output criterion | Relations before demands | Feasible profiles | Two-profile domains without IIA | With IIA |',
      '| --- | ---: | ---: | ---: | ---: |',...rows].join('\n'),
    'The search for outputs uses the original demands directly. Each result is checked against the chain and coherence conditions. Larger domains are covered by the Lean proofs, outside this enumeration.'
  ].join('\n\n');
}
