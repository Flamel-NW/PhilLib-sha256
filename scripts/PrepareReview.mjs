// Prepare unsigned private working materials. Nothing is sent or registered.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {mkdirSync,mkdtempSync,readFileSync,writeFileSync} from 'node:fs';
import {dirname,join,posix} from 'node:path';
import {reviewContext,sourceCitation} from './ReviewPacket.mjs';
import {manifest} from './Snapshot.mjs';

const usage = [
  'Usage from the project root',
  '  node scripts/PrepareReview.mjs [--check] [--claim FULL_NAME ...]',
  'Default selection: six claims. Repeat --claim to replace that selection.',
  'Creates a new .lake/review-* directory. --check renders in memory only.',
  'Requires a current local index. See docs/ReviewGuide.md.'
].join('\n');

// Keep these prompts in the second reading only. Neither task is a verdict.
const pilot = new Map([
  ['PhilLib.Epistemology.BeliefScope.definition_conflict',
    'Compare agreement on the designated atom in this frame with definition throughout a logic. Which bridge conditions and which failure of factivity are needed for each witness?'],
  ['PhilLib.Ravens.Scope.neutrality_minimal',
    'Compare exact neutrality with absence of positive support. Do the deletion witnesses still work under the alternative reading of a shoe observation?'],
  ['PhilLib.PersonalIdentity.FissionScope.Delayed.exact_strict',
    'Compare sufficiency of a continuity link with an exact criterion for identity. Track the dates and ask what changes when an intermediate link is missing.'],
  ['PhilLib.SocialChoice.Sen.RightsScope.safe_minimal',
    'Distinguish a separate ranking for each profile from one rule across profiles. Which requirement concerns agreement across profiles, and which requirement stays fixed during deletion?'],
  ['PhilLib.SuccessorTests.finite_equivalent',
    'Compare distinguishing every pair of points with recovering every row. Try a restricted selector class or infinitely many worlds. In which direction does the covering list enter?'],
  ['PhilLib.Agency.standby_trilemma',
    'Compare alternative final actions with different causal routes. Does an idle controller warrant two-way agreement in responsibility or only a one-way transfer?']
]);

const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const tick = name => '\x60'+name+'\x60';
const md = (...parts) => parts.join('\n\n')+'\n';
const table = fields => ['| Question | Response |','| --- | --- |',
  ...fields.map(field=>'| '+field+' | |')].join('\n');

function response(header) {
  return md('# Private working copy',header,
    'Copy this form outside the checkout. Leave identifying details out. Pause and notify the coordinator privately if independence is doubtful.',
    '## Before reading the project interpretation',
    table(['Date, role and exact scope examined',
      'Contribution history, independence, competing interests and any reason to recuse',
      'Materials inspected, edition, passage, access date and missing evidence',
      'Your reading of the claim, its primitives, domain and quantifier order',
      'Strongest competing reading and a case that distinguishes it',
      'What you expect after weakening one premise or reversing the inference']),
    '## After comparison and replay',
    table(['Proof or source checks performed, commands and results',
      'Where your initial reading differs and what changed your view',
      'Countermodel or disputed premise and consequences for the claim',
      'Remaining objections, proposed corrections and scope left unchecked',
      'Judgment on the stated scope, reasons and uncertainty',
      'Permission, if any, to retain or quote feedback and limits on its use']),
    'A blank field grants nothing. Arrange any attribution, publication or license for your comments separately.');
}

function bibliography(db,module,name,key) {
  const passages=[...db.studies,...db.counters].filter(c=>c.proofs.some(p=>p.name===name))
    .flatMap(c=>c.sources??c.passages);
  const sources=new Set([key,...db.modules[module].sources,...passages.map(p=>p.key??p.source)].filter(Boolean));
  return [...sources].flatMap(k=>{
    const copies=passages.filter(p=>(p.key??p.source)===k);
    return (copies.length?copies:[undefined]).map(p=>'- '+tick(k)+' · '+sourceCitation(db.sources[k],p));
  }).join('\n');
}

