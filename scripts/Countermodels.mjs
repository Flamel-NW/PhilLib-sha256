// Source fidelity and transfer claims are editorial. Membership, locations and
// coverage are checked against the argument register and the extracted Lean API.
import assert from 'node:assert/strict';
import {readdirSync} from 'node:fs';
import {caseTests} from './CaseStudies.mjs';

const suites={
  logic:'CounterLogic',being:'CounterBeing',practice:'CounterPractice',inquiry:'CounterInquiry'
};
const areas={
  logic:'Logic and language',being:'Knowledge and metaphysics',
  practice:'Action, value and related debates',inquiry:'Inference, decision and mathematics'
};
const roles={published:'Published witness',reconstruction:'Reconstruction',local:'Library construction',boundary:'Scope check'};
const access={passage:'Passage',transcript:'Searchable transcript',indexed:'Indexed text',quotation:'Quotation in a later work',
  abstract:'Abstract only',record:'Catalog only'};
const unique=xs=>Array.isArray(xs)&&xs.length>0&&new Set(xs).size===xs.length;
const text=s=>typeof s==='string'&&s.trim().length>0;
const page=id=>'Countermodels.md#counter-'+id;

export function readCounters(load,read){
  const dir='catalog/countermodels/';
  assert.deepEqual(readdirSync(dir).filter(f=>f.endsWith('.json')).sort(),
    Object.keys(suites).map(k=>k+'.json').sort(),'Unexpected countermodel files');
  const entries=Object.keys(suites).flatMap(area=>load(dir+area+'.json').map(r=>({...r,area})));
  const tests=caseTests(read,Object.values(suites),'argument');
  return {entries,tests};
}

export function validateCounters({entries,tests},{studies,register,sources,modules,linked,rows}){
  const names=new Map(rows.map(r=>[r.name,r]));
  const notes=new Map(studies.map(c=>[c.id,c.note]));
  const expected=Object.keys(register.cases).filter(id=>!notes.has(id));
  assert.deepEqual(entries.map(c=>c.id).sort(),expected.sort(),'Incomplete or overlapping argument coverage');
  const assignments=new Map(entries.map(c=>[c.id,suites[c.area]]));
  assert.ok(unique(tests.map(t=>t.url)),'Duplicate countermodel test');
  for(const t of tests)assert.equal(assignments.get(t.id),t.suite,'Unlinked argument test '+t.url);
  const limits=new Set(),transfers=new Set();
  return entries.map(c=>{
    const {id,role,area,proofs,related,target,rival,transfer,limit}=c;
    const entry=register.cases[id],suite=suites[area];
    const prose=[target,rival,transfer,limit,c.reading];
    assert.ok(suite&&Object.hasOwn(roles,role)&&prose.every(text)&&unique(prose),'Incomplete argument '+id);
    assert.ok(!limits.has(limit)&&!transfers.has(transfer),'Repeated argument analysis '+id);
    limits.add(limit);
    transfers.add(transfer);
    assert.ok(unique(proofs),'Duplicate or empty argument proofs '+id);
    const evidence=proofs.map(name=>{
      const r=names.get(name),g=linked.get(name);
      assert.ok(g&&entry.groups.includes(g.theorems[0]),'Unrelated argument proof '+name+' in '+id);
      return {name,url:'../'+r.mod.replaceAll('.','/')+'.lean#L'+r.first,kind:r.comparison.kind||undefined};
    });
    const cited=new Set(entry.groups.flatMap(k=>modules[linked.get(k).module].sources));
    const refs=[c,...c.also??[]];
    assert.ok(unique(refs.map(r=>r.source)),'Repeated argument reference '+id);
    const passages=refs.map(({source,locator,reading,copy,access:mode})=>{
      const work=sources[source];
      assert.ok(work&&cited.has(source)&&text(locator)&&text(reading)&&
        Object.hasOwn(access,mode),'Invalid argument reference '+id);
      if(copy!==undefined)assert.ok(/^https:\/\/[^\s()]+$/.test(copy)&&new URL(copy).hostname,'Bad reading copy '+id);
      return {source,access:mode,locator,reading,title:work.title,authors:work.authors,year:work.year,
        url:copy??work.textUrl??work.url};
    });
    assert.ok(unique(related)&&related.every(k=>k!==id&&Object.hasOwn(register.cases,k)),'Invalid related argument '+id);
    const links=related.map(key=>({id:key,title:register.cases[key].title,note:notes.get(key)??page(key)}));
    const checks=tests.filter(t=>t.id===id).map(({url,description})=>({url,description}));
    assert.ok(checks.length,'Missing argument test '+id);
    return {id,title:entry.title,note:page(id),area,role,target,rival,transfer,limit,passages,
      proofs:evidence,related:links,suite,tests:checks};
  });
}

