// A passage can support a reading without giving any theorem in the group.
import {strict as assert} from 'node:assert';
import {readdirSync} from 'node:fs';

const text=x=>typeof x==='string'&&x.trim().length>0;
const roles=['attested','adapted','local','unresolved'];
const credited=t=>t.origin==='attested'||t.origin==='adapted';
export const originLink=key=>'Derivations.md#origin-'+key.toLowerCase().replaceAll('.','');

export function readOrigins(load){
  const notes=(dir,except)=>readdirSync(dir).filter(f=>f.endsWith('.json')&&f!==except).sort()
    .flatMap(f=>load(dir+'/'+f));
  return {original:load('catalog/internal-baseline.json'),notes:notes('catalog/origins','extensions.json'),
    primary:load('catalog/primary-baseline.json'),attributions:notes('catalog/attribution'),
    extensions:load('catalog/origins/extensions.json'),additions:load('catalog/checks/origins.json')};
}

export function validateOrigins(data,register,rows,modules,sources){
  const {readings,evidence,subjects}=register;
  const byName=new Map(rows.map(r=>[r.name,r]));
  const owner=new Map([...readings].flatMap(([key,g])=>g.theorems.map(n=>[n,key])));
  const origins=new Map(),originByName=new Map();
  function check(cohort,records,round){
    const expected=new Map(cohort.map(c=>[c.key,c]));
    assert.equal(expected.size,cohort.length,'Duplicate cohort key');
    for(const item of records){
      const {key,results,context,passage,related=[],supplement}=item;
      const c=evidence.get(key),old=expected.get(key);
      assert.ok(c&&old,'Unexpected origin key '+key);
      assert.ok(!origins.has(key),'Duplicate origin record '+key);
      assert.deepEqual(c.members,old.members,'Changed origin cohort '+key);
      assert.deepEqual(results.map(t=>t.name),c.members,'Wrong origin membership '+key);
      for(const t of results)assert.ok(roles.includes(t.origin),'Unknown result origin '+t.name);
      const cited=results.some(credited);
      const source=c.source??context?.source??null;
      const mod=modules[readings.get(key).module];
      const valid=id=>Object.hasOwn(sources,id)&&mod.sources.includes(id);
      const primary=round==='primary';
      if(primary){
        assert.ok(old.basis==='primary'&&c.basis==='primary'&&item.source===source&&
          context===undefined&&passage===undefined,'Changed primary reference '+key);
        assert.ok(text(item.locator)&&text(item.assessment)&&item.assessment!==c.scope,
          'Missing theorem assessment '+key);
      }else{
        if(round==='internal')assert.ok(old.basis==='internal'&&old.source===null,'Wrong historical basis '+key);
        assert.equal(c.basis,cited?'primary':'internal','Origin attribution mismatch '+key);
        assert.equal(item.source,cited?c.source:undefined,'Changed origin source '+key);
        if(context!==undefined)assert.ok(!cited&&text(context?.source)&&text(context.locator),
          'Invalid context for '+key);
        if(source)assert.ok(text(passage)&&passage!==c.scope,'Missing passage for '+key);
        else assert.ok(!cited&&passage===undefined,'Unsupported attribution '+key);
      }
      if(source)assert.ok(valid(source),'Unknown origin source '+key);
      if(supplement!==undefined)assert.ok(valid(supplement)&&supplement!==source,'Invalid supplement '+key);
      assert.ok(Array.isArray(related)&&new Set(related).size===related.length,'Duplicate comparison '+key);
      for(const n of related){
        assert.ok(byName.get(n)?.comparison.kind&&owner.get(n)!==key,'Missing comparison for '+key);
        assert.ok(subjects.get(owner.get(n)).some(id=>subjects.get(key).includes(id)),
          'Unrelated comparison for '+key);
      }
      const record={key,round,old:round==='extensions'?undefined:old,results,source,passage,related,supplement,
        locator:primary?item.locator:context?.locator??c.locator,analysis:primary?item.assessment:c.scope};
      origins.set(key,record);
      for(const t of results){
        assert.ok(!originByName.has(t.name),'Duplicate result origin '+t.name);
        originByName.set(t.name,{role:t.origin,note:originLink(key),related,
          source:credited(t)?source:null,context:credited(t)?null:source});
      }
    }
    for(const key of expected.keys())assert.equal(origins.get(key)?.round,round,'Missing origin record '+key);
  }
  check(data.original,data.notes,'internal');
  check(data.primary,data.attributions,'primary');
  check(data.additions,data.extensions,'extensions');
  for(const key of readings.keys())assert.ok(origins.has(key),'Unclassified reading '+key);
  assert.equal(originByName.size,owner.size,'Incomplete attribution coverage');
  return {origins,originByName};
}

export function attributionData(db){
  const groups=[...db.origins.values()].map(({key,round,results,source,locator,analysis,passage,supplement})=>({
    key,round,note:originLink(key),reference:source,locator,passage,assessment:analysis,supplement,
    results:results.map(({name})=>{
      const {role,source,context}=db.originByName.get(name);
      return {name,role,source,context};
    })
  }));
  return JSON.stringify({version:db.version,groups},null,2);
}