async function prepare(names,check) {
  assert.equal(new Set(names).size,names.length,'Duplicate claim');
  // Reuse the worksheet's freshness and fingerprint checks. Defer catalog
  // loading so --help and missing-index diagnostics work in a clean checkout.
  const {db,packet}=await reviewContext();
  const index=new Map(db.rows.map(r=>[r.name,r]));
  const tree=manifest(process.cwd());
  const source=hash(JSON.stringify(tree));
  const version=db.version+' · '+tick(db.toolchain);
  const files=new Map([['LICENSE',readFileSync('LICENSE')]]);
  const claims=[], rows=[];
  for(const [i,name] of names.entries()) {
    const worksheet=packet('--claim',name,{root:'../../../',notes:false});
    const row=index.get(name), module=row.mod, {fingerprint}=db.states.get(module);
    const id=String(i+1).padStart(2,'0');
    const header=md(version,'Claim '+tick(name),'Module '+tick(module),
      'Module fingerprint '+tick(fingerprint),'Source SHA-256 '+tick(source)).trimEnd();
    const result=db.originByName.get(name);
    const group=db.origins.get(db.linked.get(name).theorems[0]);
    const key=result.source || result.context;
    const refs=row.signatureUses.filter(n=>index.has(n));
    const client=['import '+module,'','#check @'+name,'#print axioms '+name,
      ...refs.map(n=>'#print '+n)].join('\n')+'\n';
    const first=md('# Independent reading '+id,header,
      '## Explicit Lean statement','\x60\x60\x60text\n'+row.explicitSig+'\n\x60\x60\x60',
      'Inspect the [client]('+id+'.lean) for the type, axioms and directly named definitions. Source location in the matching tree is '+tick(row.url.slice(3))+'.',
      '## Sources to consult',
      'These are leads for the module. Check the edition and determine independently what each work supports.',
      key ? 'Reading group pointer for '+tick(key)+' · '+group.locator : 'No individual publication is attached to this claim. Check its definitions and dependencies.',
      bibliography(db,module,name,key) || 'No module bibliography.',
      'Record your reading in a [separate copy of the form](../response/'+id+'.md) before opening the project notes.');
    const question=pilot.get(name) ??
      'Which rival interpretation most changes the claim? Compare its commitments with the supplied definitions and try a distinguishing case.';
    // ReviewPacket emits paths relative to the checkout. Keep its proof and
    // evidence together, with the independent response in a separate file.
    const context=md('# Second reading '+id,question,
      '[Return to the blank form](../response/'+id+'.md). Preserve your initial notes.',
      worksheet.trimEnd());
    assert.ok(context.includes(row.explicitSig) && context.includes(fingerprint),name);
    assert.ok(!first.includes('**Theorem attribution**') && !first.includes(question),name);
    files.set('first/'+id+'.md',first);
    files.set('first/'+id+'.lean',client);
    files.set('response/'+id+'.md',response(header));
    files.set('context/'+id+'.md',context);
    claims.push({id,name,module,fingerprint});
    rows.push('| '+tick(name)+' | [Statement](first/'+id+'.md) | [Blank copy](response/'+id+
      '.md) | [Later](context/'+id+'.md) |');
  }
  files.set('README.md',md('# Independent reading materials',version,'Source SHA-256 '+tick(source),
    'PhilLib was founded by [Xiuyuan Zheng](../../CREDITS.md), who developed and verified the first stage as a personal project with AI assistance.',
    'Private, unsigned worksheets for individual claims. No decision, attribution of reviewer identity or permission to circulate is recorded.',
    'Check independence and scope before proceeding. Read the statement and sources first. Save your own interpretation and objections in a private copy of the response. Then compare the project notes. Preserve dissent and specify any limits on reuse.',
    ['| Claim | First reading | Response | Project notes |','| --- | --- | --- |',...rows].join('\n'),
    'Keep this directory directly under '+tick('.lake')+' in the matching source tree for local links. See the [guide](../../docs/ReviewGuide.md) for replay and reporting. The export runs no Lean checks.',
    'The [Apache 2.0 license](LICENSE) covers project-owned code and explanations. External works are cited only. The use, attribution and licensing of reviewer comments require separate agreement.'));
  // Exercise the layout in memory too. The actual fresh directory has the
  // same depth as this placeholder. ReviewPacket checks the source anchors.
  const known=new Set([...tree.map(([path])=>path),...[...files.keys()].map(p=>'.lake/review/'+p)]);
  for(const [file,text] of files) {
    if(!file.endsWith('.md'))continue;
    for(const [,url] of text.matchAll(/\]\(([^)\s]+)/g)) {
      if(url.startsWith('https://'))continue;
      const path=posix.join('.lake/review',posix.dirname(file),url.split('#')[0]);
      assert.ok(known.has(path),'Broken review link in '+file+' to '+url);
    }
  }
  const digests=Object.fromEntries([...files].map(([path,bytes])=>[path,hash(bytes)]));
  files.set('summary.json',JSON.stringify({version:db.version,toolchain:db.toolchain,
    sourceSha256:source,claims,filesSha256:digests},null,2)+'\n');
  if(check)return console.log('Prepared %d claim worksheets in memory. No files written.',names.length);
  const dir=mkdtempSync(join('.lake','review-'));
  for(const [path,bytes] of files) {
    const target=join(dir,path);
    mkdirSync(dirname(target),{recursive:true});
    writeFileSync(target,bytes,{flag:'wx'});
  }
  console.log('Prepared %d unsigned worksheets. Start with %s',names.length,join(dir,'README.md'));
}

try {
  const args=process.argv.slice(2);
  if(args.length===1 && ['--help','-h'].includes(args[0]))console.log(usage);
  else {
    const check=args[0]==='--check';
    if(check)args.shift();
    const names=[];
    while(args.length) {
      if(args.shift()!=='--claim' || !args[0]?.startsWith('PhilLib.'))throw Error(usage);
      names.push(args.shift());
    }
    await prepare(names.length?names:[...pilot.keys()],check);
  }
} catch(error) {
  console.error('Review preparation failed. '+error.message);
  process.exitCode=1;
}
