// A local-only clean build. Run from the project root with Lake on PATH.
import assert from 'node:assert/strict';
import {spawnSync} from 'node:child_process';
import {copyFileSync, existsSync, mkdirSync, mkdtempSync, readFileSync, writeFileSync} from 'node:fs';
import {dirname, join, resolve} from 'node:path';
import {build, compareFiles, downstream, manifest, receipt, validate, views, workshop,
  selectedFiles, packageText, verifyPackage} from './Snapshot.mjs';

const root=process.cwd();
assert.ok(process.argv.length===2 || (process.argv.length===3 && process.argv[2]==='--preview'),
  'Usage: lake env node scripts/Reproduce.mjs [--preview]');
const mode=process.argv[2]==='--preview'?'preview':'private';
const files=selectedFiles(root,mode);
assert.ok(existsSync('PhilLib.lean') && existsSync('catalog/modules.json'),'Run from the project root');
mkdirSync('.lake',{recursive:true});
const stage=mkdtempSync(resolve('.lake','replication-'));
const src=join(stage,'PhilLib'), client=join(stage,'Client');
mkdirSync(client);
console.log('Local replication directory',stage);
const source=mode==='preview'?join(stage,'Package'):root;
if(mode==='preview') {
  for(const [file] of files) {
    mkdirSync(dirname(join(source,file)),{recursive:true});
    writeFileSync(join(source,file),packageText(root,file),{flag:'wx'});
  }
  verifyPackage(source,files);
  console.log('Local preview contains %d normalized source files.',files.length);
}
for(const [file] of files) {
  mkdirSync(dirname(join(src,file)),{recursive:true});
  copyFileSync(join(source,file),join(src,file));
}
compareFiles(files,manifest(src),'Initial copy');
const checks=[];
const env={...process.env};
// Avoid resolving imports from the parent checkout when invoked via lake env.
for(const key of ['LEAN_PATH','LEAN_SRC_PATH','LAKE_HOME','LAKE_PKG_URL_MAP'])delete env[key];
function run(project,command) {
  const [cmd,...args]=command.split(' ');
  console.log(command);
  const r=spawnSync(cmd==='node'?process.execPath:cmd,args,
    {cwd:join(stage,project),env,encoding:'utf8',maxBuffer:8*1024*1024});
  if(r.error)throw r.error;
  if(r.status!==0)throw Error(r.stdout+r.stderr);
  if(command==='lake env lean --version') {
    const version=r.stdout.match(/^Lean \(version (\d+\.\d+\.\d+),/m)?.[1];
    assert.ok(version,'Cannot identify the installed Lean version');
    assert.equal(readFileSync(join(src,'lean-toolchain'),'utf8').trim(),'leanprover/lean4:v'+version,
      'Installed Lean differs from lean-toolchain');
  }
  checks.push({project,command,status:r.status});
  console.log((r.stdout+r.stderr).trim().split('\n').slice(-4).join('\n'));
}
for(const command of build)run('PhilLib',command);
compareFiles(files,manifest(src),'Regenerated project');
for(const command of validate)run('PhilLib',command);

copyFileSync(join(src,'lean-toolchain'),join(client,'lean-toolchain'));
writeFileSync(join(client,'lakefile.toml'),[
  'name = "Client"', 'defaultTargets = ["Client"]', '',
  '[[require]]', 'name = "PhilLib"', 'path = "../PhilLib"', '',
  '[[lean_lib]]', 'name = "Client"', ''
].join('\n'));
const readme=readFileSync(join(src,'README.md'),'utf8').replaceAll('\r\n','\n');
const example=readme.match(/^\x60{3}lean\n([\s\S]*?)^\x60{3}/m)?.[1];
assert.ok(example?.includes('import PhilLib'));
writeFileSync(join(client,'Client.lean'),example);
for(const command of downstream)run('Client',command);
for(const command of downstream)run(workshop,command);
const record=receipt(root,stage,files,checks,mode);
writeFileSync(join(stage,'receipt.json'),JSON.stringify(record,null,2)+'\n',{flag:'wx'});
console.log('Clean build, %d reproducible views, the README client and the independent workshop passed.',views.length);
console.log('Source SHA-256',record.sha256);
