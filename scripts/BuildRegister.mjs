// All navigation uses checked group IDs. A shared tag is never an entailment.
import {panelLinks} from './Matrix.mjs';
import {studyLinks} from './CaseStudies.mjs';
import {groupReviewLink} from './GroupReview.mjs';
import {boundaryLink} from './SemanticAudit.mjs';
import {originLink} from './Origins.mjs';
const sorted = xs => [...new Set(xs)].sort();
const source = id => '['+id+'](Bibliography.md#'+id+')';
const topic = (id,t) => '['+t.title+'](Theories.md#topic-'+id+')';
const numbers = (all,p) => all.filter(p).length;

export function renderRegister(db,anchor) {
  const {theories,disciplines,subjects,readings,evidence,people,cases,concepts}=db.register;
  const items=Object.entries(theories), active=items.filter(([,t])=>t.groups.length);
  const actual = k => readings.get(k);
  const groupLink = k => '['+actual(k).label+'](Audit.md#'+anchor(k)+')';
  const groupLinks = ids => ids.map(groupLink).join(' · ');
  const topicLinks = ids => ids.map(id=>topic(id,theories[id])).join(' · ');
  const readMore='[Home](../README.md) · [Concepts and arguments](Concepts.md) · [Scope checks](Audit.md) · [Sources by author](Bibliography.md#author-index) · [Comparisons](Comparisons.md)';
  let pages='# Theory register\n\n'+readMore+'\n\n';
  pages+='This working inventory has '+items.length+' entries. **Scoped** means at least one specific reading has a checked statement. **Planned** means there is only a question for future work. The inventory includes tools, arguments and variants as well as positions. Its size is a planning measure. It cannot measure completeness of analytic philosophy.\n\n';
  pages+='Each evidence link opens the exact claims, their limits and the basis for the interpretation. Several entries may refer to the same proof. For example, two rival rules can occur in one comparison. Their shared link implies no endorsement of either rule.\n\n';
  pages+='| Discipline | Scoped | Planned | Evidence groups |\n| --- | ---: | ---: | ---: |\n';
  const counts = id => {
    const entries=items.filter(([,t])=>t.discipline===id);
    const scoped=entries.filter(([,t])=>t.groups.length);
    const planned=entries.filter(([,t])=>!t.groups.length);
    const keys=sorted(scoped.flatMap(([,t])=>t.groups));
    return {scoped,planned,keys};
  };
  for(const [id,title] of Object.entries(disciplines)){
    const {scoped,planned,keys}=counts(id);
    pages+='| ['+title+'](#area-'+id.toLowerCase()+') | '+scoped.length+' | '+planned.length+' | '+keys.length+' |\n';
  }
  pages+='| All, deduplicated | '+active.length+' | '+(items.length-active.length)+' | '+readings.size+' |\n';
  for(const [id,title] of Object.entries(disciplines)){
    const {scoped,planned}=counts(id);
    pages+='\n<a id="area-'+id.toLowerCase()+'"></a>\n\n## '+title+'\n';
    for(const [tag,t] of scoped){
      const keys=t.groups;
      const support=sorted(keys.map(k=>evidence.get(k).source).filter(Boolean));
      const relations=db.comparisons.filter(r=>keys.includes(db.linked.get(r.name).theorems[0]));
      pages+='\n<a id="topic-'+tag+'"></a>\n\n### '+t.title+'\n\n';
      pages+='[Source and competing reading](SourceReview.md#review-'+tag+') · ';
      const n=keys.flatMap(k=>actual(k).theorems).length;
      pages+='**Scoped**'+(t.aliases?' · '+t.aliases.join(', '):'')+' · '+n+' linked theorem'+(n===1?'':'s')+
        ' · '+relations.length+' comparison'+(relations.length===1?'':'s')+'\n\n';
      pages+=groupLinks(keys)+'\n\n';
      if(support.length) pages+='**Passage references**  '+support.map(source).join(' · ')+'\n\n';
      const diagram=r=>'['+r.kind+' / '+r.name.split('.').slice(-2).join('.')+'](Graph.html#'+r.name+')';
      if(relations.length) pages+='**Diagrams**  '+relations.slice(0,3).map(diagram).join(' · ')+'\n\n';
      if(relations.length>3){
        pages+='<details>\n<summary>Show the other '+(relations.length-3)+' comparison'+
          (relations.length===4?'':'s')+'</summary>\n\n';
        for(const r of relations.slice(3)) pages+='- '+diagram(r)+' · '+groupLink(db.linked.get(r.name).theorems[0])+'\n';
        pages+='\n</details>\n\n';
      }
      pages+='**Open work**  '+t.next+'\n';
    }
    if(planned.length){
      pages+='\n| Planned | First target |\n| --- | --- |\n';
      for(const [tag,t] of planned) pages+='| <a id="topic-'+tag+'"></a>'+t.title+' | '+t.next+' |\n';
    }
  }

  const byName=new Map(db.rows.map(r=>[r.name,r]));
  let glossary='# Shared concepts and arguments\n\n'+readMore+' · [Theory register](Theories.md)\n\n';
  glossary+='Start with the type of the objects being compared. The declarations below link to the actual definitions. A domain type for agents, stages or facts may vary across models. Reusing the same English word does not justify identifying two types. See [the semantic interfaces](Semantics.md) for a worked example of a translation.\n\n';
  glossary+='| Concept | Lean declarations | Modeling boundary |\n| --- | --- | --- |\n';
  for(const c of concepts) glossary+='| '+c.title+' | '+c.terms.map(n=>'[`'+n.slice(8)+'`]('+byName.get(n).url+')').join(' · ')+' | '+c.scope+' |\n';
  glossary+='\n## Arguments and examples\n\nFollow a result for its proof and scope. A case may combine an original argument with later responses or a new countermodel.\n\n';
  for(const [id,c] of Object.entries(cases)){
    glossary+='<a id="case-'+id+'"></a>\n\n### '+c.title+'\n\n'+groupLinks(c.groups)+'\n\n';
    const study=db.studies.find(c=>c.id===id);
    const counter=db.counters.find(c=>c.id===id);
    if(counter)glossary+='[Countermodel, transfer and limits]('+counter.note+')\n\n';
    if(study)glossary+='[Primary passages, assumptions and tests]('+study.note+')\n\n';
    glossary+='Related entries · '+topicLinks(sorted(c.groups.flatMap(k=>subjects.get(k))))+'\n\n';
  }
  let authors='\n## Author index\n\nThis index lists contributors to named works, including logicians and other researchers. It makes no attribution of a Lean theorem to an author. Use the passage notes to determine the nature of each link.\n\n';
  for(const [person,works] of Object.entries(people)) authors+='- '+person+' · '+works.map(source).join(' · ')+'\n';
  const records=db.comparisons.map(r=>{
    const k=db.linked.get(r.name).theorems[0];
    const assessments=subjects.get(k).flatMap(id=>{
      const {result,repair,basis,action}=db.fidelity.get(id);
      if(result!==r.name&&repair!==r.name) return [];
      return [{topic:id,role:result===r.name?'focal':'revision',basis,action,
        review:'SourceReview.md#review-'+id,result,repair}];
    });
    const review=db.reassessments.get(k);
    const groupReview=review?{note:groupReviewLink(k),originalSource:review.old.source,
      source:evidence.get(k).source,basis:evidence.get(k).basis,related:review.repair}:undefined;
    const cases=studyLinks(db.studies,r.name);
    const counters=studyLinks(db.counters,r.name);
    const panels=panelLinks(db.panels,r.name);
    return {matrices:panels.length?panels:undefined,caseStudies:cases.length?cases:undefined,countermodels:counters.length?counters:undefined,
      theorem:r.name,kind:r.kind,carrier:r.carrier,arguments:r.terms,signature:r.explicitSig,groupReview,
      origin:db.originByName.get(r.name),semanticReview:boundaryLink(r.module),
      premises:r.premises,subtypeCarrier:r.subtypeCarrier,assumptionReview:db.limits.get(r.name),
      implicitReview:db.implicit.get(r.name),
      topics:subjects.get(k),reading:k,proof:r.url.slice(3),diagram:'Graph.html#'+r.name,assessments};
  });
  const relations=JSON.stringify({version:db.version,toolchain:db.toolchain,
    scope:'Topics are search tags only. Arguments are ordered as in the Lean declaration after its carrier. Keep all hypotheses in the signature.',
    records},null,2);
  const actions={retain:'Retained',qualify:'Scope narrowed',correct:'Interpretation corrected'};
  const labels={primary:'Primary text',secondary:'Secondary discussion',internal:'Library derivation'};
  function note(key){
    const c=evidence.get(key);
    const where=c.source?source(c.source)+' · ':'';
    const related=subjects.get(key).filter(id=>{
      const r=db.fidelity.get(id);
      return c.members.includes(r.result)||c.members.includes(r.repair);
    });
    const focal=related.map(id=>'['+theories[id].title+'](SourceReview.md#review-'+id+')');
    const note=db.reassessments.get(key);
    const origin=db.origins.get(key);
    return '**Basis**  '+labels[c.basis]+' · '+where+c.locator+'\n\n**Scope check**  '+actions[c.action]+'. '+c.scope+
      (origin?'\n\n[Attribution by theorem]('+originLink(key)+')'+
        (origin.source&&!c.source?' · Background only · '+source(origin.source):''):'')+
      (note?'\n\n**Alternative**  '+note.rival+' [Review history]('+groupReviewLink(key)+')'+
        (note.repair?' · [Related proof](Graph.html#'+note.repair+')':''):'')+
      '\n\n**Register**  '+topicLinks(subjects.get(key))+'\n'+
      (focal.length?'\n**Competing readings**  '+focal.join(' · ')+'\n':'');
  }
  let score='The source label identifies the basis for the group interpretation. It does not credit every result to a source. An internal check inspects the definitions and proof without claiming textual support. The action records a change to the description during the AI-assisted pass.\n\n';
  score+='See [attribution by theorem](Derivations.md) for all groups. A primary passage can motivate a reading even if every inference in the group is local.\n\n';
  score+='| Evidence | Groups | Theorems in those groups |\n| --- | ---: | ---: |\n';
  for(const [k,label] of Object.entries(labels)){
    const subset=[...evidence.values()].filter(x=>x.basis===k);
    score+='| '+label+' | '+subset.length+' | '+subset.flatMap(c=>c.members).length+' |\n';
  }
  score+='\n'+Object.entries(actions).map(([k,v])=>v+' · '+numbers([...evidence.values()],c=>c.action===k)).join(' / ')+'\n\n';
  return {pages,glossary,authors,relations,note,score,groupLink};
}
