// Render the audited catalog to stdout. Never create an approval or update the index.
import {existsSync, readdirSync, statSync} from 'node:fs';
import {pathToFileURL} from 'node:url';

const usage = `Usage (from the project root)
  node scripts/ReviewPacket.mjs --claim PhilLib.Agency.standby_trilemma
  node scripts/ReviewPacket.mjs --module PhilLib.Ethics.Alternatives

Supply one fully qualified theorem, lemma or topic module. Markdown goes to stdout.
Use a freshly built local index. See docs/ReviewGuide.md for preparation and limits.`;

const tick = s => '`' + s + '`';
const lean = s => '```lean\n' + s + '\n```';
const anchor = (label, url) => `[${label}](${url})`;

// An argument can have a different reading copy, including a quotation in a
// later work. Keep that passage distinct from the original bibliographic entry.
export function sourceCitation(s,p) {
  const extra = p?.url && p.url!==s.url && p.url!==s.textUrl;
  const work = [s.authors, s.year, anchor(s.title,s.url), s.textUrl && anchor('reading copy',s.textUrl),
    s.edition, s.editionUrl && anchor('edition record',s.editionUrl),
    extra && anchor('passage copy',p.url)].filter(Boolean).join(' · ');
  return p ? work+' '+p.locator+(p.access ? ' Access '+tick(p.access)+'.' : '') : work;
}

