// Run after Lean API extraction and rendering. Only Node built-ins are required.
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {topicRecords} from './Topics.mjs';
import {runInNewContext} from 'node:vm';

const read=path=>readFileSync(new URL('../'+path,import.meta.url),'utf8').replaceAll('\r\n','\n');
const html=read(process.argv[2]||'docs/Graph.html');
const data=html.match(/<script id="data" type="application\/json">([\s\S]*?)<\/script>/)[1];
const {rows,glossary}=JSON.parse(data);
const manifest=JSON.parse(read('docs/Relationships.json'));
const entry=new Map(manifest.records.map(r=>[r.theorem,r]));
const notes=new Map(JSON.parse(read('catalog/readings.json')).map(g=>[g.theorems[0],g]));
for(const {record} of topicRecords(path=>JSON.parse(read(path)))){
  for(const g of record.readings) notes.set(g.results[0].name,g);
}
const terms=new Map(glossary);
const api=JSON.parse(read('.lake/phillib-api.json')).filter(r=>r.comparison.kind);
const decls=new Map(api.map(r=>[r.name,r]));
assert.ok(rows.length);
assert.equal(rows.length,decls.size);
assert.equal(new Set(rows.map(r=>r.name)).size,rows.length);
assert.ok(!html.includes('__PHILLIB_GRAPH__'));

const reverse=new Map(rows.map(r=>[r.name,[]]));
const dependencies=r=>decls.get(r.name).uses.filter(n=>decls.has(n));
let edges=0;
for(const r of rows){
  const d=decls.get(r.name);
  assert.ok(d&&terms.has(r.kind),r.name);
  assert.equal(r.kind,d.comparison.kind,r.name);
  assert.equal(r.module,d.mod,r.name);
  assert.ok(r.scope&&r.guide&&r.proof&&r.carrier&&r.terms.every(t=>t.trim()),r.name);
  assert.equal(r.url,'../'+r.module.replaceAll('.','/')+'.lean#L'+d.first,r.name);
  assert.match(r.guide,/^[\w-]+\.md$/);
  assert.equal(r.carrier,d.comparison.carrier,r.name);
  assert.deepEqual(r.terms,d.comparison.terms,r.name);
  assert.equal(r.terms.length,({Trilemma:3,MinimalConflict:3,MinimalSufficient:4})[r.kind]??2,r.name);
  assert.equal(r.sig,d.sig,r.name);
  assert.equal(r.explicitSig,d.explicitSig,r.name);
  for(const n of dependencies(r)){
    reverse.get(n).push(r.name);
    edges++;
  }
}

// Minimal DOM for navigating the generated document as an offline file.
class Element{
  constructor(){this.replaceChildren();this.events={};this.dataset={};this.value=''}
  replaceChildren(){this.children=[]}
  appendChild(child){this.children.push(child)}
  add(option){this.appendChild(option)}
  setAttribute(k,v){this[k]=v}
  addEventListener(event,f){this.events[event]=f}
  focus(){this.focused=true}
}
class Option{constructor(title,value){this.value=value}}
const dom=Object.fromEntries([...html.matchAll(/\bid="(\w+)"/g)].map(([,id])=>[id,new Element()]));
dom.data.textContent=data;
const document={getElementById:id=>dom[id],createElement:()=>new Element()};
const window=new Element();
const hash=name=>'#'+encodeURIComponent(name);
const location={hash:hash(rows[0].name)};
const history={replaceState(_,title,url){location.hash=url}};
const linkTargets=el=>el.children.filter(c=>c.href).map(c=>c.href).sort();
const navigate=href=>{location.hash=href;window.events.hashchange()};
runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1],{document,window,Option,history,location},{timeout:5000});
assert.equal(dom.permalink.href,location.hash);
assert.equal(dom.matches.children.length,rows.length);

// Realizable (+), impossible (-), open (?). Order is both, only P, only Q,
// neither. A trilemma uses the three pairs and the triple instead.
const states={Implies:'?-??',Strict:'+-+?',Equivalent:'?--?',Separates:'?+??',Compatible:'+???',
  Incomparable:'?++?',Independent:'++++',Conflict:'-++?',Trilemma:'+++-',Reversal:'',
  MinimalConflict:'+-+',MinimalSufficient:'+-+'};
