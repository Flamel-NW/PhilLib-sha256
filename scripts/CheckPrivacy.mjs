// Audit the bytes being shared. Never echo a matching line or a Git error buffer.
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync} from 'node:fs';
import {resolve} from 'node:path';
import {fileURLToPath} from 'node:url';

const inventory='catalog/distribution.json';
const decoder=new TextDecoder('utf-8',{fatal:true});
const decode=b=>typeof b==='string'?b:decoder.decode(b);
const normalized=s=>s.normalize('NFKC').replaceAll('\\','/').replace(/[\u200b-\u200f\ufeff]/g,'');
const protectedName=/(?:^|\/)(?:roadmap|vision|development|opensource|originality|publication|release|materials|relatedwork|outreach|promotion|publicity|internal[-_ ]assessment)(?:[-_. ][^/]*)?\.(?:md|txt|html|json|rst)$/i;
const confidential=/(?:^|\/)(?:private|\.private|internal|outreach|promotion|drafts|docs\/research)(?:\/|$)/i;
const rules=[
  ['private reference',/(?:^|[\s("'<>\x60=])(?:\.{0,2}\/)*(?:private|\.private|(?:docs\/)?research)\/(?!\*\* export-ignore\r?$)(?=[^\s\x60])/im],
  ['internal document',/\b(?:roadmap|vision|development[-_. ]\d[\w.-]*|opensource|originality|publication|release|materials|relatedwork)\.md\b/i],
  ['planning material',/(?:^|[\s"'<>#*\x60])(?:roadmap|outreach|publicity|marketing|promotion(?:al)? (?:plan|material|copy)|(?:community|development|publication|publishing|release|launch|academic|research|submission) (?:plan|strategy|schedule)|research papers and preprints|paper and preprint|publication (?:potential|decision|tests)|originality assessment|research positioning|private research record|internal (?:assessment|evaluation)|not for (?:publication|distribution)|confidential draft)\b/i],
  ['internal survey',/\bgithub repository search\.\s+public results only\b/i],
  ['nonpublic dossier',/\[(?:investigation|research assessment|assessment)\]\(\.\.\/ResearchScope\.md\)/i],
  ['local path',/(?:\b[A-Z]:\/+(?:users|documents)\/|(?:^|[\s("'<>\x60=])\/(?:Users|home)\/[\w.-]+\/|\/root\/workspace\/)/im],
  ['contact information',/\b[\w.+-]{1,64}@[\w.-]{1,200}\.[a-z]{2,}\b/i],
  ['possible credential',/-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----|github_pat_[A-Za-z0-9_]{20,}|gh[pousr]_[A-Za-z0-9]{32,}/]
];

function pathReason(file) {
  const path=normalized(file);
  if(!path || path.startsWith('/') || /[\x00-\x1f\x7f]/.test(path) ||
      path.split('/').some(p=>!p || /[. ]$/.test(p)))return 'invalid path';
  if(confidential.test(path) || protectedName.test(path))return 'internal path';
  if(/^docs\/reviews\//i.test(path) && path!=='docs/reviews/README.md')return 'review evidence';
}

function contentReason(data,ignoreRules=false) {
  let text;
  try { text=normalized(decode(data)); } catch { return 'invalid UTF-8'; }
  if(text.includes('\0'))return 'binary content';
  // An exclusion rule can name the very file that it excludes.
  if(ignoreRules)text=text.split(/\r?\n/).filter(line=>
    !/^\/?(?:docs\/)?[\w.*-]+\.md$/i.test(line)).join('\n');
  text=text.replace(/%([0-9a-f]{2})/gi,(_,hex)=>String.fromCharCode(parseInt(hex,16)));
  return rules.find(([,pattern])=>pattern.test(text))?.[0];
}

// The same check runs before a source-only export and on Git objects.
export function checkPublic(paths,read,{legacy=false,cache}={}) {
  const issues=[];
  const reject=(path,reason)=>issues.push(JSON.stringify(path)+' ('+reason+')');
  const files=new Set(paths);
  if(files.size!==paths.length)throw Error('Repeated public path');
  if(files.has(inventory)) {
    let list;
    try {list=JSON.parse(decode(read(inventory)));} catch {throw Error('Invalid public inventory');}
    if(!Array.isArray(list) || list.some((p,i)=>typeof p!=='string' || (i && p<=list[i-1])))
      throw Error('Expected a sorted, unique public inventory');
    const allowed=new Set(list);
    for(const path of files)if(!allowed.has(path))reject(path,'outside public inventory');
    if(list.some(p=>!files.has(p)))reject(inventory,'listed file missing');
  } else if(!legacy || files.has('scripts/Snapshot.mjs') || files.has('scripts/CheckPrivacy.mjs'))
    throw Error('Missing public inventory');
  for(const path of files) {
    const blocked=pathReason(path);
    if(blocked){reject(path,blocked);continue;}
    const bytes=read(path);
    const ignore=path==='.gitignore';
    const reason=!ignore && cache?.has(bytes)?cache.get(bytes):contentReason(bytes,ignore);
    if(!ignore)cache?.set(bytes,reason);
    if(reason)reject(path,reason);
  }
  if(issues.length)throw Error('Public checks failed: '+issues.slice(0,20).join(', '));
}

const git=(args,input)=>execFileSync('git',['--no-replace-objects',...args],
  {input,stdio:'pipe',maxBuffer:128*1024*1024,windowsHide:true});
const output=args=>decode(git(args)).trimEnd();
const blobs=new Map();
const scanned=new Map();
function checkTree(rev,legacy=false) {
  const listing=rev?['ls-tree','-rz',rev]:['ls-files','--stage','-z'];
  const entries=new Map();
  for(const row of decode(git(listing)).split('\0')) {
    if(!row)continue;
    const entry=/^100(?:644|755) (?:blob )?([0-9a-f]+)(?: 0)?\t([\s\S]+)$/.exec(row);
    if(!entry)throw Error('Nonregular file, submodule or unresolved merge');
    entries.set(entry[2],entry[1]);
  }
  // Read by object ID. An unstaged edit cannot mask the indexed content.
  const missing=[...new Set(entries.values())].filter(id=>!blobs.has(id));
  if(missing.length) {
    const data=git(['cat-file','--batch'],missing.join('\n')+'\n');
    let i=0;
    for(const id of missing) {
      const end=data.indexOf(10,i);
      const [oid,kind,size]=data.toString('ascii',i,end).split(' ');
      i=end+1;
      if(oid!==id || kind!=='blob' || !/^\d+$/.test(size) || data[i+Number(size)]!==10)
        throw Error('Cannot read a public Git object');
      blobs.set(id,data.subarray(i,i+Number(size)));
      i+=Number(size)+1;
    }
  }
  checkPublic([...entries.keys()],path=>blobs.get(entries.get(path)),{legacy,cache:scanned});
  return entries.size;
}

function checkHistory(refs) {
  if(output(['rev-parse','--is-shallow-repository'])!=='false')
    throw Error('History audit requires a complete clone');
  if(refs.length===1 && refs[0]==='--all')
    refs=output(['for-each-ref','--format=%(refname)','refs/heads','refs/remotes','refs/tags']).split('\n');
  const tips=new Set();
  for(const ref of refs) {
    const oid=output(['rev-parse','--verify','--end-of-options',ref]);
    if(output(['cat-file','-t',oid])==='tag' && contentReason(output(['cat-file','tag',oid]).split('\n\n').slice(1).join('\n\n')))
      throw Error('Review annotated tag message '+oid);
    tips.add(output(['rev-parse','--verify',oid+'^{commit}']));
  }
  const commits=output(['log','-z','--format=%H%x00%B',...tips,'--']).split('\0');
  let failures=0;
  for(let i=0;i<commits.length-1;i+=2) {
    const rev=commits[i];
    try {
      if(contentReason(commits[i+1]))throw Error('Review commit message');
      checkTree(rev,true);
    } catch(error) {
      console.error(rev,diagnostic(error));
      failures++;
    }
  }
  if(failures || commits.length<3)throw Error('History check failed for '+failures+' revisions');
  console.log('Checked %d public revisions from %d refs.',(commits.length-1)/2,refs.length);
}

function selfTest() {
  const sample='docs/Guide.md';
  const test=(path,body)=>checkPublic([inventory,path],p=>p===inventory?JSON.stringify([inventory,path].sort()):body);
  test(sample,'A scholarly preprint on conditional logic.');
  for(const path of ['PrIv'+'AtE/Notes.txt','docs/PRIVATE/x','docs/Road'+'map.md'])
    assert.throws(()=>test(path,''),/internal path/);
  for(const body of ['Develop'+'ment plan','Private'+' research record','[notes](../pri'+'%76ate/notes.md)',
      'person'+'@'+'example.org','C:/'+'Users/test/file',Buffer.from([0xff])])
    assert.throws(()=>test(sample,body),/Public checks failed/);
  assert.throws(()=>checkPublic([sample,inventory],()=>JSON.stringify([inventory])),/outside public inventory/);
}

function diagnostic(error) {
  return error.code || error.stderr || error.status!==undefined ? 'Cannot read Git or source inputs' : error.message;
}

async function main() {
  selfTest();
  const [mode,...args]=process.argv.slice(2);
  if(mode==='--source' && !args.length) {
    const {manifest}=await import('./Snapshot.mjs');
    const paths=manifest('.').map(([p])=>p);
    checkPublic(paths,p=>readFileSync(p));
    console.log('Checked %d public source files.',paths.length);
  } else if(mode==='--history' && args.length)checkHistory(args);
  else if(mode==='--staged' && !args.length)console.log('Checked %d staged files.',checkTree());
  else if(mode==='--ref' && args.length===1) {
    const rev=output(['rev-parse','--verify','--end-of-options',args[0]+'^{commit}']);
    console.log('Checked %d files at %s.',checkTree(rev),rev);
  } else throw Error('Usage: node scripts/CheckPrivacy.mjs --source | --staged | --ref HEAD | --history REF... | --history --all');
}

if(process.argv[1] && resolve(process.argv[1])===fileURLToPath(import.meta.url)) {
  main().catch(error=>{
    console.error(diagnostic(error));
    process.exitCode=1;
  });
}
