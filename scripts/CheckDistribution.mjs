// Source-package checks. Editorial review is still needed for rights and credit.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {readFileSync} from 'node:fs';
import {packageText,selectedFiles} from './Snapshot.mjs';

const read=p=>readFileSync(p,'utf8').replaceAll('\r\n','\n');
const digest=s=>createHash('sha256').update(s).digest('hex');
// SHA-256 of the words in https://www.apache.org/licenses/LICENSE-2.0.txt
// in source order, with whitespace runs replaced by one ASCII space.
const canonical='0ffddef9e48f8a09aed5caf2d44f7ba1c1be2d9b8e0a6f693b1635b2d5566645';
function license(text){
  assert.equal(digest(text.trim().split(/\s+/u).join(' ')),canonical,'Changed Apache-2.0 terms');
}
function citation(cff,config){
  const version=config.match(/^version = "([^"]+)"$/m)?.[1];
  assert.ok(version && config.includes('license = "Apache-2.0"'),'Missing package metadata');
  for(const line of ['cff-version: 1.2.0','type: software','version: "'+version+'"',
      'license: Apache-2.0','repository-code: "https://github.com/Flamel-NW/PhilLib"']){
    assert.equal(cff.split('\n').filter(l=>l.startsWith(line.split(':')[0]+':')).join('\n'),line,
      'Missing or ambiguous citation field '+line.split(':')[0]);
  }
  const authors=cff.match(/^authors:\n(?:[ \t].*(?:\n|$))+/gm);
  assert.deepEqual(authors?.map(s=>s.trimEnd()),[
    'authors:\n  - family-names: "Zheng"\n    given-names: "Xiuyuan"'
  ],'Check the first-stage software author and the order of the name fields');
}
function screen(file,text){
  assert.ok(!/[\w.+-]@[\w.-]+\.[a-z]{2,}\b/i.test(text),'Review contact details in '+file);
  assert.ok(!/-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----|github_pat_[A-Za-z0-9_]{20,}|gh[pousr]_[A-Za-z0-9]{32,}/.test(text),
    'Inspect potential credential in '+file);
  assert.ok(!/(?:[A-Z]:[\\/](?:Users|Documents)[\\/]|\/root\/workspace\/)/i.test(text),
    'Inspect machine path in '+file);
}
const proposal=new Map(selectedFiles('.','preview'));
for(const file of ['LICENSE','CREDITS.md','CITATION.cff','docs/Reproduction.md','docs/ReviewGuide.md'])
  assert.ok(proposal.has(file),'Missing distribution file '+file);
license(read('LICENSE'));
assert.ok(read('README.md').includes('[Xiuyuan Zheng](CREDITS.md)') &&
  read('CREDITS.md').includes('**Xiuyuan Zheng** (Flamel-NW) founded PhilLib') &&
  read('CREDITS.md').includes('Copyright 2026 Xiuyuan Zheng'),'Check founder attribution');
citation(read('CITATION.cff'),read('lakefile.toml'));
for(const file of proposal.keys())screen(file,packageText('.',file));
assert.throws(()=>license(read('LICENSE').replace('patent','changed')),/Changed Apache/);
assert.throws(()=>citation(read('CITATION.cff')+'\nlicense: other',read('lakefile.toml')),/ambiguous/);
assert.throws(()=>citation(read('CITATION.cff').replace('given-names: "Xiuyuan"','given-names: "Zheng"'),
  read('lakefile.toml')),/software author/);
assert.throws(()=>screen('sample','person'+'@'+'example.org'),/contact/);
assert.throws(()=>screen('sample','github_pat_'+'x'.repeat(32)),/credential/);
assert.throws(()=>screen('sample','/root/'+'workspace/'+'private'),/machine path/);
console.log('Checked the Apache-2.0 text, citation fields and %d proposed files.',proposal.size);
