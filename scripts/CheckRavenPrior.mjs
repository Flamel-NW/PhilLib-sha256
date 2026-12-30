// Read-only cross-check of the two-position models in the literature review.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'

const kinds = [0, 1, 2, 3] // A, B, C, D
const sum = xs => xs.reduce((a, b) => a + b, 0)
const compare = ([a, b], [c, d]) => Math.sign(a * d - c * b)
const canMirror = ([d, e, f, g]) => d + e + f <= g

// The first position is the row. Place H on the diagonal. When symmetry is
// unavailable, realize all first-position D observations with a second D.
function realize(yes, no) {
  const [a, b, c] = yes
  const [d, e, f, g] = no
  const w = [[a, 0, 0, d], [0, b, 0, e], [0, 0, c, f],
    canMirror(no) ? [d, e, f, g - d - e - f] : [0, 0, 0, g]]
  assert.ok(w.flat().every(n => Number.isSafeInteger(n) && n >= 0))
  assert.equal(kinds.every(i => kinds.every(j => w[i][j] === w[j][i])), canMirror(no))
  return w
}

function inspect(w, yes, no) {
  const hit = w.map((row, i) => sum(row.filter((_, j) => i !== 3 && j !== 3)))
  const total = w.map(sum)
  assert.deepEqual(hit, [...yes, 0])
  assert.deepEqual(total.map((n, i) => n - hit[i]), no)
  const posterior = xs => [sum(xs.map(i => hit[i])), sum(xs.map(i => total[i]))]
  const prior = posterior(kinds)
  const selected = posterior([2, 3])
  const final = posterior([2])
  const signs = kinds.map(i => ['−', '0', '+'][1 + compare(posterior([i]), prior)])
  assert.equal(signs.pop(), '−')
  const neutral = compare(posterior([0, 3]), prior) === 0
  const weak = signs[0] === '+' && signs[2] === '+'
  const full = weak && signs[1] === '+'
  if (hit[2]) assert.equal(compare(final, selected), 1)
  return {signs, neutral, weak, full, path: [prior, selected, final]}
}

function rows(file, pattern) {
  const lines = readFileSync(new URL('../docs/' + file, import.meta.url), 'utf8').split(/\r?\n/)
  const data = lines.filter(line => pattern.test(line))
  assert.equal(data.length, 6)
  return data.map(line => line.split('|').slice(1, -1).map(s => s.trim()))
}

const guide = rows('RavenScope.md', /^\| \(\d+,/)
const review = rows('ResearchChecks.md', /^\| \d+,/)
const label = flag => flag ? 'Yes' : 'No'
for (const [i, [original, symmetric, signs, neutral]] of review.entries()) {
  for (const [triple, g] of [[original, 1], [symmetric, 3]]) {
    const yes = triple.split(',').map(Number)
    const no = [1, 1, 1, g]
    assert.equal(sum(yes), 12)
    assert.equal(canMirror(no), g === 3)
    const p = inspect(realize(yes, no), yes, no)
    assert.deepEqual([p.signs.join(' '), label(p.neutral)], [signs, neutral])
    assert.deepEqual(['(' + original.replaceAll(',', ', ') + ')', ...p.signs,
      label(p.neutral), label(p.weak), label(p.full)], guide[i])
    if (i === 3) {
      const expected = g === 1 ? [[3, 4], [1, 2], [2, 3]] : [[2, 3], [1, 5], [1, 2]]
      p.path.forEach((fraction, j) => assert.equal(compare(fraction, expected[j]), 0))
      assert.equal(compare(p.path[2], p.path[0]), -1)
    }
  }
}

function* tuples(n, min) {
  if (n === 0) yield []
  else for (const tail of tuples(n - 1, min)) {
    for (let x = min; x <= 3; x++) yield [x, ...tail]
  }
}

const all = [0, 0, 0]
const mirrored = [0, 0, 0]
const rivals = [...tuples(4, 1)]
assert.deepEqual(rivals.filter(canMirror), [[1, 1, 1, 3]])
for (const no of rivals) {
  for (const yes of tuples(3, 0)) {
    if (!sum(yes)) continue
    const p = inspect(realize(yes, no), yes, no)
    for (const counts of canMirror(no) ? [all, mirrored] : [all]) {
      counts[0]++
      counts[1] += Number(p.weak)
      counts[2] += Number(p.full)
    }
  }
  // Reuse each positive tuple as weights for a single independent draw.
  const w = no.map(x => no.map(y => x * y))
  const yes = no.slice(0, 3).map(x => x * (sum(no) - no[3]))
  const miss = no.map((x, i) => x * (i === 3 ? sum(no) : no[3]))
  const p = inspect(w, yes, miss)
  assert.ok(p.full && !p.neutral)
}
assert.deepEqual(all, [5103, 1459, 429])
assert.deepEqual(mirrored, [63, 30, 18])
console.log('Verified 6 witness pairs, both reversal paths, 5103 tables, 63 symmetric lifts (30 weak, 18 full) and 81 IID examples.')