export function renderCounters(items){
  const proofs=new Map(items.flatMap(c=>c.proofs.map(p=>[p.name,p])));
  const tests=items.flatMap(c=>c.tests);
  const out=['# Countermodels and scope of arguments',
    '[Classic cases](CaseFidelity.md) · [Argument register](Concepts.md#arguments-and-examples) · [Transfer criteria](WitnessTransfer.md) · [Structured data](Countermodels.json)',
    'This companion reviews the other '+items.length+' records in the argument index. It links '+proofs.size+
    ' distinct results, including '+[...proofs.values()].filter(p=>p.kind).length+' indexed comparisons, and '+tests.length+' compiled examples. Each heading identifies a question about a particular formal reading.',
    'A published witness retains the example in the cited work, allowing renaming and explicit coding. A reconstruction changes the setting of a published argument. A library construction uses a new witness for the stated question. A scope check examines a theorem or its applicability. These labels do not assign priority. See [theorem attributions](Derivations.md) for the individual proofs.',
    'A passage may be in a translation, reprint or later formal treatment. A searchable transcript gives the surrounding argument through indexed text of the work. OCR can distort formulas, columns and pagination. Short excerpts alone count as indexed text. A quotation identifies indirect access. The access count below concerns the first reference in each record. Further sources are labeled separately.',
    'Transfer notes describe what to preserve and where an inference may fail. The related links are reading suggestions. Only the linked Lean statements and examples certify formal results. Necessity requires a converse or an appropriate counterexample.',
    '## Coverage',
    ['| Area | '+Object.values(roles).join(' | ')+' | Tests |','| --- | ---: | ---: | ---: | ---: | ---: |',
      ...Object.entries(areas).map(([area,label])=>{
        const cs=items.filter(c=>c.area===area);
        return '| ['+label+'](#area-'+area+') | '+Object.keys(roles).map(k=>cs.filter(c=>c.role===k).length).join(' | ')+
          ' | '+cs.flatMap(c=>c.tests).length+' |';
      })].join('\n'),
    Object.entries(access).map(([k,v])=>[v,items.filter(c=>c.passages[0].access===k).length])
      .filter(([,n])=>n).map(([v,n])=>v+' · '+n).join(' / ')];
  for(const [area,label] of Object.entries(areas)){
    const cs=items.filter(c=>c.area===area);
    out.push('<a id="area-'+area+'"></a>','## '+label,cs.map(c=>'- ['+c.title+'](#counter-'+c.id+')').join('\n'));
    for(const c of cs){
      out.push('<a id="counter-'+c.id+'"></a>','### '+c.title,
        '**'+roles[c.role]+'** · [Argument](Concepts.md#case-'+c.id+') · [Area](#area-'+area+')',
        '**Claim at issue**  '+c.target,
        ...c.passages.map(s=>'**'+access[s.access]+'**  '+(s.authors??'')+(s.year?' ('+s.year+')':'')+
          ', ['+s.title+']('+s.url+'), '+s.locator.replace(/\.$/,'')+'. '+s.reading+' [Record](Bibliography.md#'+s.source+')'),
        '**Competing reading**  '+c.rival,'**Transfer**  '+c.transfer,'**Assumptions and limits**  '+c.limit,
        c.proofs.map(p=>'- [`'+p.name.slice(8)+'`]('+p.url+')'+(p.kind?' · ['+p.kind+'](Graph.html#'+p.name+')':'')).join('\n'),
        c.tests.map(t=>'- [Test · '+t.description+']('+t.url+')').join('\n'),
        'Compare with '+c.related.map(x=>'['+x.title+']('+x.note+')').join(' · '));
    }
  }
  return out.join('\n\n')+'\n';
}
