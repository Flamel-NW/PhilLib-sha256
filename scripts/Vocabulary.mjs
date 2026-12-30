// An inventory of overloaded names alongside curated cross-module concepts.
// A shared spelling supplies search candidates only.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {read,load,sourcePath} from './Catalog.mjs';
import {reviewedClients} from './ClientChecks.mjs';

const policies={
  exact:'The stated data or verdict coincide under the indicated reading.',
  conditional:'The specified bridge or background is required for this comparison.',
  forward:'A map transports a specified result in one direction.',
  lossy:'A projection discards a distinction that can matter in the source.',
  distinct:'The uses have separate roles. No default identification is proposed.',
  mixed:'Several roles occur together. A bridge for one pair need not extend to the group.'
};

// A changed body can invalidate an interpretation even with an unchanged signature.
export function vocabularyFingerprint(rows,readSource=read){
  return createHash('sha256').update(JSON.stringify(rows.map(r=>[
    r.name,r.mod,r.explicitSig,r.doc,readSource(sourcePath(r.mod)).split('\n').slice(r.first-1,r.last)
  ]))).digest('hex');
}

export function assessGroup(name,rows,note){
  assert.ok(note?.name===name&&Object.hasOwn(policies,note.policy),'Missing or invalid policy for '+name);
  assert.deepEqual(note.terms,rows.map(r=>r.name),'Vocabulary membership changed for '+name);
  assert.ok(note.tests.length||note.policy==='distinct','Missing conversion test for '+name);
  const actual=vocabularyFingerprint(rows);
  assert.equal(note.fingerprint,actual,'Recheck vocabulary group '+name+' against '+actual);
  return note;
}

const code=s=>'`'+s.replaceAll('`',"'").replace(/\s+/g,' ').trim()+'`';
export function vocabularyData(db){
  const defs=db.rows.filter(r=>!['theorem','lemma'].includes(r.category));
  const byName=new Map(defs.map(r=>[r.name,r]));
  const crosses=names=>new Set(names.map(name=>byName.get(name).mod)).size>1;
  const families=db.register.concepts.filter(c=>crosses(c.terms));
  const groups=Object.entries(Object.groupBy(defs,r=>r.name.split('.').at(-1)))
    .filter(([,rs])=>crosses(rs.map(r=>r.name))).sort(([a],[b])=>a<b?-1:1);
  const notes=reviewedClients(read,load,{directory:'vocabulary',prefix:'Names',tag:'vocabulary',
    key:'name',fields:['policy','distinction','condition','fingerprint']});
  assert.equal(notes.size,groups.length,'Vocabulary grouping has changed');
  const signatures=new Map();
  for(const r of db.theorems){
    for(const n of r.signatureUses){
      if(!byName.has(n))continue;
      if(!signatures.has(n))signatures.set(n,[]);
      signatures.get(n).push(r.name);
    }
  }
  const names=new Set([...families.flatMap(c=>c.terms),...groups.flatMap(([,rs])=>rs.map(r=>r.name))]);
  return {version:db.version,toolchain:db.toolchain,scanned:defs.length,families,
    policies,overlaps:groups.map(([name,rs])=>assessGroup(name,rs,notes.get(name))),
    declarations:defs.filter(r=>names.has(r.name)).map(r=>({
      name:r.name,module:r.mod,kind:r.category,doc:r.doc,signature:r.explicitSig,url:r.url,
      signatures:signatures.get(r.name)??[]
    }))};
}

export function renderVocabulary({scanned,families,overlaps,declarations}){
  const entries=new Map(declarations.map(r=>[r.name,r]));
  const short=name=>name.slice(8);
  const link=n=>'['+code(short(n))+']('+entries.get(n).url+')';
  const details=n=>{
    const d=entries.get(n);
    return '- '+link(n)+' · '+d.doc.replace(/\s+/g,' ').replaceAll('[','&#91;').replaceAll(']','&#93;');
  };
  return ['# Vocabulary across modules',
    '[Alignment guide](Alignment.md) · [Theory matrices](Matrix.md) · [All concepts](Concepts.md) · [Signatures and uses](Vocabulary.json)',
    'Two lists serve different purposes. The first follows curated concepts across modules, even when the names differ. The second scans '+scanned+' public non-theorem declarations and finds '+overlaps.length+' short names shared across modules by '+overlaps.flatMap(g=>g.terms).length+' declarations. A matching name supplies no translation. The structured data list direct occurrences in public theorem types. Definitions may introduce further dependencies.',
    '## How to use the readings',
    'Each entry names a distinction and a condition for comparison. These are editorial assessments. '+overlaps.flatMap(g=>g.tests).length+' Lean checks cover '+overlaps.filter(g=>g.tests.length).length+' groups. Each checks the linked statement only. All mixed groups include at least one checked example. A separate role without a proposed bridge makes no impossibility claim. These readings have no independent review status. Fingerprints track the listed declarations and their local bodies. Imported assumptions require separate review.',
    Object.entries(policies).map(([k,s])=>'- **'+k+'** ('+overlaps.filter(g=>g.policy===k).length+')  '+s).join('\n'),
    '## Start with a distinction',
    '- [Rate](#name-Rate) admits a lossless numerical conversion. Keeping the denominator distinguishes samples of different sizes. [Conversion checks](../PhilLibTest/Vocabulary.lean)\n'+
    '- [Believes](#name-Believes) admits a projection with an explicit expressibility condition. [Belief reports](../PhilLib/Language/BeliefContent.lean)\n'+
    '- [Consequence](#name-Consequence) can share satisfaction by keeping the valuation policy in the carrier. [Positive support](../PhilLib/Logic/SupportSemantics.lean)\n'+
    '- [Prior](#name-Prior), [Strict](#name-Strict) and [Rigid](#name-Rigid) illustrate different senses. A temporal priority relation has no implicit conversion to probability mass.',
    '## Curated concepts with multiple modules',
    ...families.map(c=>'**'+c.title+'**  '+c.scope+'\n\n'+c.terms.map(link).join(' · ')),
    '## Repeated names',
    overlaps.map(g=>'['+code(g.name)+'](#name-'+g.name+')').join(' · '),
    ...overlaps.map(g=>'<a id="name-'+g.name+'"></a>\n\n### '+code(g.name)+'\n\n'+g.terms.map(details).join('\n')+
      '\n\n**'+g.policy+'**  '+g.distinction+'\n\n'+g.condition+
      (g.tests.length?'\n\n'+g.tests.map(t=>'- ['+t.description+']('+t.url+')').join('\n'):''))
  ].join('\n\n')+'\n';
}