// Matrix.mjs reads the compiled profiles during import. Check prerequisites first
// so --help works in a fresh checkout. Timestamps alone cannot establish freshness.
export async function reviewContext() {
  const api = '.lake/phillib-api.json';
  const refresh = 'Run lake build and lake env lean scripts/Index.lean in a working copy first.';
  if (!existsSync(api) || !existsSync('.lake/phillib-profiles.json'))
    throw Error('Missing local index. ' + refresh);
  const built = statSync(api).mtimeMs;
  const inputs = ['lean-toolchain', 'scripts/Index.lean', 'PhilLib.lean',
    ...readdirSync('PhilLib', {recursive:true}).filter(x => x.endsWith('.lean')).map(x => 'PhilLib/' + x)];
  const newer = inputs.find(path => statSync(path).mtimeMs > built);
  if (newer) throw Error('Index predates ' + newer + '. ' + refresh);

  const {catalog, read, sourcePath, glossary} = await import('./Catalog.mjs');
  const db = catalog();
  const byName = new Map(db.rows.map(r => [r.name, r]));
  const kinds = new Map(glossary);
  const audit = read('docs/Audit.md');

  function packet(option, name, {root='',notes=true}={}) {
    const link = (label,url) => anchor(label,url.startsWith('https://') ? url : root+url);
    const single = option === '--claim';
    const mod = single ? db.linked.get(name)?.module : name;
    if (!db.states.has(mod)) throw Error('Unknown ' + (single ? 'theorem or lemma' : 'topic module') +
      ' ' + name + '. Check docs/Theorems.md or docs/Audit.md for the full name.');
    const {level, fingerprint} = db.states.get(mod);
    if (!audit.includes(tick(fingerprint))) throw Error('Register fingerprint mismatch. ' + refresh);
    const topic = db.modules[mod], boundary = db.boundaries.get(mod);
    const source = sourcePath(mod), lines = read(source).split('\n');
    const all = db.theorems.filter(r => r.mod === mod).sort((a,b) => a.first - b.first);
    const rows = single ? [byName.get(name)] : all;
    const selected = new Set(rows.map(r => r.name));
    const groups = new Set(rows.map(r => db.linked.get(r.name)));
    const ref = n => link(tick(n), byName.get(n).url.slice(3));
    const refs = ns => ns.map(ref).join(', ');
    const suites = new Set(), cited = new Set(), out = [];
    const add = (...items) => out.push(...items);
    function cite(key,passage) {
      cited.add(key);
      return sourceCitation(db.sources[key],passage);
    }
    function test(t) {
      const path = t.url.slice(3);
      suites.add(path.split('#')[0]);
      add('- ' + link(tick(path),path) + ' ' + [t.id && tick(t.id), t.description].filter(Boolean).join(' '));
    }

    add('# Review worksheet for ' + tick(name),
      '**Unfilled working material.** The interpretations below are AI-assisted notes. This export records no decision and runs no proofs.',
      `${db.version} · ${tick(db.toolchain)} · ${link(tick(mod),source)} · ${topic.kind} · ${level}`,
      `**Module fingerprint** ${tick(fingerprint)}`,
      `Selected ${rows.length} of ${all.length} theorems and lemmas. A single claim cannot establish module approval.`,
      [link('Register','docs/Audit.md'),link('Topic guide','docs/'+topic.guide),
        link('Policy','FORMALIZATION_GUIDELINES.md'),link('Review form','docs/reviews/README.md')].join(' · '),
      '## Scope of the model', topic.scope, '**Question** ' + topic.reviewQuestion,
      `**Module example** ${ref(boundary.term)} in ${ref(boundary.result)} (${boundary.risk}). ${boundary.assumption}`,
      '**Suggested challenge** ' + boundary.probe + ' Check whether this applies to the selected claims.');

    for (const group of groups) {
      const key = group.theorems[0], check = db.register.evidence.get(key);
      const origin = db.origins.get(key), history = db.reassessments.get(key);
      add('## ' + group.label, group.interpretation, '**Limit** ' + group.limit,
        `**Group evidence** ${check.basis}. ${check.locator}`, check.scope);
      if (origin.passage) add('**Passage paraphrase** ' + origin.passage);
      if (origin.analysis !== check.scope) add('**Assessment** ' + origin.analysis);
      if (origin.supplement) add('**Further context** ' + cite(origin.supplement));
      if (history) {
        add('**Rival reading** ' + history.rival,
          '**Earlier discussion** ' + cite(history.old.source) + ' ' + history.old.locator);
        if (history.additional) add('**Additional context** ' + cite(history.additional));
        if (history.repair) add('**Related revision** ' + ref(history.repair));
      }
      if (origin.related.length) add('**Related comparisons** ' + refs(origin.related));

      for (const n of group.theorems.filter(n => selected.has(n))) {
        const row = byName.get(n), c = row.comparison, result = db.originByName.get(n);
        const record = db.limits.get(n) ?? db.implicit.get(n);
        const from = result.source || result.context;
        const dependencies = [...new Set([...row.signatureUses,...row.uses])].filter(x => byName.has(x));
        add('### ' + ref(n), row.doc,
          '**Theorem attribution** ' + link(tick(result.role),'docs/'+result.note) +
          (from ? (result.source ? ' · Attributed source · ' : ' · Context only · ') + cite(from) +
            ' · ' + origin.locator : ' · No source attribution.'),
          `**Explicit type** · Transitive Lean axioms ${tick(row.deps)}`, lean(row.explicitSig),
          link(tick(`${source}:${row.first}–${row.last}`),row.url.slice(3)),
          lean(lines.slice(row.first-1,row.last).join('\n')));
        if (dependencies.length) add('**Direct indexed references** ' + refs(dependencies));
        if (!record) {
          add('No dedicated comparison audit for this claim. Inspect the type, definitions and proof directly.');
          continue;
        }
        add(`**${link(c.kind,'docs/'+record.note)}** ${kinds.get(c.kind)} Carrier ${tick(c.carrier)}.`);
        if (c.subtypeCarrier) add('Inspect the admission condition on the subtype carrier.');
        for (const p of c.premises)
          add(`Proof argument ${p.position} ${tick(p.proposition)}. Occurs in the proof term ${p.occurs ? 'yes' : 'no'} (syntactic test only).`);
        if (record.term) add(`**Implicit commitment** ${record.kind} · ${ref(record.term)}`);
        add(record.analysis);
        if (record.test) add('**Variation** ' + record.test);
        if (record.refinements.length) add('**Refinements** ' + refs(record.refinements.map(r => r.name)));
        record.probes.forEach(test);
      }
    }

    for (const [id,f] of db.fidelity) {
      if (!selected.has(f.result) && !selected.has(f.repair)) continue;
      add('## ' + link('Source check','docs/SourceReview.md#review-'+id) + ' for ' + ref(f.result),
        (f.url ? link(f.work,f.url) : f.work) + ' · ' + f.basis + ' · ' + f.locator,
        f.finding, '**Rival reading** ' + f.rival);
      if (f.repair) add('**Related revision** ' + ref(f.repair));
    }
    for (const a of [...db.studies,...db.counters]) {
      const focus = a.proofs.filter(p => selected.has(p.name));
      if (!focus.length) continue;
      add('## ' + link(a.title,'docs/'+a.note), 'Linked claims ' + refs(focus.map(p => p.name)));
      for (const k of ['scenario','target','assumptions','rival','variation','transfer','limit'])
        if (a[k]) add('**' + k[0].toUpperCase() + k.slice(1) + '** ' + a[k]);
      for (const p of a.sources ?? a.passages)
        add(cite(p.key ?? p.source,p), '**Reading** ' + p.reading);
      add('**Tests of this case** Check which part of each claim the example exercises.');
      a.tests.forEach(test);
    }

    const background = topic.sources.filter(id => !cited.has(id));
    if (!single && background.length)
      add('## Additional module background', 'These entries carry no attribution to individual theorems.',
        ...background.map(id => '- ' + cite(id)));
    add('## Technical replay', 'From the project root, use the pinned Lean toolchain.'+
      (root ? '' : ' Local links are relative to that root.'));
    if (!suites.size) add('No comparison probes or case tests linked to this selection. Other clients may exist.');
    add('```sh\nlake build ' + mod + '\n' +
        [source,...suites].map(p => 'lake env lean -DautoImplicit=false -DwarningAsError=true ' + p).join('\n') +
        '\n```');
    if (single) add('To inspect this claim in isolation, use a separate Lean client after building the module.',
      lean(`import ${mod}\n\n#check @${name}\n#print axioms ${name}`));
    if(notes)add('## Reviewer notes',
      '- Scope, role, date, independence and conflicts …',
      '- Exact editions, passages and inaccessible evidence …',
      '- Interpretation of each primitive and a plausible rival …',
      '- Witness, weakened premise or failed converse and its effect …',
      '- Commands run, toolchain, results and untested obligations …',
      '- Required changes, dissent and outstanding questions …',
      '- Judgment and reasons for the stated scope …',
      'Preserve the full module fingerprint in any actual report. Obtain consent before recording identifying details.');
    return out.join('\n\n') + '\n';
  }
  return {db,packet};
}

export async function openRegister() {
  return (await reviewContext()).packet;
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const args = process.argv.slice(2);
  try {
    if (args.length === 1 && ['-h','--help'].includes(args[0])) console.log(usage);
    else {
      if (args.length !== 2 || !['--module','--claim'].includes(args[0])) throw Error(usage);
      const packet = await openRegister();
      process.stdout.write(packet(...args));
    }
  } catch (e) {
    console.error('Review packet failed. ' + e.message);
    process.exitCode = 1;
  }
}
