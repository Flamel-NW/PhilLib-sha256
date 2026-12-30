// Validate references and topic assignments. These checks cannot certify interpretation.
import {strict as assert} from 'node:assert';
import {readdirSync} from 'node:fs';

export function readFidelity(load) {
  return readdirSync('catalog/fidelity').filter(f=>f.endsWith('.json')).sort()
    .flatMap(f=>Object.entries(load('catalog/fidelity/'+f)));
}

export function validateFidelity(entries,register,linked,rows) {
  const {theories,subjects}=register;
  const index=new Set(rows.filter(r=>r.comparison.kind).map(r=>r.name));
  const byTopic=new Map();
  for(const [id,r] of entries) {
    assert.ok(!byTopic.has(id),'Duplicate review for '+id);
    assert.ok(theories[id]?.groups.length,'Unknown or planned topic '+id);
    const check=name=>{
      assert.ok(index.has(name),'Missing comparison for '+id+' / '+name);
      const key=linked.get(name).theorems[0];
      assert.ok(subjects.get(key).includes(id),'Wrong review topic for '+name+' / '+id);
    };
    check(r.result);
    for(const field of ['work','locator','finding','rival']) {
      assert.ok(typeof r[field]==='string'&&r[field].trim(),'Missing '+field+' for '+id);
    }
    assert.notEqual(r.rival.trim(),r.finding.trim(),'Repeated reading for '+id);
    assert.ok(['primary','secondary','internal'].includes(r.basis),'Unknown review basis for '+id);
    if(r.basis==='internal') assert.equal(r.url,null,'Unexpected external source for '+id);
    else assert.ok(typeof r.url==='string'&&/^https:\/\/\S+$/.test(r.url)&&
      new URL(r.url).hostname,'Missing text link for '+id);
    assert.ok(['retain','qualify','revise'].includes(r.action),'Unknown decision for '+id);
    if(r.action==='revise') {
      assert.ok(r.repair&&r.repair!==r.result,'Missing distinct revision for '+id);
      check(r.repair);
    } else assert.ok(!Object.hasOwn(r,'repair'),'Unexpected revision for '+id);
    byTopic.set(id,r);
  }
  for(const [id,t] of Object.entries(theories)) {
    if(t.groups.length) assert.ok(byTopic.has(id),'Missing source review for '+id);
  }
  return byTopic;
}

const link=url=>url.replaceAll('(','%28').replaceAll(')','%29');
export function renderFidelity(db) {
  const {fidelity,register:{theories,disciplines}}=db;
  const byName=new Map(db.comparisons.map(r=>[r.name,r]));
  const proof=name=>{
    const r=byName.get(name);
    return '[`'+name+'`]('+r.url+') · ['+r.kind+'](Graph.html#'+name+') · [Guide]('+r.guide+')';
  };
  const counts=(rows,field,values)=>values.map(v=>rows.filter(r=>r[field]===v).length);
  const table=(name,entries)=>{
    const rows=entries.map(([,r])=>r);
    return '| '+[name,rows.length,...counts(rows,'basis',['primary','secondary','internal']),
      ...counts(rows,'action',['retain','qualify','revise'])].join(' | ')+' |\n';
  };
  const all=[...fidelity];
  const areas=Object.entries(disciplines).map(([k,title])=>
    [k,title,all.filter(([id])=>theories[id].discipline===k)]);
  let out='# Sources and competing readings\n\n';
  out+='[Theory register](Theories.md) · [Group audit](Audit.md) · [Method](Fidelity.md) · [Records](../catalog/fidelity)\n\n';
  out+='Each scoped entry has one focal comparison. Follow the name for the proof and the relation for its assumptions and diagram. These AI-assisted notes concern the indicated passages and selected reconstructions. Other proofs in the same entry still need separate source assessment.\n\n';
  out+='Primary identifies a text by the author of the formulation under discussion. It may be a translation, reprint, excerpt, abstract or a later formalization. Secondary identifies an exposition. Internal concerns library machinery. A locator describes the relevant passage and the link may lead to the edition record. Counts refer to entries and can reuse a source or proof.\n\n';
  out+='Retain keeps the reading within its stated scope. Qualify records a restriction on the inference. Revise links a further checked comparison that changes or separates readings. The alternatives are interpretive proposals unless explicitly attributed. No label confers independent approval.\n\n';
  out+='| Discipline | Entries | Primary | Secondary | Internal | Retain | Qualify | Revise |\n| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |\n';
  for(const [k,title,list] of areas) out+=table('['+title+'](#source-'+k.toLowerCase()+')',list);
  out+=table('All',all);
  const pending=all.filter(([,r])=>r.basis==='secondary');
  if(pending.length) {
    out+='\n## Primary text still needed for the focal comparison\n\n';
    for(const [id,r] of pending) out+='- ['+theories[id].title+'](#review-'+id+') — '+r.work+'\n';
  }
  for(const [k,title,list] of areas) {
    out+='\n<a id="source-'+k.toLowerCase()+'"></a>\n\n## '+title+'\n';
    for(const [id,r] of list) {
      out+='\n<a id="review-'+id+'"></a>\n\n### ['+theories[id].title+'](Theories.md#topic-'+id+')\n\n';
      const work=r.url?'['+r.work+']('+link(r.url)+')':r.work;
      out+='**'+r.basis+'** · '+work+' · '+r.locator+'\n\n';
      out+='**'+r.action+'** · '+proof(r.result)+'\n\n'+r.finding+'\n\n';
      out+='**Competing reading**  '+r.rival+'\n';
      if(r.repair) out+='\n**Revised comparison**  '+proof(r.repair)+'\n';
    }
  }
  return out;
}
