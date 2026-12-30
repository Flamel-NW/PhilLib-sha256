// Read cell endpoints and direction from each compiled client statement.
// No closure across panels, signatures, topic tags or matching printed names.
import assert from 'node:assert/strict';
import {readdirSync,readFileSync} from 'node:fs';
import {clientLines,reviewedClients} from './ClientChecks.mjs';

// Lean proves these bounds and supplies the table through scripts/Index.lean.
const profiles=JSON.parse(readFileSync('.lake/phillib-profiles.json','utf8'));
for(const p of Object.values(profiles))assert.match(p,/^[+?-]{4}$/);
const special=['MinimalConflict','MinimalSufficient','Trilemma','Reversal'];
const symbol={Strict:'⇒!',Equivalent:'⇔',Conflict:'×',Independent:'⊥₄',
  Implies:'⇒',Separates:'⇏',Compatible:'∩',Incomparable:'∥'};
const reverse={Strict:'⇐!',Implies:'⇐',Separates:'⇍'};
const text=s=>typeof s==='string'&&s.trim().length>0;
const badge=(edge,left)=>left===edge.left?symbol[edge.kind]:reverse[edge.kind]??symbol[edge.kind];

export function parsePanel(block,path,start){
  const [title,scope,limit,ns]=block;
  const head=title.match(/^-- panel: ([a-z][a-z-]*) \| (.+)$/);
  assert.ok(head&&scope.startsWith('-- scope: ')&&limit.startsWith('-- limit: ')&&
    /^namespace [A-Za-z]+$/.test(ns),'Missing panel context '+title);
  const id=head[1],name=ns.slice(10);
  const end=block.indexOf('end '+name);
  assert.ok(end>3&&[head[2],scope.slice(10),limit.slice(10)].every(text),'Missing scope or end '+id);
  const url=i=>'../'+path+'#L'+(start+i+1);
  const positions=[],pairs=[],resolved=new Set(),labels=new Set(),keys=new Set();
  for(const [i,line] of block.entries()){
    if(line.startsWith('-- position:')){
      const m=block[i+1]?.match(/^abbrev ([A-Za-z]+)\b.*:=/);
      const label=line.slice(13).trim();
      assert.ok(i<end&&m&&label&&!keys.has(m[1])&&!labels.has(label),'Invalid or duplicate position in '+id);
      keys.add(m[1]);
      labels.add(label);
      positions.push({key:m[1],label,url:url(i+1),definition:block[i+1]});
    }
    if(!/^example\b/.test(line))continue;
    const m=line.match(/^example : ([A-Za-z]+) ([A-Za-z]+) ([A-Za-z]+) :=/);
    assert.ok(i<end&&m&&Object.hasOwn(profiles,m[1]),'Malformed matrix claim in '+id);
    const [,kind,left,right]=m;
    const pair=[left,right].sort().join('/');
    assert.ok(keys.has(left)&&keys.has(right)&&left!==right,'Unknown or repeated endpoint in '+id);
    assert.ok(!resolved.has(pair),'Duplicate pair '+id+' '+pair);
    resolved.add(pair);
    pairs.push({left,right,kind,url:url(i),profile:profiles[kind]});
  }
  assert.ok(keys.size>=3&&pairs.length===keys.size*(keys.size-1)/2,'Missing matrix pair in '+id);
  return {id,title:head[2],scope:scope.slice(10),limit:limit.slice(10),url:url(0),positions,pairs};
}

export function readPanels(read,load,comparisons,theorems){
  const publicResults=new Map(theorems.map(r=>[r.name,r.url]));
  const extensions=reviewedClients(read,load,{directory:'extensions',prefix:'Extensions',
    tag:'extension',key:'id',fields:['bridge','result','limit']});
  const panels=[],indexed=new Set(comparisons.map(c=>c.name)),notes=load('catalog/matrix.json');
  const files=readdirSync('PhilLibTest').filter(f=>/^Matrix\w+\.lean$/.test(f)).sort();
  for(const file of files){
    const path='PhilLibTest/'+file;
    const lines=clientLines(read(path)), cuts=lines.flatMap((l,i)=>l.startsWith('-- panel:')?[i]:[]);
    assert.ok(cuts.length&&clientLines(read('PhilLibTest.lean')).includes('import PhilLibTest.'+file.slice(0,-5)),
      'Missing matrix suite '+file);
    assert.ok(!lines.slice(0,cuts[0]).some(l=>l.startsWith('example')),'Unlinked cell in '+file);
    cuts.forEach((start,j)=>{
      const panel=parsePanel(lines.slice(start,cuts[j+1]),path,start);
      const note=notes[panel.id];
      assert.ok(note&&['open','unaligned'].includes(note.status)&&text(note.question)&&
        Array.isArray(note.related)&&note.related.length&&new Set(note.related).size===note.related.length&&
        note.related.every(n=>indexed.has(n)),'Invalid matrix references '+panel.id);
      const test=extensions.get(panel.id);
      assert.ok(test?.tests.length,'Missing extension proof '+panel.id);
      const {id,results=[],...variation}=test;
      assert.ok(Array.isArray(results)&&new Set(results).size===results.length&&
        results.every(n=>publicResults.has(n)),'Unresolved extension results '+id);
      variation.results=results.map(name=>({name,url:publicResults.get(name)}));
      panels.push({...panel,...note,variation});
    });
  }
  assert.deepEqual(panels.map(p=>p.id).sort(),Object.keys(notes).sort(),'Matrix coverage');
  assert.equal(extensions.size,panels.length,'Unlinked matrix variation');
  return panels;
}