const symbols={yes:'+',no:'-',open:'?'};
for(const r of rows){
  navigate(hash(r.name));
  assert.equal(dom.permalink.textContent,r.name);
  assert.equal(dom.source.href,r.url);
  for(const key of ['carrier','sig','explicitSig','scope','proof'])assert.equal(dom[key].textContent,r[key]);
  assert.equal(dom.guide.href,r.guide);
  const record=entry.get(r.name);
  assert.equal(dom.semanticReview.href,record.semanticReview);
  const hidden=record.implicitReview,review=record.assumptionReview??hidden;
  assert.ok(review);
  if(hidden)assert.equal(dom.focus.textContent,({definition:'Definition',field:'Structure field',model:'Model choice'})[hidden.kind]);
  assert.equal(dom.limit.hidden,!review);
  assert.equal(dom.reason.textContent,review?.analysis??'');
  assert.equal(dom.variation.textContent,hidden?'Dependency path · '+hidden.path.map(n=>n.slice(8)).join(' → '):review.test);
  assert.deepEqual(linkTargets(dom.probeLinks),[review.note,...(hidden?[hidden.termUrl]:[]),...review.probes.map(p=>p.url),...review.refinements.map(p=>p.url)].sort());
  assert.equal(dom.binderSummary.textContent.includes('Restricted subtype'),record.subtypeCarrier);
  assert.deepEqual(dom.premises.children.map(c=>c.textContent),record.premises.map(p=>
    '#'+p.position+' · '+p.proposition+(p.occurs?'':' (no occurrence detected)')));
  const {reading,groupReview,origin}=entry.get(r.name);
  const note=notes.get(reading);
  assert.equal(dom.readingLabel.textContent,note.label);
  assert.equal(dom.readingLimit.textContent,note.limit);
  assert.ok(dom.finding.textContent&&dom.locator.textContent);
  assert.equal(dom.alternative.hidden,!groupReview);
  const links=linkTargets(dom.readingLinks);
  assert.deepEqual(links.filter(u=>u.startsWith('CaseFidelity.md#')),
    (record.caseStudies??[]).map(c=>c.note).sort());
  assert.ok(links.includes('Audit.md#'+reading.toLowerCase().replaceAll('.','')));
  assert.deepEqual(links.filter(u=>u.startsWith('Countermodels.md#')),
    (record.countermodels??[]).map(c=>c.note).sort());
  assert.deepEqual(links.filter(u=>u.startsWith('Matrix.html#')),
    (record.matrices??[]).map(c=>c.note).sort());
  if(groupReview){
    assert.ok(dom.rival.textContent&&links.includes(groupReview.note));
    assert.ok(links.includes('Bibliography.md#'+groupReview.source));
  } else assert.equal(dom.rival.textContent,'');
  assert.equal(dom.attribution.hidden,!origin);
  assert.equal(dom.attribution.textContent.split(' ')[0].toLowerCase(),origin?.role??'');
  assert.deepEqual(links.filter(u=>u.startsWith('Derivations.md#')),origin?[origin.note]:[]);
  if(origin)assert.deepEqual(links.filter(u=>u.startsWith('Bibliography.md#')),
    [origin.source??origin.context].filter(Boolean).map(id=>'Bibliography.md#'+id));
  assert.deepEqual(links.filter(u=>u.startsWith('#')),
    [...origin?.related??[],groupReview?.related].filter(Boolean).map(hash).sort());
  assert.equal(dom.meaning.textContent,terms.get(r.kind));
  const active=dom.matches.children.map(c=>c.children[0]).filter(c=>c['aria-current']==='true');
  assert.deepEqual(active.map(c=>c.href),[hash(r.name)]);
  const nodes=dom.diagram.children.filter(c=>c.className==='vertex');
  assert.deepEqual(nodes.map(c=>c.children[1].textContent),r.terms,r.name);
  const edge=dom.diagram.children.filter(c=>c.className!=='vertex');
  assert.equal(edge.length,1);
  assert.equal(edge[0].className,r.terms.length>2?'join':'edge');
  if(r.kind.startsWith('Minimal')){
    assert.deepEqual(nodes.map(c=>c.children[0].textContent),
      ['Index I','Background B','Family F','Goal G'].slice(0,r.terms.length));
    assert.equal(dom.evidence.children.at(-1).textContent,
      r.kind==='MinimalConflict'?'Each single deletion':'Each deletion without G');
  }
  assert.equal(dom.evidence.hidden,r.kind==='Reversal');
  assert.equal(dom.evidence.children.map(c=>symbols[c.dataset.state]).join(''),states[r.kind],r.name);
  assert.deepEqual(linkTargets(dom.uses),dependencies(r).map(hash).sort(),r.name);
  assert.deepEqual(linkTargets(dom.usedBy),reverse.get(r.name).map(hash).sort(),r.name);
}

