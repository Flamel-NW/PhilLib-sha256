// The narrative is editorial. Names, comparison kinds and locations come from Lean.
import assert from 'node:assert/strict';
import {clientLines} from './ClientChecks.mjs';

const suites=['ClassicCases','DecisionCases','IdentityCases','RoomCases'];
const text=x=>typeof x==='string'&&x.trim().length>0;
const unique=xs=>xs.length>0&&new Set(xs).size===xs.length;

export function caseTests(read,files=suites,marker='case'){
  const tag=new RegExp('^-- '+marker+': ([a-z][a-z0-9-]*)$');
  const tests=[];
  for(const suite of files){
    const file='PhilLibTest/'+suite+'.lean';
    const lines=clientLines(read(file));
    for(const [i,line] of lines.entries()){
      if(/^example\b/.test(line))assert.match(lines[i-1],tag,'Missing '+marker+' in '+file);
      if(!line.includes('-- '+marker+':'))continue;
      const id=line.match(tag)?.[1];
      assert.ok(id&&/^example\b/.test(lines[i+1]),'Unattached '+marker+' marker in '+file);
      let start=i;
      while(start&&lines[start-1].startsWith('-- '))start--;
      const description=lines.slice(start,i).map(s=>s.slice(3).trim()).join(' ');
      assert.ok(description,'Missing '+marker+' test description in '+file+' at '+(i+1));
      tests.push({id,suite,description,url:'../'+file+'#L'+(i+2)});
    }
  }
  return tests;
}

export function validateStudies(notes,tests,{register,sources,modules,linked,rows}){
  const names=new Map(rows.map(r=>[r.name,r]));
  assert.ok(unique(notes.map(c=>c.id)),'Duplicate or empty case list');
  assert.ok(unique(tests.map(t=>t.url)),'Duplicate or empty case tests');
  for(const t of tests)assert.ok(notes.some(c=>c.id===t.id&&c.suite===t.suite),'Unlinked case test '+t.url);
  return notes.map(c=>{
    const {id,title,scenario,target,assumptions,rival,variation,limit,suite}=c;
    const entry=register.cases[id];
    assert.ok(entry&&[title,scenario,target,assumptions,rival,variation,limit].every(text)&&
      unique([scenario,target,assumptions,rival,variation,limit]),'Incomplete case '+id);
    assert.ok(unique(c.proofs),'Duplicate or empty proof list for '+id);
    const proofs=c.proofs.map(name=>{
      const g=linked.get(name),r=names.get(name);
      assert.ok(g&&entry.groups.includes(g.theorems[0]),'Unrelated case theorem '+name+' in '+id);
      return {name,url:'../'+r.mod.replaceAll('.','/')+'.lean#L'+r.first,kind:r.comparison.kind||undefined};
    });
    assert.ok(proofs.some(p=>p.kind),'No comparison for '+id);
    const cited=new Set(proofs.flatMap(p=>modules[linked.get(p.name).module].sources));
    assert.ok(unique(c.sources.map(s=>s.key)),'Duplicate or empty case citations for '+id);
    const passages=c.sources.map(({key,locator,reading})=>{
      const work=sources[key];
      assert.ok(work&&cited.has(key)&&text(locator)&&text(reading),'Unlinked case source '+key+' in '+id);
      return {key,title:work.title,authors:work.authors,year:work.year,url:work.textUrl??work.url,locator,reading};
    });
    const checks=tests.filter(t=>t.id===id).map(({description,url})=>({description,url}));
    assert.ok(checks.length,'No case tests for '+id);
    return {...c,note:'CaseFidelity.md#case-'+id,suite,sources:passages,proofs,tests:checks};
  });
}

export const studyLinks=(studies,name)=>studies.filter(c=>c.proofs.some(p=>p.name===name))
  .map(({title,note})=>({title,note}));

export function renderStudies(studies){
  const out=['# Classic thought experiments and countermodels',
    '[Argument index](Concepts.md) · [Theorem attributions](Derivations.md) · [Case data](CaseStudies.json) · [Further countermodels](Countermodels.md) · [How to read the diagrams](GraphGuide.md)',
    'The two Gettier arguments have separate records. Each entry distinguishes the original scenario, the proposition at issue, rival readings and changes made in the formal model. Source notes paraphrase the cited passages. Lean checks the consequences of the encoded premises. The fit between an encoding and its source remains open to independent review.',
    'A comparison link gives its carrier and restrictions. A test link opens a compiled client example. A witness can refute an implication in the indicated class of models without deciding which class best captures the philosophical question.',
    studies.map(c=>'- ['+c.title+'](#case-'+c.id+')').join('\n')];
  for(const c of studies){
    out.push('<a id="case-'+c.id+'"></a>','## '+c.title,c.scenario,
      '**Claim at issue**  '+c.target,'**Key assumptions**  '+c.assumptions,
      '**Competing reading**  '+c.rival,'**Changing the assumptions**  '+c.variation,
      '**Scope**  '+c.limit,'### Primary passages',
      c.sources.map(s=>'- '+s.authors+(s.year?' ('+s.year+')':'')+', ['+s.title+']('+s.url+'), '+
        s.locator.replace(/\.$/,'')+'. '+s.reading+' [Record](Bibliography.md#'+s.key+')').join('\n'),
      '### Checked results',
      '[Argument and interpretation groups](Concepts.md#case-'+c.id+')',
      c.proofs.map(p=>'- [`'+p.name.slice(8)+'`]('+p.url+')'+(p.kind?' · ['+p.kind+'](Graph.html#'+p.name+')':'')).join('\n'),
      '### Tests and variations',
      c.tests.map(t=>'- ['+t.description+']('+t.url+')').join('\n'));
  }
  return out.join('\n\n')+'\n';
}
