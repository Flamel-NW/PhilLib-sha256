// Compare the compiled client source, the two exports and the offline view.
import assert from 'node:assert/strict';
import {runInNewContext} from 'node:vm';
import {read,load,catalog} from './Catalog.mjs';
import {clientChecks} from './ClientChecks.mjs';
import {assessGroup,renderVocabulary,vocabularyData,vocabularyFingerprint} from './Vocabulary.mjs';
import {parsePanel,matrixData,renderPanels} from './Matrix.mjs';

const html=read('docs/Matrix.html');
const data=html.match(/<script type="application\/json" id="data">([\s\S]*?)<\/script>/)[1];
const db=catalog(),matrix=matrixData(db);
assert.deepEqual(JSON.parse(data),matrix);
assert.deepEqual(load('docs/Matrix.json'),matrix);
assert.equal(read('docs/Matrix.md'),renderPanels(matrix));
const vocabulary=vocabularyData(db);
assert.deepEqual(vocabulary,load('docs/Vocabulary.json'));
assert.equal(read('docs/Vocabulary.md'),renderVocabulary(vocabulary));
const entries=new Map(vocabulary.declarations.map(d=>[d.name,d]));
for(const {name,terms} of vocabulary.overlaps){
  assert.ok(new Set(terms.map(n=>entries.get(n).module)).size>1);
  assert.deepEqual(terms,db.rows.filter(r=>!['theorem','lemma'].includes(r.category)&&
    r.name.endsWith('.'+name)).map(r=>r.name));
}
for(const d of vocabulary.declarations){
  assert.ok(d.doc&&d.signature);
  assert.deepEqual(d.signatures,db.theorems.filter(r=>r.signatureUses.includes(d.name)).map(r=>r.name));
}
// A declaration edit, a missing row or a detached check must request another assessment.
const reviewed=vocabulary.overlaps.find(g=>g.policy==='exact');
const rows=reviewed.terms.map(n=>db.rows.find(r=>r.name===n));
const mutate=delta=>assessGroup(reviewed.name,rows,{...reviewed,...delta});
assert.throws(()=>mutate({terms:reviewed.terms.slice(1)}),/membership changed/);
assert.throws(()=>mutate({tests:[]}),/Missing conversion test/);
assert.throws(()=>mutate({policy:'automatic'}),/invalid policy/);
const dirty=vocabularyFingerprint(rows,path=>'-- inserted\n'+read(path));
assert.throws(()=>mutate({fingerprint:dirty}),/Recheck vocabulary/);
const labels=['-- Sample.','-- extension: variation','example : True := trivial'];
const parseLink=lines=>clientChecks(lines,'test','extension',new Set(['variation']));
assert.equal(parseLink(labels).get('variation')[0].url,'../test#L3');
assert.throws(()=>parseLink(labels.slice(1)),/Missing extension/);
assert.throws(()=>parseLink(labels.slice(0,2)),/Unmatched extension/);
assert.throws(()=>parseLink([...labels,'example : True := trivial']),/Missing extension/);
assert.throws(()=>parseLink([labels[0],'-- extension: unknown',labels[2]]),/Unmatched extension/);
const vocabularyText=read('docs/Vocabulary.md'),matrixText=read('docs/Matrix.md');
for(const g of vocabulary.overlaps){
  assert.ok(Object.hasOwn(vocabulary.policies,g.policy));
  for(const t of g.tests)assert.ok(vocabularyText.includes(']('+t.url+')'));
}
const {panels,records}=matrix;
const sample=['-- panel: fixture | A test','-- scope: All cases','-- limit: A boundary','namespace Test',
  '-- position: One','abbrev A := first','-- position: Two','abbrev B := second',
  '-- position: Three','abbrev C := third','example : Strict A B := p',
  'example : Conflict C A := q','example : Independent B C := r','end Test'];
function parse(change){
  const lines=[...sample];
  change(lines);
  return parsePanel(lines,'file',0);
}
assert.equal(parse(()=>{}).pairs.length,3);
assert.throws(()=>parse(a=>a.splice(11,1)),/Missing matrix pair/);
assert.throws(()=>parse(a=>a[11]='example : Strict B A := p'),/Duplicate pair/);
assert.throws(()=>parse(a=>a[11]='example : Strict A D := p'),/Unknown or repeated/);
assert.throws(()=>parse(a=>a[11]='example : Reversal A C := p'),/Malformed matrix/);
assert.throws(()=>parse(a=>a[1]=''),/Missing panel context/);
assert.throws(()=>parse(a=>a[9]='abbrev A := first'),/duplicate position/);

