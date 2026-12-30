// Shared by the clean build and its read-only verifier. No Git or environment inputs.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {lstatSync, readdirSync, readFileSync} from 'node:fs';
import {join} from 'node:path';
import {checkPublic} from './CheckPrivacy.mjs';

export const views=['Finder.html','Imports.md','API.md','Audit.md','Bibliography.md','Comparisons.md','Theorems.md','Explorer.html','Graph.html',
  'PilotData.md','Theories.md','Concepts.md','Relationships.json','SourceReview.md','GroupReview.md','Derivations.md',
  'Attributions.json','SemanticAudit.md','Assumptions.md','Implicit.md','CaseFidelity.md','CaseStudies.json',
  'Countermodels.md','Countermodels.json','Matrix.md','Matrix.json','Matrix.html','Vocabulary.md','Vocabulary.json'];

export const build=['lake env lean --version','lake build','lake test','lake env leanchecker PhilLib',
  'lake env lean scripts/Index.lean'];
export const validate=['node scripts/BuildDocs.mjs --check','node scripts/CheckCatalog.mjs',
  'node scripts/CheckTopics.mjs','node scripts/SyncCounts.mjs','node scripts/CheckPaths.mjs --source',
  'node scripts/CheckExplorer.mjs','node scripts/CheckGraph.mjs',
  'lake env node scripts/CheckUniverses.mjs','lake env node scripts/CheckFinder.mjs --imports','node scripts/CheckReviewPackets.mjs',
  'node scripts/PrepareReview.mjs --check','node scripts/CheckDistribution.mjs',
  'node scripts/CheckMatrix.mjs','node scripts/ResearchInventory.mjs',
  'node scripts/CheckRavenPrior.mjs','node scripts/CheckRightsPrior.mjs',
  'lake env node scripts/CheckExamples.mjs'];
export const downstream=['lake update','lake build'];
export const workshop='PhilLib/examples/Workshop';

const hash=data=>createHash('sha256').update(data).digest('hex');
const decoder=new TextDecoder('utf-8',{fatal:true,ignoreBOM:true});
const text=file=>decoder.decode(readFileSync(file)).replaceAll('\r\n','\n');
const json=file=>JSON.parse(text(file));

function entry(root,path) {
  const file=join(root,path);
  assert.ok(lstatSync(file).isFile(),'Expected regular file '+path);
  return [path,hash(text(file))];
}

// Copy precisely this sorted list. Ignore local caches, hidden files and environment files.
export function manifest(root) {
  const files=['PhilLib.lean','PhilLibTest.lean','lakefile.toml','lake-manifest.json','lean-toolchain',
    '.gitignore','.gitattributes','.githooks/pre-commit','.githooks/pre-push','lake.ps1','LICENSE','CITATION.cff','examples/Workshop/lean-toolchain','examples/Workshop/lakefile.toml',
    '.github/workflows/lean.yml','.github/ISSUE_TEMPLATE/interpretation.md','.github/ISSUE_TEMPLATE/technical.md',
    '.github/pull_request_template.md',...readdirSync(root).filter(f=>!f.startsWith('.') && f.endsWith('.md'))];
  function visit(dir) {
    assert.ok(lstatSync(join(root,dir)).isDirectory(),'Expected source directory '+dir);
    for(const item of readdirSync(join(root,dir),{withFileTypes:true})) {
      if(item.name.startsWith('.') || item.name==='node_modules')continue;
      const path=dir+'/'+item.name;
      if(item.isDirectory())visit(path);
      else if(/\.(lean|json|md|mjs|html|py)$/.test(item.name))files.push(path);
    }
  }
  for(const dir of ['PhilLib','PhilLibTest','catalog','scripts','docs','examples/Workshop'])visit(dir);
  return files.sort().map(path=>entry(root,path));
}

// Both modes enforce the public inventory before copying any files.
export function packageText(root,path) {
  return text(join(root,path));
}