// Filtering, stepping, clearing, and jumping across filtered areas.
for(const key of ['kind','area']){
  const select=dom[key];
  for(const option of select.children){
    select.value=option.value;
    select.events.change();
    assert.equal(dom.matches.children.length,rows.filter(r=>r[key]===option.value).length);
  }
  dom.clear.events.click();
}
for(const [value,check] of Object.entries({
  implicit:r=>r.implicitReview,definition:r=>r.implicitReview?.kind==='definition',
  field:r=>r.implicitReview?.kind==='field',model:r=>r.implicitReview?.kind==='model',
  tested:r=>r.assumptionReview,subtype:r=>r.subtypeCarrier,
  premise:r=>r.premises.length,both:r=>r.premises.length&&r.subtypeCarrier
})){
  dom.restriction.value=value;
  dom.restriction.events.change();
  const expected=manifest.records.filter(check).map(r=>hash(r.theorem));
  assert.deepEqual(dom.matches.children.map(c=>c.children[0].href),expected);
}
dom.clear.events.click();
assert.equal(dom.restriction.value,'');
const roleOf=r=>entry.get(r.name).origin.role;
assert.deepEqual(dom.role.children.map(o=>o.value),['attested','adapted','local','unresolved']);
for(const option of dom.role.children){
  dom.role.value=option.value;
  dom.role.events.change();
  const expected=rows.filter(r=>roleOf(r)===option.value);
  assert.deepEqual(dom.matches.children.map(c=>c.children[0].href),expected.map(r=>hash(r.name)));
}
dom.role.value='local';
dom.kind.value='Equivalent';
dom.query.value='williamson-1997';
dom.query.events.input();
assert.ok(dom.matches.children.some(c=>c.children[0].href===hash('PhilLib.Evidence.base_iff')));
navigate(hash('PhilLib.Defeasible.disjunctive_strict'));
assert.equal(dom.role.value,'');
assert.equal(dom.kind.value,'');
// A case can link several comparisons, and the same comparison can serve several cases.
for(const c of JSON.parse(read('docs/Countermodels.json')).countermodels){
  const expected=c.proofs.filter(p=>p.kind);
  if(!expected.length)continue;
  dom.clear.events.click();
  dom.query.value=c.title;
  dom.query.events.input();
  const targets=new Set(dom.matches.children.map(child=>child.children[0].href));
  for(const p of expected)assert.ok(targets.has(hash(p.name)),c.title+' missing '+p.name);
}
dom.clear.events.click();
dom.query.value=rows[0].name.toUpperCase();
dom.query.events.input();
assert.ok(dom.matches.children.length);
dom.query.value='no_matching_theorem_here';
dom.query.events.input();
assert.ok(dom.panel.hidden&&!dom.empty.hidden);
navigate(hash(rows[0].name));
assert.ok(!dom.panel.hidden&&dom.empty.hidden);
assert.equal(dom.query.value,'');
assert.ok(dom.prev.disabled);
dom.next.events.click();
window.events.hashchange();
assert.equal(dom.permalink.textContent,rows[1].name);
dom.prev.events.click();
window.events.hashchange();
assert.equal(dom.permalink.textContent,rows[0].name);
console.log('Checked %d diagrams, %d proof connections, model evidence and navigation.',rows.length,edges);
