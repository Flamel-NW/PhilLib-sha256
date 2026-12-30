// Check the normalized public proposal in either a checkout or an unpacked preview.
// Resolve by exact spelling in the manifest, never by host path lookup.
import assert from 'node:assert/strict';
import {readFileSync,readdirSync} from 'node:fs';
import {posix} from 'node:path';
import {manifest,packageText,selectedFiles} from './Snapshot.mjs';

const device=/^(?:CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|(?:COM|LPT)[1-9¹²³])$/i;
function pathIndex(names) {
  const aliases=new Map(), files=new Set(names), dirs=new Set(['.']);
  assert.equal(files.size,names.length,'Duplicate file name');
  for(const file of names) {
    const parts=file.split('/');
    let path='';
    for(const part of parts) {
      assert.ok(part && !/[<>:"\\|?*\x00-\x1f]|[. ]$/.test(part) &&
        !device.test(part.split('.')[0].trimEnd()), 'Nonportable path '+file);
      path=path?path+'/'+part:part;
      const key=path.normalize('NFC').toUpperCase();
      const alias=aliases.get(key);
      assert.ok(!alias || alias===path,'Path collision: '+alias+' and '+path);
      aliases.set(key,path);
      if(path!==file) {
        assert.ok(!files.has(path),'File/directory collision: '+path);
        dirs.add(path);
      }
    }
  }
  return {files,dirs};
}

// Some manifest entries are fixed strings. On a case-insensitive host a read
// can succeed even when such a name differs from the directory entry.
function checkSpelling({files,dirs}) {
  const children=new Map();
  for(const path of [...dirs,...files]) {
    if(path==='.')continue;
    const parent=posix.dirname(path);
    if(!children.has(parent))children.set(parent,new Set(readdirSync(parent)));
    assert.ok(children.get(parent).has(posix.basename(path)),'Check path spelling: '+path);
  }
}

// Only the Lean header contains imports. Skip nested comments and stop at
// the first declaration, before any example strings or syntax quotations.
function* leanImports(code) {
  let depth=0;
  for(const line of code.split('\n')) {
    let source='',start=0;
    for(const m of line.matchAll(/--|\/-|-\//g)) {
      if(!depth)source+=line.slice(start,m.index)+' ';
      start=m.index+2;
      if(m[0]==='--' && !depth) {start=line.length;break;}
      if(m[0]==='/-')depth++;
      if(m[0]==='-/' && depth)depth--;
    }
    const cmd=(source+(depth?'':line.slice(start))).trim();
    if(!cmd || cmd==='module' || cmd==='prelude')continue;
    const match=cmd.match(/^(?:(?:public|meta)\s+)*import\s+(?:all\s+)?(\S+)/);
    if(!match)break;
    const mod=match[1];
    if(/^(?:Lean|Init|Std|Lake)(?:\.|$)/.test(mod))continue;
    const root=/^Workshop(?:\.|$)/i.test(mod)?'examples/Workshop/':'';
    yield root+mod.replaceAll('.','/')+'.lean';
  }
}

function checkContents({files,dirs},read) {
  let imports=0,links=0;
  function lean(path,code) {
    for(const target of leanImports(code)) {
      assert.ok(files.has(target),'Missing or mis-cased import in '+path+': '+target);
      imports++;
    }
  }
  function local(path,url,asModule=false) {
    const raw=url.split(/[?#]/,1)[0];
    if(!raw || /^(?:https?:|mailto:)/i.test(raw))return;
    let relative;
    try {relative=decodeURIComponent(raw);}
    catch {throw Error('Malformed link in '+path+': '+url);}
    const target=posix.join(posix.dirname(path),relative).replace(/\/$/,'');
    assert.ok(!relative.startsWith('/') && !/[\\:]/.test(relative) &&
      target!=='..' && !target.startsWith('../'),'Path escapes package in '+path+': '+url);
    const found=(!relative.endsWith('/') && files.has(target)) || (!asModule && dirs.has(target));
    assert.ok(found,'Missing or mis-cased path in '+path+': '+url);
    if(asModule)imports++;
    else links++;
  }
  for(const path of files) {
    let text=read(path);
    assert.doesNotMatch(text,/[\r\0]/,'Unexpected CR or NUL in '+path);
    if(path.endsWith('.lean'))lean(path,text);
    if(path.endsWith('.mjs')) {
      // Static ESM imports in the script header, including multiline named imports.
      const header=/\s*(?:\/\/[^\n]*|\/\*[\s\S]*?\*\/|import\s+(?:[^'";]+?\s+from\s+)?['"]([^'"]+)['"];?)/y;
      let m;
      while((m=header.exec(text)))if(m[1] && !m[1].startsWith('node:'))local(path,m[1],true);
    }
    if(!/\.(md|html)$/.test(path))continue;
    let from=path;
    if(path.endsWith('.md')) {
      // Read Lean only inside Lean fences. Examples in other languages and
      // literal link syntax in code spans are not document destinations.
      const fence=/^ {0,3}(\x60{3,}|~{3,})[ \t]*(\S*)[^\n]*\n([\s\S]*?)^ {0,3}\1[ \t]*$/gm;
      text=text.replace(fence,(_,mark,language,body)=>{
        if(/^lean4?$/i.test(language))lean(path,body);
        return '';
      }).replace(/(\x60+).*?\1/g,'');
      const md=/(?:\]\(|^ {0,3}\[[^\]\n]+\]:)[ \t]*(?:<([^>\n]+)>|((?:[^\s()]|\([^\s()]*\))+))/gm;
      for(const m of text.matchAll(md))local(path,m[1]??m[2]);
    } else if(path.startsWith('scripts/')) {
      // The offline templates are rendered under docs/ before navigation.
      from=path.replace(/^scripts\//,'docs/');
      assert.ok(files.has(from),'Missing rendered template '+from);
    }
    // Dynamic links inside scripts and embedded JSON have their own view checks.
    text=text.replace(/(<script\b[^>]*>)[\s\S]*?<\/script>/gi,'$1');
    for(const m of text.matchAll(/\s(?:href|src)\s*=\s*(?:"([^"]+)"|'([^']+)'|([^\s>]+))/gi))
      local(from,m[1]??m[2]??m[3]);
  }
  return {imports,links};
}

// Exercise failure cases in memory, including on hosts where the invalid
// filenames cannot be created.
for(const bad of ['docs/../x','x.','x ','docs/Nul.md','COM1','x/LPT².txt','a\\b'])
  assert.throws(()=>pathIndex([bad]),/Nonportable/);
for(const pair of [['A/x','a/y'],['doc','doc/x'],['é.md','e\u0301.md']])
  assert.throws(()=>pathIndex(pair),/collision/);
const fixture=(text,file='Doc.md')=>checkContents(pathIndex([file,'PhilLib/X.lean']),
  p=>p===file?text:'/- Outer /- inner -/\nimport Missing\n-/\nimport Std\n');
assert.throws(()=>fixture('~~~lean\nimport phillib.X\n~~~'),/mis-cased import/);
assert.throws(()=>fixture('[x](PhilLib/x.lean)'),/mis-cased path/);
assert.throws(()=>fixture('<a href="../Doc.md">x</a>','Doc.html'),/escapes package/);
assert.throws(()=>fixture("import './doc.mjs';",'Doc.mjs'),/mis-cased path/);
assert.throws(()=>fixture('[x](%2e%2e/Doc.md)'),/escapes package/);
assert.deepEqual(fixture('import Missing\n~~~js\nimport Missing\n~~~\n[x](PhilLib/X.lean#L1)'),
  {imports:0,links:1});

const root=process.cwd();
const source=process.argv[2]==='--source';
assert.ok(process.argv.length===2 || (source && process.argv.length===3),
  'Usage: node scripts/CheckPaths.mjs [--source]');
const paths=pathIndex((source?manifest(root):selectedFiles(root,'preview')).map(([path])=>path));
checkSpelling(paths);
const {imports,links}=checkContents(paths,path=>source?
  readFileSync(path,'utf8').replaceAll('\r\n','\n'):packageText(root,path));
console.log('Verified %d paths, %d local imports and %d static links.',paths.files.size,imports,links);
