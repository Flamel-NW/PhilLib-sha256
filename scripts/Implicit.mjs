// Editorial diagnoses are tied to constants in the elaborated Lean declarations.
import assert from 'node:assert/strict';
import {readSuites,selected} from './Assumptions.mjs';

const suites={designation:'Designation',standards:'Standards',preferences:'Preferences',cases:'CaseAssumptions',frames:'HiddenFrames',knowledge:'HiddenKnowledge',meaning:'HiddenMeaning',practice:'HiddenPractice'};
export const readImplicit=(load,read)=>readSuites(load,read,'implicit',suites,true);
const labels={definition:'Definition',field:'Structure field',model:'Model choice'};
const anchor=name=>'implicit-'+name.toLowerCase().replaceAll('.','');
const url=r=>'../'+r.mod.replaceAll('.','/')+'.lean#L'+r.first;
const theoremRow=r=>['theorem','lemma'].includes(r.category);

// Shortest path via public declarations. Occurrence can come from a witness.
function trace(start,term,byName){
  const queue=[[start]],seen=new Set([start]);
  for(const path of queue){
    const row=byName.get(path.at(-1));
    for(const n of [...row.signatureUses,...row.uses]){
      if(n===term)return [...path,n];
      if(!seen.has(n)&&byName.has(n)){
        seen.add(n);
        queue.push([...path,n]);
      }
    }
  }
}

export function validateImplicit({entries,examples},rows){
  const byName=new Map(rows.map(r=>[r.name,r]));
  const expected=new Set(rows.filter(r=>r.comparison.kind&&!selected(r.comparison)).map(r=>r.name));
  const reviews=new Map(),notes=new Set(),used=new Set(),texts=new Set();
  for(const {suite,theorem,term,kind,analysis,probes,lemmas=[]} of entries){
    assert.ok(expected.delete(theorem),'Duplicate or unexpected implicit review '+theorem);
    assert.ok(Object.hasOwn(labels,kind),'Unknown focus for '+theorem);
    assert.ok(typeof analysis==='string'&&analysis.trim()&&!texts.has(analysis.trim()),'Missing or repeated analysis for '+theorem);
    texts.add(analysis.trim());
    const item=byName.get(term);
    assert.ok(item&&!theoremRow(item),'Expected a model or definition for '+theorem);
    const path=trace(theorem,term,byName);
    assert.ok(path,'Unconnected declaration '+term+' for '+theorem);
    const note='Implicit.md#'+anchor(theorem);
    assert.ok(!notes.has(note),'Duplicate implicit review anchor '+note);
    notes.add(note);
    assert.ok(Array.isArray(probes)&&probes.length&&new Set(probes).size===probes.length,'Invalid tests for '+theorem);
    assert.ok(Array.isArray(lemmas)&&new Set(lemmas).size===lemmas.length,'Invalid refinements for '+theorem);
    const refinements=lemmas.map(name=>{
      const r=byName.get(name);
      assert.ok(r&&theoremRow(r)&&name!==theorem,'Invalid refinement '+name);
      return {name,url:url(r)};
    });
    reviews.set(theorem,{note,kind,term,termUrl:url(item),path,analysis,refinements,probes:probes.map(id=>{
      const example=examples.get(id);
      assert.ok(example&&example.suite===suite&&example.description,'Invalid implicit probe '+id+' for '+theorem);
      used.add(id);
      return {id,url:example.url,description:example.description};
    })});
  }
  assert.equal(expected.size,0,'Missing implicit reviews '+[...expected].join(', '));
  for(const id of examples.keys())assert.ok(used.has(id),'Unlinked implicit probe '+id);
  return reviews;
}

export function renderImplicit({comparisons,implicit,originByName}){
  const results=comparisons.filter(r=>implicit.has(r.name));
  const tests=rows=>new Set(rows.flatMap(r=>implicit.get(r.name).probes.map(p=>p.id))).size;
  const code=s=>'\x60'+s.replace(/\s+/g,' ')+'\x60';
  const areas=Object.groupBy(results,r=>r.area);
  const refinements=new Map([...implicit.values()].flatMap(a=>a.refinements.map(p=>[p.name,p.url])));
  const out=[
    '# Assumptions inside definitions and models',
    '[Relation graph](Graph.html) · [Explicit restrictions](Assumptions.md) · [Module audit](SemanticAudit.md) · [Export](Relationships.json)',
    'This review covers '+results.length+' of '+comparisons.length+' comparisons. Their outer statements have neither a proof argument nor a direct subtype carrier. A named carrier may still hide a subtype. A structure may supply a witness, forbid a counterexample or require a law. A predicate may already include the disputed condition.',
    '## How to read an entry',
    'Each entry highlights one commitment. A definition can select a stronger reading. A field can enforce an axiom or allow independent variation. A model choice can fix the population, vocabulary or class of alternatives. More than one can matter in the same comparison.',
    'The dependency path follows constants in Lean types and proof bodies. For inline conditions, inspect the original statement at the first link. An occurrence can come from a witness or an auxiliary proof. It does not establish logical necessity.',
    'The '+tests(results)+' distinct Lean tests include weaker sufficient conditions, equivalences, boundary cases and countermodels. Several entries can share one test of a common condition. Read the test statement for its quantifiers and direction. A countermodel rules out the specified relaxation. Necessity requires a converse within the same class. When a model disappears, check whether a position has lost all individual witnesses.',
    'The analyses are AI-assisted interpretations pending independent review. Attribution links refer to the original comparisons. The tests and refinements are library deductions and make no historical priority claim.',
    '## Coverage',
    '| Area | Comparisons | Definitions | Fields | Model choices | Distinct tests |\n| --- | ---: | ---: | ---: | ---: | ---: |\n'+
      [...Object.keys(areas).sort(),'Total'].map(area=>{
        const rs=areas[area]??results;
        return '| '+(areas[area]?'['+area+'](#area-'+area.toLowerCase()+')':area)+' | '+rs.length+' | '+
          Object.keys(labels).map(k=>rs.filter(r=>implicit.get(r.name).kind===k).length).join(' | ')+' | '+tests(rs)+' |';
      }).join('\n'),
    '## Reusable results',
    [...refinements].sort(([x],[y])=>x<y?-1:1).map(([name,link])=>
      '- ['+code(name.slice(8))+']('+link+') · [Interpretation]('+originByName.get(name).note+')').join('\n')
  ];
  for(const area of Object.keys(areas).sort()){
    out.push('<a id="area-'+area.toLowerCase()+'"></a>','## '+area);
    for(const r of areas[area]){
      const a=implicit.get(r.name);
      out.push('<a id="'+anchor(r.name)+'"></a>','### '+r.kind+' · '+code(r.name.slice(8)),
        '[Original proof]('+r.url+') · [Diagram](Graph.html#'+r.name+') · [Attribution]('+originByName.get(r.name).note+')',
        '**'+labels[a.kind]+'**  ['+code(a.term.slice(8))+']('+a.termUrl+') · **Carrier**  '+code(r.carrier),
        a.analysis,
        a.probes.map(p=>'- [Lean test]('+p.url+') · '+p.description).join('\n'));
      if(a.refinements.length)out.push(a.refinements.map(p=>'[Library · '+code(p.name.slice(8))+']('+p.url+')').join(' · '));
      if(a.path.length>2)out.push('**Dependency path**  '+a.path.map(n=>code(n.slice(8))).join(' → '));
    }
  }
  return out.join('\n\n')+'\n';
}