export function selectedFiles(root,mode) {
  assert.ok(['private','preview'].includes(mode),'Unknown build mode');
  const files=manifest(root);
  checkPublic(files.map(([path])=>path),path=>text(join(root,path)));
  return files;
}

// Inspect every entry of the clean source package, including hidden files.
// The build copy has its own caches and is checked separately.
export function verifyPackage(dir,files) {
  const wanted = new Set(files.map(([path])=>path));
  function visit(base) {
    assert.ok(lstatSync(join(dir,base)).isDirectory(),'Expected a directory in package');
    for (const item of readdirSync(join(dir,base),{withFileTypes:true})) {
      const path=base?base+'/'+item.name:item.name;
      if (item.isDirectory()) {
        assert.ok([...wanted].some(p=>p.startsWith(path+'/')),'Unexpected directory '+path);
        visit(path);
      } else {
        assert.ok(item.isFile() && wanted.has(path),'Unexpected package entry '+path);
      }
    }
  }
  visit('');
  // A checkout may use CRLF. The prepared package must contain the exact LF bytes.
  compareFiles(files,files.map(([path])=>[path,hash(readFileSync(join(dir,path)))]),'Preview contents');
}

export function compareFiles(expected,actual,label) {
  const before=new Map(expected), after=new Map(actual);
  for(const path of new Set([...before.keys(),...after.keys()])) {
    if(before.get(path)!==after.get(path))throw Error(label+' changed at '+path);
  }
  assert.deepEqual(actual,expected,label+' has a noncanonical file list');
}

// These files are generated inside the stage. Keep them separate from the source digest.
const artifacts=['PhilLib/.lake/phillib-imports.json','PhilLib/.lake/phillib-api.json','PhilLib/.lake/phillib-profiles.json',
  'Client/Client.lean','Client/lean-toolchain','Client/lakefile.toml','Client/lake-manifest.json'];

export function receipt(root,stage,files,checks,mode) {
  const expected=(project,commands)=>commands.map(command=>({project,command,status:0}));
  assert.deepEqual(checks,[...expected('PhilLib',[...build,...validate]),...expected('Client',downstream),...expected(workshop,downstream)],
    'Missing, failed or out-of-order replication checks');
  compareFiles(files,selectedFiles(root,mode),'Working tree');
  if(mode==='preview')verifyPackage(join(stage,'Package'),files);
  const src=join(stage,'PhilLib');
  compareFiles(files,manifest(src),'Staged copy');
  const digests=new Map(files);
  for(const view of views)assert.ok(digests.has('docs/'+view),'Missing view '+view);
  const api=json(join(src,'.lake','phillib-api.json'));
  const profiles=json(join(src,'.lake','phillib-profiles.json'));
  const matrix=json(join(src,'docs','Matrix.json'));
  const vocabulary=json(join(src,'docs','Vocabulary.json'));
  const counts={sources:files.length,views:views.length,declarations:api.length,
    theorems:api.filter(r=>['theorem','lemma'].includes(r.category)).length,
    comparisons:matrix.records.length,profiles:Object.keys(profiles).length,panels:matrix.panels.length,
    variationProofs:matrix.panels.flatMap(p=>p.variation.tests).length,
    sharedNames:vocabulary.overlaps.length,conversionExamples:vocabulary.overlaps.flatMap(g=>g.tests).length};
  for(const n of Object.values(counts))assert.ok(Number.isSafeInteger(n) && n>0,'Empty replication output');
  return {schema:2,mode,toolchain:text(join(src,'lean-toolchain')).trim(),normalization:'UTF-8, CRLF to LF',
    sha256:hash(JSON.stringify(files)),counts,checks,files,artifacts:artifacts.map(path=>entry(stage,path))};
}

export function verify(root,stage) {
  const saved=json(join(stage,'receipt.json'));
  const current=receipt(root,stage,saved.files,saved.checks,saved.mode);
  assert.deepEqual(saved,current,'Receipt metadata, artifacts or digest differ');
  return current;
}
