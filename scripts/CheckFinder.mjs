// Validate every record against the Lean index. Optionally elaborate the actual
// copy snippets grouped by their single direct import inside the Lake environment.
import assert from 'node:assert/strict';
import {runInNewContext, Script} from 'node:vm';
import {spawn} from 'node:child_process';
import {read,load,sourcePath} from './Catalog.mjs';

const html=read('docs/Finder.html');
const embedded=id=>html.match(new RegExp('<script id="'+id+'"[^>]*>([\\s\\S]*?)</script>'))[1];
new Script(embedded('app'));
const {entries,topics,readings,areas,sources,version}=JSON.parse(embedded('data'));
assert.doesNotMatch(html,/<script[^>]*\bsrc=|<link\b|<iframe\b|@import\s|\bfetch\s*\(/i);
const index=runInNewContext(embedded('index')+'\nindexCatalog(data)',{
  data:{entries,topics,readings,areas,sources}
});
const api=load('.lake/phillib-api.json');
const origins=load('docs/Attributions.json');
assert.equal(version,origins.version);
assert.deepEqual(sources,load('catalog/sources.json'));
const attribution=new Map(origins.groups.flatMap(g=>g.results.map(r=>[r.name,{...r,key:g.key,note:g.note}])));
const moduleLines=new Map();
const names=new Map(api.map((d,i)=>[d.name,i]));
assert.equal(names.size,api.length);
assert.equal(entries.length,api.length);
assert.equal(index.names.size,entries.length);
assert.equal(index.search({}).length,entries.length);
const links=new Set(), snippets=new Map();
const refs=xs=>[...new Set(xs.filter(n=>names.has(n)).map(n=>names.get(n)))];
const reverse=entries.map(()=>[]);
for(const [i,d] of entries.entries()){
  const original=api[i],origin=attribution.get(d.name);
  for(const k of ['name','mod','category','sig','doc'])assert.equal(d[k],original[k]);
  assert.equal(d.explicit||d.sig,original.explicitSig);
  assert.equal(d.axioms,original.deps.join(', ')||'none');
  assert.equal(d.kind||'',original.comparison.kind);
  assert.equal(d.role,origin?.role);
  assert.equal(d.key,origin?.key);
  assert.equal(d.source,origin?.source);
  assert.equal(d.context,origin?.context);
  if(origin){
    assert.equal(d.note,origin.note);
    assert.ok(readings[d.key].names.includes(d.name));
    links.add(d.note);
  }
  assert.deepEqual(d.signature,refs(original.signatureUses));
  assert.deepEqual(d.bodyRefs,refs(original.uses.filter(n=>!original.signatureUses.includes(n))));
  for(const j of new Set([...d.signature,...d.bodyRefs]))reverse[j].push(i);
  const path=sourcePath(d.mod);
  assert.equal(d.url,'../'+path+'#L'+original.first);
  if(!moduleLines.has(path))moduleLines.set(path,read(path).split('\n'));
  assert.equal(d.body,moduleLines.get(path).slice(original.first-1,original.last).join('\n'));
  if(!snippets.has(d.mod))snippets.set(d.mod,[]);
  snippets.get(d.mod).push('#check '+d.name);
  if(d.review){
    links.add(d.review.note);
    for(const probe of d.review.probes){
      const [test,n]=probe.url.slice(3).split('#L');
      if(!moduleLines.has(test))moduleLines.set(test,read(test).split('\n'));
      assert.match(moduleLines.get(test)[n-1],/^example\b/,probe.url);
    }
  }
}
for(const [i,ids] of index.usedBy.entries())assert.deepEqual([...ids],reverse[i]);
for (const t of topics) links.add('Theories.md#topic-'+t.id);
for (const [m,record] of Object.entries(areas)){
  links.add('Audit.md#'+m.toLowerCase().replaceAll('.',''));
  links.add(record.guide);
}
for(const id of Object.keys(sources))links.add('Bibliography.md#'+id);
const docs=new Map();
for(const url of links){
  const [name,key]=url.split('#');
  if(!docs.has(name)){
    const s=read('docs/'+name);
    docs.set(name,new Set([...[...s.matchAll(/<a id="([^"]+)"/g)].map(m=>m[1]),
      ...[...s.matchAll(/^#+ (.+)$/gm)].map(m=>m[1].toLowerCase().replace(/[^\p{L}\p{N}_ -]/gu,'').replaceAll(' ','-'))]));
  }
  if(key)assert.ok(docs.get(name).has(key),url);
}
assert.equal(index.search({q:'cem iff atMostOne'})[0].d.name,'PhilLib.Counterfactual.cem_iff_atMostOne');
assert.equal(index.search({q:'PhilLib.Comparison.Strict'})[0].d.name,'PhilLib.Comparison.Strict');
assert.ok(index.search({q:'lewis',area:'Logic',role:'local'}).some(x=>x.d.name.endsWith('.cem_iff_unique')));
assert.equal(index.search({category:'structure',role:'local'}).length,0);
assert.equal(index.search({q:'unknown_ingredient_phillib_test'}).length,0);
for(const field of ['role','category','kind'])for(const val of new Set(entries.map(x=>x[field]).filter(Boolean))){
  assert.equal(index.search({[field]:val}).length,entries.filter(x=>x[field]===val).length);
}
console.log('Finder checked %d declarations, %d reverse edges and %d documentation links.',
  entries.length,reverse.flat().length,links.size);

if(process.argv.includes('--imports')){
  const pending=[...snippets];
  async function worker(){
    while(pending.length){
      const [mod,commands]=pending.pop();
      await new Promise((ok,fail)=>{
        const child=spawn('lean',['--stdin','-DwarningAsError=true','-DautoImplicit=false'],
          {env:{...process.env,LEAN_NUM_THREADS:'1'},windowsHide:true});
        let logs='';
        child.on('error',fail);
        for(const stream of [child.stdout,child.stderr])stream.on('data',x=>{logs+=x});
        child.on('close',code=>code===0?ok():fail(Error(mod+' failed\n'+
          logs.split('\n').filter(s=>/error|warning|<stdin>/.test(s)).join('\n').slice(0,2000))));
        child.stdin.on('error',fail);
        child.stdin.end('import '+mod+'\n\n'+commands.join('\n')+'\n');
      });
    }
  }
  await Promise.all([worker(),worker(),worker()]);
  console.log('Elaborated all %d #check commands with %d isolated topic imports.',api.length,snippets.size);
}
