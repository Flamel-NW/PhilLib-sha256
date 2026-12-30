// Scope annotations are editorial. Binder types and occurrences come from Lean.
import {strict as assert} from 'node:assert';
import {readdirSync} from 'node:fs';

const risks={
  definition:'Definition', strength:'Strength of assumptions', direction:'Direction of inference',
  levels:'Language and metalanguage', domain:'Model class', rival:'Competing reading'
};
export const boundaryLink=mod=>'SemanticAudit.md#scope-'+mod.toLowerCase().replaceAll('.','');

export function readBoundaries(load){
  return readdirSync('catalog/semantics').filter(f=>f.endsWith('.json')).sort()
    .flatMap(f=>load('catalog/semantics/'+f));
}

export function validateBoundaries(records,modules,rows){
  const index=new Map(),byName=new Map(rows.map(r=>[r.name,r]));
  for(const r of records){
    const {module:m,term,result,risk,assumption,probe}=r;
    assert.ok(Object.hasOwn(modules,m)&&!index.has(m),'Duplicate or unknown semantic review '+m);
    assert.ok(Object.hasOwn(risks,risk)&&[assumption,probe].every(t=>typeof t==='string'&&t.trim())&&
      assumption!==probe,'Incomplete semantic review '+m);
    const d=byName.get(term),p=byName.get(result);
    assert.ok(d&&!['theorem','lemma'].includes(d.category),'Unknown semantic term '+m);
    assert.ok(p?.mod===m&&['theorem','lemma'].includes(p.category),'Missing semantic result '+m);
    // A comparison-only module can use an imported definition in the statement.
    assert.ok(d.mod===m||p.explicitSig.includes(term),'Unrelated semantic definition '+m);
    index.set(m,r);
  }
  for(const m of Object.keys(modules))assert.ok(index.has(m),'Missing semantic review '+m);
  return index;
}

export function renderBoundaries(db){
  const {boundaries,names,rows,comparisons}=db;
  const byName=new Map(rows.map(r=>[r.name,r]));
  const areas=Object.groupBy(names,m=>m.split('.')[1]);
  const withPremise=comparisons.filter(r=>r.premises.length);
  const subtype=comparisons.filter(r=>r.subtypeCarrier);
  const premises=withPremise.flatMap(r=>r.premises);
  const proof=n=>'[\x60'+n.slice(8)+'\x60]('+byName.get(n).url+')';
  const topic=m=>'['+m.split('.').at(-1)+']('+boundaryLink(m)+')';
  let out='# Semantic boundaries and comparison hypotheses\n\n';
  out+='[Fidelity review](Fidelity.md) · [Attribution by theorem](Derivations.md) · [Explicit restrictions](Assumptions.md) · [Implicit assumptions](Implicit.md) · [Classic cases](CaseFidelity.md) · [Tests](../PhilLibTest/SemanticsAudit.lean) · [All comparison records](Relationships.json)\n\n';
  out+='Each of the '+names.length+' modules has one focused check linking a definition to a result. A probe asks how to test the boundary. Only linked Lean statements and compiled examples carry machine verification. These notes do not certify every possible reading or establish minimality of every hypothesis.\n\n';
  out+='## What the extractor checks\n\n';
  out+='Of '+comparisons.length+' indexed comparisons, '+withPremise.length+' bind at least one proof argument before the comparison. '+subtype.length+' use a subtype directly as the comparison carrier. These counts overlap. The [graph](Graph.html) shows the carrier and each proof argument. The position counts every outer binder, including implicit ones.\n\n';
  out+='The extractor finds '+premises.length+' proposition-valued premises. '+premises.filter(t=>!t.occurs).length+' have no occurrence after the proof is applied to its binders and reduced at the head. An occurrence can reflect a dependent type, an auxiliary lemma or a redundant proof step. Absence of a separate binder leaves assumptions in structures, subtypes, definitions and the choice of carrier. Inspect the full signature before changing a premise.\n\n';
  out+='## Removing assumptions in the knowability argument\n\n';
  out+='[Forward and reverse tests](../PhilLibTest/SemanticsAudit.lean#L13) separate two uses of the frame. Factivity and conjunction elimination suffice to get omniscience from unrestricted knowability. Reflexivity alone supplies the converse for any knowledge operator. Requiring the converse uniformly in that operator forces reflexivity by testing identity knowledge on a singleton proposition.\n\n';
  out+='With universal possibility on two worlds, [dropping factivity](../PhilLibTest/SemanticsAudit.lean#L43) allows one point to accept every proposition. [Dropping conjunction elimination](../PhilLibTest/SemanticsAudit.lean#L51) allows acceptance at just one preferred point of each nonempty truth set. Both models make every truth knowable while leaving some truths unknown. [Changing vocabulary or separating the relations](../PhilLibTest/SemanticsAudit.lean#L66) tests different steps.\n\n';
  out+='## Module checks\n\n';
  out+='| Area | Modules | Comparisons | With proof arguments | Direct subtype |\n| --- | ---: | ---: | ---: | ---: |\n';
  for(const [area,ms] of Object.entries(areas)){
    const cs=comparisons.filter(r=>r.area===area);
    out+='| ['+area+'](#field-'+area.toLowerCase()+') | '+ms.length+' | '+cs.length+' | '+
      cs.filter(c=>c.premises.length).length+' | '+cs.filter(c=>c.subtypeCarrier).length+' |\n';
  }
  for(const [area,ms] of Object.entries(areas)){
    out+='\n<a id="field-'+area.toLowerCase()+'"></a>\n\n## '+area+'\n\n'+ms.map(topic).join(' · ')+'\n';
    for(const m of ms){
      const {term,result,risk,assumption,probe}=boundaries.get(m);
      const r=byName.get(result);
      out+='\n<a id="'+boundaryLink(m).split('#')[1]+'"></a>\n\n### '+m+'\n\n';
      out+=proof(term)+' · '+proof(result)+' · [Attribution]('+db.originByName.get(result).note+')'+
        (r.comparison.kind?' · ['+r.comparison.kind+'](Graph.html#'+result+')':'')+'\n\n';
      out+='**'+risks[risk]+'**  '+assumption+'\n\n**Probe**  '+probe+'\n';
    }
  }
  return out;
}