export function renderOrigins(db){
  const {origins,register:{readings,evidence},sources,rows}=db;
  const byName=new Map(rows.map(r=>[r.name,r]));
  const area=r=>readings.get(r.key).module.split('.')[1];
  const groups=[...origins.values()];
  const byArea=Object.groupBy(groups,area);
  const areas=Object.keys(byArea).sort();
  const link=r=>'['+readings.get(r.key).label+']('+originLink(r.key)+')';
  const proof=name=>{
    const r=byName.get(name);
    return '[\x60'+name.slice(8)+'\x60]('+r.url+')'+
      (r.comparison.kind?' · ['+r.comparison.kind+'](Graph.html#'+name+')':'');
  };
  const counts=results=>[results.length,...roles.map(x=>results.filter(t=>t.origin===x).length)];
  const table=(...values)=>'| '+values.join(' | ')+' |\n';
  const tally=(label,items)=>table(label,items.length,...counts(items.flatMap(r=>r.results)),
    items.filter(r=>r.results.some(credited)&&r.results.some(t=>t.origin==='local')).length);
  let out='# Where the results come from\n\n';
  out+='[Source data](Attributions.json) · [Five worked cases](DerivationCases.md) · [Method](Fidelity.md) · [Scope checks](Audit.md) · [Bibliography](Bibliography.md)\n\n';
  out+='Every theorem has a classification. A reference may motivate the vocabulary without supplying the comparison. Read each theorem on its own line. Statements depend on the hypotheses in the linked Lean source. This AI-assisted review awaits independent assessment.\n\n';
  out+='- **Attested** means the work gives the result or the specific witness used here, allowing changes of notation. It need not be the first source or use the Lean proof.\n';
  out+='- **Adapted** means a published result or argument has been reconstructed with a change of language, assumptions or scope.\n';
  out+='- **Local** assigns responsibility for the inference to PhilLib. This includes auxiliary steps, comparisons and witnesses for which the reference supplies at most context. There is no claim of novelty or priority.\n';
  out+='- **Unresolved** flags a specific historical attribution for further investigation. The cited work is background pending confirmation. The proof remains checkable.\n\n';
  out+='The two baselines preserve the checks before each review. Additions are tracked separately. Mixed counts groups with at least one attested or adapted result and at least one local inference. Each area below includes all rounds.\n\n';
  const header='| Groups by round or area | Groups | Results | Attested | Adapted | Local | Unresolved | Mixed |\n| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |\n';
  out+=header;
  out+=tally('[Previously internal](../catalog/internal-baseline.json)',groups.filter(r=>r.round==='internal'));
  out+=tally('[Previously primary](../catalog/primary-baseline.json)',groups.filter(r=>r.round==='primary'));
  out+=tally('[Follow-up](#origins-follow-up)',groups.filter(r=>r.round==='extensions'));
  out+=tally('Total',groups)+'\n'+header;
  for(const a of areas)out+=tally('['+a+'](#origins-'+a.toLowerCase()+')',byArea[a]);
  const kind=t=>byName.get(t.name).comparison.kind;
  const comparisons=groups.flatMap(r=>r.results).filter(kind);
  out+='\n## Attribution of comparisons\n\n';
  out+='Only declarations with an indexed comparison as their conclusion enter this table. Combine the relation and attribution filters in the [graph](Graph.html). A follow-up link indicates a shared question and carries no entailment.\n\n';
  out+='| Relation | Results | Attested | Adapted | Local | Unresolved |\n| --- | ---: | ---: | ---: | ---: | ---: |\n';
  for(const [label,ts] of Object.entries(Object.groupBy(comparisons,kind)).sort(([a],[b])=>a<b?-1:1))
    out+=table(label,...counts(ts));
  out+=table('Total',...counts(comparisons));
  out+='\n## Open attribution questions\n\n';
  if(!groups.some(r=>r.results.some(t=>t.origin==='unresolved')))
    out+='No result currently carries this flag. Priority and the provenance of local proofs remain open.\n';
  for(const r of groups)for(const t of r.results)if(t.origin==='unresolved')
    out+='- [\x60'+t.name.slice(8)+'\x60]('+originLink(r.key)+') · '+readings.get(r.key).label+'\n';
  out+='\n<a id="origins-follow-up"></a>\n\n## Follow-up groups\n\n'+groups.filter(r=>r.round==='extensions').map(link).join(' · ')+'\n';
  for(const a of areas){
    const items=byArea[a].sort((x,y)=>x.key<y.key?-1:x.key>y.key?1:0);
    out+='\n<a id="origins-'+a.toLowerCase()+'"></a>\n\n## '+a+'\n\n'+items.map(link).join(' · ')+'\n';
    for(const r of items){
      const {key,old,results,source,locator,analysis,passage,related,supplement}=r;
      const c=evidence.get(key);
      out+='\n<a id="'+originLink(key).split('#')[1]+'"></a>\n\n### '+readings.get(key).label+'\n\n';
      out+='[Scope and interpretation](Audit.md#'+key.toLowerCase().replaceAll('.','')+')\n\n';
      if(old&&old.locator!==locator)out+='**Earlier basis**  '+old.locator+'\n\n';
      if(source){
        const s=sources[source];
        out+='**'+(results.some(credited)?'Passage':'Context only')+'**  ['+source+'](Bibliography.md#'+source+') · [Work]('+s.url+')'+
          (s.textUrl?' · [Reading copy]('+s.textUrl+')':'')+' · '+locator+'\n\n';
        if(supplement)out+='[Further context · '+supplement+'](Bibliography.md#'+supplement+')\n\n';
        if(passage)out+=passage+'\n\n';
      }else out+='**Local basis**  '+locator+'\n\n';
      if(source&&!c.source&&c.locator!==old?.locator)out+='**Local basis**  '+c.locator+'\n\n';
      out+='**Assessment**  '+analysis+'\n\n';
      for(const t of results)out+='- **'+t.origin+'** · '+proof(t.name)+'\n';
      if(related.length)out+='\n**Follow-up**  '+related.map(proof).join(' · ')+'\n';
    }
  }
  return out;
}
