// Index the checked client statements and guard their editorial links against drift.
import assert from 'node:assert/strict';
import {readdirSync} from 'node:fs';

// Preserve line numbers and line comments used as review labels. Mask nested
// block comments and ordinary string contents before matching client commands.
// This scanner supports the project's line-oriented test format. Lean checks
// the full syntax and elaborates the actual examples during lake test.
export function clientLines(text){
  let depth=0,quoted=false;
  return text.split('\n').map(line=>{
    let out='';
    for(let i=0;i<line.length;i++){
      const c=line[i],pair=line.slice(i,i+2);
      if(depth){
        if(pair==='/-'){depth++;i++;}
        else if(pair==='-/'){depth--;i++;}
        out+=' ';
      }else if(quoted){
        if(c==='\\')i++;
        else if(c==='"')quoted=false;
        out+=' ';
      }else if(pair==='--'){
        return out+line.slice(i);
      }else if(pair==='/-'){
        depth++;i++;out+=' ';
      }else if(c==="'" && line[i+1]==='"' && line[i+2]==="'"){
        out+="   ";i+=2;
      }else if(c==='"'){
        quoted=true;out+=' ';
      }else out+=c;
    }
    return out;
  });
}

export function exampleCount(text){
  return clientLines(text).filter(l=>/^example\b/.test(l)).length;
}

export function clientChecks(lines,path,tag,ids) {
  const result=new Map();
  const prefix='-- '+tag+': ';
  for(const [i,line] of lines.entries()){
    if(line.startsWith('-- '+tag+':')){
      const id=line.slice(prefix.length);
      assert.ok(line.startsWith(prefix)&&ids.has(id)&&/^example\b/.test(lines[i+1]??''),
        'Unmatched '+tag+' label in '+path+' at '+(i+1));
    }
    if(!/^example\b/.test(line))continue;
    const id=lines[i-1]?.slice(prefix.length);
    const description=lines[i-2]?.match(/^-- (.+)$/)?.[1]?.trim();
    assert.ok(description&&ids.has(id)&&lines[i-1]===prefix+id,
      'Missing '+tag+' label or explanation in '+path+' at '+(i+1));
    if(!result.has(id))result.set(id,[]);
    result.get(id).push({description,url:'../'+path+'#L'+(i+1)});
  }
  return result;
}

export function reviewedClients(read,load,{directory,prefix,tag,key,fields}) {
  const reviews=new Map();
  const files=readdirSync('PhilLibTest').filter(f=>f.startsWith(prefix)&&f.endsWith('.lean')).sort();
  const keys=files.map(f=>f.slice(prefix.length,-5).toLowerCase()+'.json');
  assert.deepEqual(keys.slice().sort(),readdirSync('catalog/'+directory).filter(f=>f.endsWith('.json')).sort(),
    'Mismatched '+tag+' tests and reviews');
  const imports=new Set(clientLines(read('PhilLibTest.lean')));
  for(const [i,file] of files.entries()){
    const path='PhilLibTest/'+file;
    assert.ok(imports.has('import PhilLibTest.'+file.slice(0,-5)),'Missing test import '+file);
    const records=load('catalog/'+directory+'/'+keys[i]);
    const checks=clientChecks(clientLines(read(path)),path,tag,new Set(records.map(r=>r[key])));
    for(const r of records){
      const id=r[key];
      assert.ok(id&&!reviews.has(id)&&fields.every(f=>typeof r[f]==='string'&&r[f].trim()),
        'Incomplete or duplicate '+tag+' record '+id);
      reviews.set(id,{...r,tests:checks.get(id)??[]});
    }
  }
  return reviews;
}