export const panelLinks=(panels,name)=>panels.filter(p=>p.related.includes(name))
  .map(p=>({title:p.title,note:'Matrix.html#'+p.id}));

export function matrixData(db){
  const {version,toolchain,comparisons,panels}=db;
  const records=comparisons.map(c=>{
    const {name,area,kind,carrier,terms,url,doc,explicitSig}=c;
    assert.ok(Object.hasOwn(profiles,kind)||special.includes(kind),'Unclassified kind '+kind);
    const topics=db.register.subjects.get(db.linked.get(name).theorems[0]);
    return {name,area,kind,carrier,terms,url,doc,signature:explicitSig,
      profile:profiles[kind]??null,topics,review:(db.limits.get(name)??db.implicit.get(name)).note};
  });
  return {version,toolchain,columns:['both','firstOnly','secondOnly','neither'],
    key:{'+':'witnessed','-':'excluded','?':'unspecified by this relation'},
    panels,records};
}

export function renderPanels({panels,records}){
  const n=panels.reduce((s,p)=>s+p.pairs.length,0);
  const binary=records.filter(r=>r.profile).length;
  const out=['# Theory comparison matrices',
    '[Interactive view](Matrix.html) · [Structured matrix](Matrix.json) · [Alignments](Alignment.md) · [Proof graph](Graph.html) · [Comparison definitions](../PhilLib/Logic/Comparison.lean) · [Verified region constraints](../PhilLib/Foundations/Regions.lean)',
    'These '+panels.length+' panels check '+n+' unordered pairs on fixed interpretations. Each cell links to a Lean client proof. Read from row to column. A reversed arrow points back to the stronger reading. The diagonal repeats a position. Related public comparisons can use other carriers. Only the linked cell proves this particular pairing.',
    '⇒! means strict implication with a positive instance and a counterexample to the converse. ⇔ means agreement on this class. × marks individual satisfiability with no common model. ⊥₄ marks all four combinations witnessed. An equivalence alone promises no positive instance.',
    'The interactive index also covers '+binary+' binary predicate comparisons among '+records.length+' named comparisons. A question mark means that this proof form alone does not settle a region. Rankings with a reversal and results about families or triples keep their own signatures. The display never infers an entailment from shared topic tags.',
    'The [region theorem](../PhilLib/Foundations/Regions.lean) verifies the four entries for each binary relation. The extractor exports the constraints from Lean. Every combination of unspecified entries can be realized when predicates and carriers are unrestricted. For fixed theories, [additional information](../PhilLibTest/Regions.lean) may constrain them.',
    'Each panel now tests a variation. The original question records what the base comparison left open or which interpretation it lacked. The '+panels.flatMap(p=>p.variation.tests).length+' additional Lean checks concern the stated bridges and leave the base cells unchanged. Public results and test examples are linked separately. These variations are PhilLib deductions.',
    '## Questions',panels.map(p=>'- ['+p.title+'](#panel-'+p.id+')').join('\n')];
  for(const p of panels){
    const keys=p.positions.map(x=>x.key);
    const rows=keys.map(k=>'| '+k+' | '+keys.map(y=>{
      if(k===y)return '·';
      const e=p.pairs.find(a=>[a.left,a.right].includes(k)&&[a.left,a.right].includes(y));
      return '['+badge(e,k)+']('+e.url+')';
    }).join(' | ')+' |');
    out.push('<a id="panel-'+p.id+'"></a>','## '+p.title,p.scope,
      p.positions.map(x=>'- ['+x.key+']('+x.url+') — '+x.label).join('\n'),
      ['| Row | '+keys.join(' | ')+' |','| --- |'+' :---: |'.repeat(keys.length),...rows].join('\n'),
      p.limit,'### '+(p.status==='open'?'Vary the background':'Supply a bridge'),p.question,
      '**Interpretation**  '+p.variation.bridge,'**Result**  '+p.variation.result,
      '**Limit**  '+p.variation.limit,
      [...p.variation.results.map(t=>'- [`'+t.name.slice(8)+'`]('+t.url+')'),
        ...p.variation.tests.map(t=>'- ['+t.description+']('+t.url+')')].join('\n'),
      '[Explore](Matrix.html#'+p.id+') · [Test source]('+p.url+') · '+
        p.related.map(n=>'['+n.slice(8)+'](Graph.html#'+n+')').join(' · '));
  }
  return out.join('\n\n')+'\n';
}
