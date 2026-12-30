// The selection comes from Lean. The explanations and the mapping from tests
// to results are editorial. A well-formed link is not a minimality certificate.
import assert from 'node:assert/strict';
import {clientLines} from './ClientChecks.mjs';
import {readdirSync} from 'node:fs';

const suites={
  designation:'DesignationLimits',cases:'CaseLimits',epistemology:'EpistemicLimits', logic:'LogicLimits',
  metaphysics:'MetaphysicalLimits', practice:'PracticalLimits'
};
const anchor=name=>'limit-'+name.toLowerCase().replaceAll('.','');
export const selected=c=>c.subtypeCarrier||c.premises.length>0;

export const readAssumptions=(load,read)=>readSuites(load,read,'limits',suites);

export function readSuites(load,read,folder,suites,describe=false) {
  const entries=[],examples=new Map();
  const files=readdirSync('catalog/'+folder).filter(f=>f.endsWith('.json')).sort();
  assert.deepEqual(files,Object.keys(suites).map(k=>k+'.json').sort(),'Unexpected audit files');
  for(const [key,suite] of Object.entries(suites)){
    const path='PhilLibTest/'+suite+'.lean';
    const source=clientLines(read(path));
    for(const [i,line] of source.entries()){
      const m=line.match(/^-- probe: ([a-z][a-z0-9_]*)$/);
      if(m){
        assert.ok(!examples.has(m[1]),'Duplicate probe '+m[1]);
        assert.match(source[i+1],/^example\b/,'Unattached probe '+m[1]);
        const item={suite,url:'../'+path+'#L'+(i+2)};
        if(describe){
          let start=i;
          while(start>0&&source[start-1].startsWith('-- '))start--;
          item.description=source.slice(start,i).map(s=>s.slice(3).trim()).join(' ');
          assert.ok(item.description,'Missing test description for '+m[1]);
        }
        examples.set(m[1],item);
      }else if(/^example\b/.test(line)||line.includes('-- probe:')){
        assert.ok(/^example\b/.test(line)&&source[i-1]?.startsWith('-- probe: '),
          'Missing or malformed probe in '+path+' at '+(i+1));
      }
    }
    for(const row of load('catalog/'+folder+'/'+key+'.json'))entries.push({...row,suite});
  }
  return {entries,examples};
}

export function validateAssumptions({entries,examples},rows) {
  const byName=new Map(rows.map(r=>[r.name,r]));
  const expected=new Set(rows.filter(r=>r.comparison.kind&&selected(r.comparison)).map(r=>r.name));
  const used=new Set(),links=new Set(),reviews=new Map();
  for(const {theorem,suite,analysis,test,probes,lemmas=[]} of entries){
    assert.ok(expected.delete(theorem),'Duplicate or unexpected assumption record '+theorem);
    assert.ok([analysis,test].every(t=>typeof t==='string'&&t.trim())&&analysis!==test,
      'Incomplete assumption record '+theorem);
    assert.ok(Array.isArray(probes)&&probes.length&&new Set(probes).size===probes.length,
      'Missing or duplicate probes for '+theorem);
    const note='Assumptions.md#'+anchor(theorem);
    assert.ok(!links.has(note),'Duplicate assumption anchor '+note);
    links.add(note);
    assert.ok(Array.isArray(lemmas)&&new Set(lemmas).size===lemmas.length,'Invalid lemmas for '+theorem);
    const refinements=lemmas.map(name=>{
      const r=byName.get(name);
      assert.ok(r&&['lemma','theorem'].includes(r.category)&&name!==theorem,'Unknown refinement '+name);
      return {name,url:'../'+r.mod.replaceAll('.','/')+'.lean#L'+r.first};
    });
    reviews.set(theorem,{note,analysis,test,refinements,probes:probes.map(id=>{
      const item=examples.get(id);
      assert.ok(item&&item.suite===suite,'Unrecognized probe '+id+' for '+theorem);
      used.add(id);
      return {id,url:item.url};
    })});
  }
  assert.equal(expected.size,0,'Missing assumption records '+[...expected].join(', '));
  for(const id of examples.keys())assert.ok(used.has(id),'Unreferenced probe '+id);
  return reviews;
}

