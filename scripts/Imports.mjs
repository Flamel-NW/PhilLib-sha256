// Public import boundaries from Lean's compiled ModuleData.
import assert from 'node:assert/strict';
import {load,validateAPI} from './Catalog.mjs';

const core = 'PhilLib.Foundations';
const area = m => m.split('.').slice(0,2).join('.');
const link = m => '[' + m + '](API.md#' + m.toLowerCase().replaceAll('.','') + ')';
const sorted = xs => [...xs].sort();

export function inspectImports(db, graph, contract) {
  const {facades,names,rows,toolchain} = db;
  const topics = new Set(names);
  const foundations = new Set(contract.imports);
  assert.equal(toolchain,contract.toolchain,'Review the foundation contract on the new toolchain');
  validateAPI(rows, contract);
  assert.deepEqual(sorted(Object.keys(graph)), sorted(['PhilLib',...facades,...names]),
    'The compiled modules and the public import inventory differ');
  const direct = new Map();
  for (const [m,deps] of Object.entries(graph)) {
    const children = deps.filter(d => d !== 'Init' && d !== 'Std');
    for (const child of children) {
      assert.ok(Object.hasOwn(graph,child), 'External or missing import ' + child + ' in ' + m);
      if (topics.has(m)) assert.ok(topics.has(child), 'Broad import ' + child + ' in ' + m);
      if (foundations.has(m)) assert.ok(foundations.has(child), 'Dependency outside the core in ' + m);
    }
    direct.set(m, sorted(new Set(children)));
  }
  assert.deepEqual(direct.get('PhilLib'), sorted(facades), 'Root must import precisely the area entry points');
  for (const f of facades) {
    const declared = f === core ? contract.imports : names.filter(m => area(m) === f);
    assert.deepEqual(direct.get(f), sorted(declared), 'Unexpected membership of ' + f);
    assert.ok(!rows.some(d => d.mod === f),'Keep entry points free of declarations');
  }
  assert.ok(names.filter(m=>area(m)===core).every(m=>foundations.has(m)));
  const reach = new Map(), pending = new Set();
  function closure(m) {
    if (reach.has(m)) return reach.get(m);
    assert.ok(!pending.has(m),'Import cycle at ' + m);
    pending.add(m);
    const all = new Set(topics.has(m) ? [m] : []);
    for (const child of direct.get(m)) for (const n of closure(child)) all.add(n);
    pending.delete(m);
    reach.set(m,all);
    return all;
  }
  assert.equal(closure('PhilLib').size,topics.size);
  return {direct,reach,foundations};
}

export function renderImports(db) {
  const contract = load('catalog/foundation-contract.json');
  const {direct,reach,foundations} = inspectImports(db,load('.lake/phillib-imports.json'),contract);
  const rows = [
    '# Public imports and dependencies','',
    '[Getting started](../README.md) · [Interfaces](Interfaces.md) · [Proof reuse](Reuse.md) · [Audit](Audit.md)','',
    'Use the module next to a declaration in the [API](API.md) for the narrowest direct import. ' +
    'Use an area entry point to explore a whole subject. The tables count distinct PhilLib topic modules ' +
    'including the selected topic itself. They exclude Lean and Std. Import counts measure dependency scope only.','',
    'The [foundation contract](../catalog/foundation-contract.json) checks ' + Object.keys(contract.public).length +
    ' named signatures across ' + foundations.size + ' modules. It supplements the release baseline. ' +
    'The development contract records an engineering commitment to detect drift. Independent philosophical review remains separate.','',
    '## Entry points','',
    '| Import | Direct modules | Topics loaded |','| --- | ---: | ---: |'
  ];
  for (const f of ['PhilLib',...sorted(db.facades)]) {
    const path = '../'+f.replaceAll('.','/')+'.lean';
    rows.push('| [`import '+f+'`]('+path+') | '+direct.get(f).length+' | '+reach.get(f).size+' |');
  }
  rows.push('','## Topic imports','',
    'The layer column marks the closed foundation, other topics with dependencies confined to their area and the foundation, ' +
    'and topics that import another area beyond the foundation. A bridge can inherit that dependency transitively. ' +
    'Importing a module does not assert its philosophical premises.','');
  for (const f of sorted(db.facades)) {
    rows.push('### '+f.slice(8),'','| Topic | Layer | Topics loaded | Direct topic dependencies |',
      '| --- | --- | ---: | --- |');
    for (const m of sorted(db.names.filter(n => area(n) === f))) {
      const layer = foundations.has(m) ? 'Foundation' :
        [...reach.get(m)].some(n=>area(n)!==f&&!foundations.has(n)) ? 'Bridge' : 'Area';
      rows.push('| '+link(m)+' | '+layer+' | '+reach.get(m).size+' | '+
        (direct.get(m).map(link).join(', ') || 'None')+' |');
    }
    rows.push('');
  }
  return rows.join('\n');
}
