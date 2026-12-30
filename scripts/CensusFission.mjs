// Exhaustive finite check independent of the Lean definitions and proof terms.
import assert from 'node:assert/strict';

// In a restricted growth string each new label is the least unused integer.
// This chooses one representative for each partition of the labeled stages.
function partitions(n) {
  const result = [];
  function extend(prefix, next) {
    if (prefix.length === n) {
      result.push(prefix);
      return;
    }
    for (let label = 0; label <= next; label++)
      extend([...prefix, label], Math.max(next, label + 1));
  }
  extend([], 0);
  return result;
}

function inspect(dates, expectedPartitions, crossed = false) {
  const ids = dates.map((_, i) => i);
  const pairs = ids.flatMap(i => ids.filter(j => dates[i] < dates[j]).map(j => [i, j]));
  const all = partitions(ids.length);
  assert.equal(all.length, expectedPartitions);
  const single = all.filter(p => ids.every(i => ids.every(j =>
    i === j || dates[i] !== dates[j] || p[i] !== p[j])));
  const respects = (p, edges) => edges.every(([i, j]) => p[i] === p[j]);
  const local = graph => ids.every(i => {
    const outgoing = ids.filter(j => graph[i][j]).map(j => dates[j]);
    const incoming = ids.filter(j => graph[j][i]).map(j => dates[j]);
    return new Set(outgoing).size === outgoing.length && new Set(incoming).size === incoming.length;
  });
  const rows = ['Forward', 'Adjacent'].map(scope => ({
    scope, total: 0, direct: 0, chains: 0, fits: 0, exact: 0
  }));
  const diagram = [[0, 1], [2, 1], [2, 3], [4, 3]];
  let deletions = 0;
  let smallerExample = false;
  for (let mask = 0; mask < 2 ** pairs.length; mask++) {
    const edges = pairs.filter((_, i) => mask & (1 << i));
    const graph = ids.map(() => ids.map(() => false));
    for (const [i, j] of edges) graph[i][j] = true;
    const reach = graph.map(row => row.slice());
    // Positive-length directed reachability, with no reflexive edges added.
    for (const k of ids) for (const i of ids) for (const j of ids)
      reach[i][j] ||= reach[i][k] && reach[k][j];
    const direct = local(graph);
    const chains = local(reach);
    const adjacent = edges.every(([i, j]) => dates[j] === dates[i] + 1);
    const fits = single.some(p => respects(p, edges));
    const exact = single.some(p => pairs.every(([i, j]) => reach[i][j] === (p[i] === p[j])));
    assert.equal(fits, single.some(p => pairs.every(([i, j]) => !reach[i][j] || p[i] === p[j])));
    assert.ok(!exact || fits);
    assert.ok(!fits || chains);
    assert.ok(!chains || direct);
    if (adjacent) {
      assert.equal(direct, exact);
      assert.equal(fits, exact);
    }
    for (const row of adjacent ? rows : rows.slice(0, 1)) {
      row.total++;
      row.direct += Number(direct);
      row.chains += Number(chains);
      row.fits += Number(fits);
      row.exact += Number(exact);
    }
    if (crossed && edges.length === diagram.length && diagram.every(([i, j]) => graph[i][j])) {
      assert.ok(!adjacent && chains && !fits);
      // Single is fixed. Each deletion has a two-label witness falsifying the omitted edge.
      for (const [k, [i, j]] of diagram.entries()) {
        const others = diagram.filter((_, t) => t !== k);
        assert.ok(single.some(p => p.every(x => x < 2) && respects(p, others) && p[i] !== p[j]));
        deletions++;
      }
    }
    if (!crossed && edges.length === 3 && graph[0][1] && graph[0][3] && graph[2][3]) {
      assert.ok(!adjacent && chains && !fits);
      assert.equal(dates[1], dates[2]);
      smallerExample = true;
    }
  }
  assert.equal(deletions, crossed ? diagram.length : 0);
  assert.equal(smallerExample, !crossed);
  assert.equal(rows[0].total, 2 ** pairs.length);
  assert.equal(rows[1].total, 2 ** pairs.filter(([i, j]) => dates[j] === dates[i] + 1).length);
  return {rows, dates: dates.join(','), partitions: all.length, deletions};
}

export function censusFission() {
  const results = [inspect([0, 2, 1, 4, 0], 52, true), inspect([0, 1, 1, 2], 15)];
  return [
    '## Personal identity and fission',
    '',
    'For each date vector, enumerate every subset of the strictly forward links on labeled stages. ' +
      'Search all ' + results.map(r => r.partitions).join(' and ') + ' stage partitions, respectively, ' +
      'retaining only assignments with at most one stage per person per date. ' +
      'Compute positive-length reachability C⁺ from the link matrix C. Adjacent rows are subsets of the forward rows.',
    '',
    '| Dates | Links allowed | Graphs | Local(C) | Local(C⁺) | Fits(C) | Exact(C⁺) |',
    '| --- | --- | ---: | ---: | ---: | ---: | ---: |',
    ...results.flatMap(r => r.rows.map(row =>
      '| ' + [r.dates, row.scope, row.total, row.direct, row.chains, row.fits, row.exact].join(' | ') + ' |')),
    '',
    'In the [crossed diagram](FissionScope.md), both local bans hold on C⁺ but no labeling fits. ' +
      'Each of the ' + results[0].deletions + ' single-edge deletions admits two labels separating the omitted endpoints. ' +
      'The second vector yields the [minimum four-stage counterexample](FissionScope.md#how-many-stages-are-necessary). ' +
      'The links 1 ← 0 → 3 ← 2 force coeval stages 1 and 2 to share a label despite both local bans on C⁺.',
    '',
    'Counts concern only these date vectors and count each graph once regardless of the number of labelings.',
    ''
  ].join('\n');
}