class Element{
  children=[];
  events={};
  value='';
  replaceChildren(){this.children=[]}
  appendChild(item){this.children.push(item)}
  add(item){this.children.push(item)}
  setAttribute(k,v){this[k]=v}
  addEventListener(k,v){this.events[k]=v}
}
class Option{constructor(title,value){this.value=value}}
const dom=Object.fromEntries([...html.matchAll(/\bid="(\w+)"/g)].map(([,id])=>[id,new Element()]));
dom.data.textContent=data;
const document={getElementById:id=>dom[id],createElement:()=>new Element()};
const window=new Element(),location={hash:'#missing'};
runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1],{document,window,location,Option},{timeout:5000});
assert.equal(dom.question.value,panels[0].id);
assert.equal(dom.question.children.length,panels.length);
const states={Implies:'?-??',Strict:'+-+?',Equivalent:'?--?',Separates:'?+??',Compatible:'+???',
  Incomparable:'?++?',Independent:'++++',Conflict:'-++?'};
assert.deepEqual(load('.lake/phillib-profiles.json'),states);
const glyph={Strict:'⇒!',Equivalent:'⇔',Independent:'⊥₄',Conflict:'×',Implies:'⇒',Separates:'⇏',Compatible:'∩',Incomparable:'∥'};
const flip={Strict:'⇐!',Implies:'⇐',Separates:'⇍'};
const cells=el=>el.children.map(tr=>tr.children[1].textContent);
const expected=s=>[...s].map(v=>matrix.key[v]);
let count=0;
for(const p of panels){
  dom.question.value=p.id;
  dom.question.events.change();
  window.events.hashchange();
  assert.equal(location.hash,'#'+p.id);
  assert.equal(dom.title.textContent,p.title);
  assert.equal(dom.scope.textContent,p.scope);
  assert.equal(dom.limits.textContent,p.limit);
  assert.equal(dom.extension.textContent,p.question);
  assert.equal(dom.bridge.textContent,p.variation.bridge);
  assert.equal(dom.finding.textContent,p.variation.result);
  assert.equal(dom.boundary.textContent,p.variation.limit);
  const links=[...p.variation.results,...p.variation.tests];
  assert.ok(p.variation.tests.length);
  assert.deepEqual(dom.variations.children.map(li=>li.children[0].href),links.map(t=>t.url));
  for(const t of links)assert.ok(matrixText.includes(']('+t.url+')'));
  const grid=dom.grid.children;
  assert.equal(grid.length,p.positions.length+1);
  for(const [i,a] of p.positions.entries()){
    assert.equal(dom.positions.children[i].children[0].href,a.url);
    for(const [j,b] of p.positions.entries()){
      const cell=grid[i+1].children[j+1];
      if(i===j){assert.equal(cell.textContent,'·');continue}
      const e=p.pairs.find(x=>[x.left,x.right].includes(a.key)&&[x.left,x.right].includes(b.key));
      const button=cell.children[0],rev=e.right===a.key;
      button.events.click();
      assert.equal(dom.proof.href,e.url);
      assert.equal(button.textContent,(rev&&flip[e.kind])||glyph[e.kind]);
      const [both,l,r,neither]=states[e.kind];
      assert.deepEqual(cells(dom.evidence),expected(rev?both+r+l+neither:e.profile));
      assert.equal(button['aria-pressed'],'true');
      count++;
    }
  }
}
assert.equal(count,2*panels.flatMap(p=>p.pairs).length);
assert.equal(dom.matches.children.length,records.length);
const index=load('docs/Relationships.json').records;
for(const [i,r] of records.entries()){
  const orig=index[i];
  assert.equal(orig.theorem,r.name);
  assert.deepEqual(orig.matrices??[],panels.filter(p=>p.related.includes(r.name))
    .map(p=>({title:p.title,note:'Matrix.html#'+p.id})));
  assert.equal(orig.kind,r.kind);
  assert.deepEqual(orig.arguments,r.terms);
  assert.equal(orig.signature,r.signature);
  assert.equal(r.profile,states[r.kind]??null);
  dom.matches.value=r.name;
  dom.matches.events.change();
  assert.equal(dom.diagram.href,orig.diagram);
  assert.equal(dom.source.href,'../'+orig.proof);
  assert.equal(dom.signature.textContent,orig.signature);
  assert.deepEqual(cells(dom.regions),expected(r.profile??''));
}
dom.kind.value='Conflict';
dom.area.value='Social';
dom.search.value='preferences';
dom.search.events.input();
assert.deepEqual(dom.matches.children.map(x=>x.value),['PhilLib.Preferences.ordinal_conflict']);
dom.search.value='~no such result~';
dom.search.events.input();
assert.ok(dom.record.hidden);
dom.reset.events.click();
assert.ok(!dom.record.hidden);
assert.equal(dom.matches.children.length,records.length);
console.log('Checked %d vocabulary readings, %d conversion examples and %d variation proofs.',
  vocabulary.overlaps.length,vocabulary.overlaps.flatMap(g=>g.tests).length,panels.flatMap(p=>p.variation.tests).length);
console.log('Checked %d question panels, %d directed cells and %d named comparisons.',panels.length,count,records.length);
