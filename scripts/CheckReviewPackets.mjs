// Rehearse review handoff without generating an approval or publishing a report.
import assert from 'node:assert/strict';
import {existsSync} from 'node:fs';
import {read} from './Catalog.mjs';
import {reviewContext} from './ReviewPacket.mjs';

const {packet:render,db}=await reviewContext();
const links=new Set(),lines=new Map(),anchors=new Map();
const reviews=read('catalog/reviews.json');
const passages=new Map(), extraCopies=new Set();
for(const c of [...db.studies,...db.counters]) {
  for(const {name} of c.proofs) {
    if(!passages.has(name))passages.set(name,[]);
    passages.get(name).push(...(c.sources??c.passages));
  }
}
function check(text,module,rows){
  assert.ok(text.includes('Unfilled working material.'));
  assert.ok(text.includes(db.states.get(module).fingerprint));
  assert.equal([...text.matchAll(/^\*\*Theorem attribution\*\*/gm)].length,rows.length);
  for(const row of rows){
    const role=db.originByName.get(row.name).role;
    assert.ok(text.includes(row.explicitSig),row.name);
    assert.ok(text.includes('### [`'+row.name+'`]('+row.url.slice(3)+')'),row.name);
    assert.ok(text.includes('[`'+role+'`](docs/'+db.originByName.get(row.name).note+')'));
    // Both links must accompany the locator for this particular passage.
    // An unrelated bibliography entry elsewhere cannot satisfy this check.
    for(const p of passages.get(row.name)??[]) {
      const work=db.sources[p.key??p.source];
      const extra=p.url!==work.url && p.url!==work.textUrl;
      const locator=p.locator+(p.access?' Access `'+p.access+'`.':'');
      const citation=text.split('\n').find(line=>line.includes(locator) &&
        line.includes(']('+work.url+')') && line.includes(']('+p.url+')'));
      assert.ok(citation,'Missing passage for '+row.name+' at '+p.url);
      assert.equal(citation.includes('[passage copy]('+p.url+')'),extra,row.name);
      if(extra)extraCopies.add(p.url);
    }
  }
  for(const match of text.matchAll(/\]\(([^)\s]+)\)/g)){
    if(!match[1].startsWith('https://'))links.add(match[1]);
  }
}
for(const module of db.names){
  const rows=db.theorems.filter(d=>d.mod===module);
  check(render('--module',module),module,rows);
  for(const row of rows){
    const packet=render('--claim',row.name);
    check(packet,module,[row]);
    assert.ok(packet.includes('import '+module+'\n\n#check @'+row.name+'\n#print axioms '+row.name));
  }
}
for(const url of links){
  const [path,fragment]=url.split('#');
  assert.ok(existsSync(path),url);
  if(!fragment)continue;
  if(path.endsWith('.lean')){
    assert.match(fragment,/^L[1-9]\d*$/);
    if(!lines.has(path))lines.set(path,read(path).split('\n'));
    assert.ok(lines.get(path)[Number(fragment.slice(1))-1]?.trim(),url);
  }else if(path.endsWith('.md')){
    if(!anchors.has(path)){
      const content=read(path);
      anchors.set(path,new Set([...[...content.matchAll(/<a id="([^"]+)"/g)].map(m=>m[1]),
        ...[...content.matchAll(/^#+ (.+)$/gm)].map(m=>m[1].toLowerCase().replace(/[^\p{L}\p{N}_ -]/gu,'').replaceAll(' ','-'))]));
    }
    assert.ok(anchors.get(path).has(fragment),url);
  }
}
assert.throws(()=>render('--claim','PhilLib.Comparison.Strict'),/Unknown theorem/);
assert.throws(()=>render('--module','PhilLib.Unknown'),/Unknown topic/);
assert.equal(read('catalog/reviews.json'),reviews);
console.log('Checked worksheets for %d topics and %d theorems, including %d local links and %d distinct additional passage URLs.',
  db.names.length,db.theorems.length,links.size,extraCopies.size);