export function renderAssumptions(db) {
  const {comparisons,limits,originByName}=db;
  const results=comparisons.filter(selected);
  const kinds=Object.groupBy(results,c=>c.kind);
  const areas=Object.groupBy(results,c=>c.area);
  const examples=rows=>new Set(rows.flatMap(r=>limits.get(r.name).probes.map(p=>p.id))).size;
  const code=s=>'`'+s.replace(/\s+/g,' ')+'`';
  const out=[
    '# Which assumptions change the comparison?',
    '[Relation graph](Graph.html) · [Semantic boundaries](SemanticAudit.md) · [Source attributions](Derivations.md) · [Download records](Relationships.json)',
    'This review covers '+results.length+' of '+comparisons.length+' comparisons. Lean exposed a proof argument, a direct subtype carrier or both. The [complementary review](Implicit.md) examines assumptions in definitions, structure fields and model choices for the remaining comparisons. The numbers below count statements, not independent philosophical theses.',
    'Each entry links the public proof to one or more of '+examples(results)+' distinct Lean examples. A test may illuminate several comparisons. The new tests are local deductions. An attribution link concerns the original theorem. The connection to a philosophical reading awaits independent review.',
    '## Reading the tests',
    'Check the quantifiers before removing a premise. For an equivalence, test the two directions separately. For a conflict, keep both individual realizations and ask whether a joint realization becomes possible. Losing an individual witness also defeats conflict. For a strict implication, check the positive witness and the counterexample to the converse.',
    'A countermodel refutes the stated relaxation. A sufficient replacement need not be weakest. Only an explicit converse warrants necessity on the indicated class. A subtype can make an expression well-defined, so deleting it may first require a new interpretation.',
    '## Reusable results',
    'The library includes the following deductions as named theorems. Their original comparison statements remain available. For a [cross-module test](../PhilLibTest/Reach.lean), take a serial frame and an inhabited outer domain. Agreement of both Barcan schemata for all local domain assignments is equivalent to agreement of possibility with actuality on every stable proposition at every point. Each condition reduces to a directed return path for every edge. A dead end breaks the link.',
    [...new Map(results.flatMap(r=>limits.get(r.name).refinements.map(p=>[p.name,p]))).values()]
      .map(p=>'- ['+code(p.name)+']('+p.url+') · [Attribution]('+originByName.get(p.name).note+')').join('\n'),
    '## Coverage',
    '| Relation | Results | Proof arguments only | Subtype only | Both | Distinct tests |\n| --- | ---: | ---: | ---: | ---: | ---: |\n'+
    Object.entries(kinds).sort(([a],[b])=>a<b?-1:1).map(([kind,cs])=>{
      const both=cs.filter(c=>c.subtypeCarrier&&c.premises.length).length;
      return '| '+kind+' | '+cs.length+' | '+cs.filter(c=>!c.subtypeCarrier).length+
        ' | '+cs.filter(c=>!c.premises.length).length+' | '+both+' | '+examples(cs)+' |';
    }).join('\n'),
    '## By field',
    Object.keys(areas).sort().map(k=>'['+k+' ('+areas[k].length+')](#area-'+k.toLowerCase()+')').join(' · '),
    '## Conflicts',
    kinds.Conflict.map(r=>'['+code(r.name.slice(8))+'](#'+anchor(r.name)+')').join(' · '),
  ];
  for(const area of Object.keys(areas).sort()){
    out.push('<a id="area-'+area.toLowerCase()+'"></a>','## '+area);
    for(const r of areas[area]){
      const a=limits.get(r.name);
      out.push('<a id="'+anchor(r.name)+'"></a>','### '+r.kind+' · '+code(r.name.slice(8)),
        '[Original proof]('+r.url+') · [Diagram](Graph.html#'+r.name+') · [Attribution]('+originByName.get(r.name).note+')',
        '**Carrier**  '+code(r.carrier)+(r.subtypeCarrier?' (restricted)':''));
      if(r.premises.length)out.push(r.premises.map(p=>'- Binder '+p.position+' · '+code(p.proposition)).join('\n'));
      if(a.refinements.length)out.push(a.refinements.map(p=>'[Library · '+code(p.name.slice(8))+']('+p.url+')').join(' · '));
      out.push(a.analysis,a.test,a.probes.map(p=>'[Lean · '+p.id.replaceAll('_',' ')+']('+p.url+')').join(' · '));
    }
  }
  return out.join('\n\n')+'\n';
}
