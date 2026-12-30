// Finite cross-check of the raven pilot. No Lean output is read here.
import assert from 'node:assert/strict'

// Column order agrees with Sample. Each pair of predicate values occurs once.
const kinds = [[true, true], [false, true], [false, false], [true, false]]
const material = ([a, b]) => !a || b
const key = flags => flags.map(Number).join('')
const sum = counts => counts.reduce((a, b) => a + b, 0)

// A truth function supplies a global rule on all presentations. In this
// four-category case its restriction suffices to realize every allowed pattern.
function profiles() {
  const weak = new Set()
  const full = new Set()
  for (let mask = 0; mask < 16; mask++) {
    const judge = ([a, b]) => Boolean(mask & (1 << (2 * Number(a) + Number(b))))
    if (!judge([true, true]) || judge([true, false])) continue
    const flags = key(kinds.map(judge))
    if (kinds.every(([a, b]) => judge([a, b]) === judge([!b, !a]))) weak.add(flags)
    if (kinds.every(x => kinds.every(y =>
      material(x) !== material(y) || judge(x) === judge(y)))) full.add(flags)
  }
  assert.deepEqual(weak, new Set(['1010', '1110']))
  assert.deepEqual(full, new Set(['1110']))
  return {weak, full}
}

function* rows(n, lower) {
  if (n === 0) {
    yield []
    return
  }
  for (const rest of rows(n - 1, lower)) {
    for (let i = lower; i <= 3; i++) yield [i, ...rest]
  }
}

// Compare posterior a/(a+b) with prior h/(h+k). Every event tested has
// positive mass. The largest cross product is bounded by 9 * 21.
function update(a, b, h, k) {
  assert.ok(a + b > 0 && h > 0 && k > 0)
  return Math.sign(a * (h + k) - h * (a + b))
}

export function censusRavens() {
  const {weak, full} = profiles()
  const groups = ['Neutral', 'Nonneutral', 'All'].map(label =>
    ({label, samples: 0, weak: 0, full: 0, only: 0}))
  let selected = 0
  let reversed = 0
  let whiteOnlyWitness = false
  let droppingRaven = false
  let droppingBlackShoe = false
  let alternative = false
  const misses = [...rows(4, 1)]
  for (const positives of rows(3, 0)) {
    const hit = [...positives, 0]
    const h = sum(hit)
    if (h === 0) continue
    for (const miss of misses) {
      const k = sum(miss)
      const effects = hit.map((a, i) => update(a, miss[i], h, k))
      for (const [i, effect] of effects.entries()) {
        assert.equal(effect, Math.sign(hit[i] * k - miss[i] * h))
      }
      const [blackRaven, blackShoe, whiteShoe, whiteRaven] = effects
      assert.equal(whiteRaven, -1)
      const pattern = key(effects.map(x => x > 0))
      const w = weak.has(pattern)
      const f = full.has(pattern)
      const only = pattern === '1000'
      assert.equal(w, blackRaven > 0 && whiteShoe > 0)
      assert.equal(f, w && blackShoe > 0)
      if (whiteShoe > 0 && !w) whiteOnlyWitness = true

      const neutral = update(hit[0], miss[0] + miss[3], h, k) === 0
      assert.equal(neutral, update(hit[1] + hit[2], miss[1] + miss[2], h, k) === 0)
      assert.equal(neutral && blackShoe === 0, whiteShoe === 0 && blackShoe === 0)
      if (neutral) {
        assert.equal(blackRaven, 1)
        assert.equal(whiteShoe + blackShoe, 0)
        assert.equal(only, blackShoe === 0)
        assert.ok(!f)
      }
      if (whiteShoe > 0 && blackShoe === 0) droppingRaven = true
      if (whiteShoe > 0 && neutral) droppingBlackShoe = true
      if (only && !neutral) alternative = true
      for (const group of [groups[neutral ? 0 : 1], groups[2]]) {
        group.samples++
        group.weak += Number(w)
        group.full += Number(f)
        group.only += Number(only)
      }

      // Select nonblack objects before testing for a nonraven. The evidence
      // column stays fixed. The prior uses only the two nonblack columns.
      if (hit[2] > 0) {
        selected++
        assert.equal(update(hit[2], miss[2], hit[2], miss[2] + miss[3]), 1)
        if (whiteShoe < 0) reversed++
      }
    }
  }
  assert.equal(groups[2].samples, (4 ** 3 - 1) * 3 ** 4)
  assert.equal(selected, 4 ** 2 * 3 * 3 ** 4)
  for (const g of groups.slice(0, 2)) assert.ok(g.weak > 0 && g.weak < g.samples)
  assert.ok(groups[2].full > 0 && groups[2].full < groups[2].weak && whiteOnlyWitness)
  assert.ok(groups[0].only > 0 && droppingRaven && droppingBlackShoe && alternative)
  assert.ok(reversed > 0)
  return [
    '## Ravens and joint confirmation',
    '',
    'The [raven study](RavenScope.md) uses four columns for black ravens, black shoes, white shoes and white ravens. Under H the first three counts range from 0 to 3 with positive sum and the last is zero. Each rival count ranges from 1 to 3.',
    '',
    'We compare posterior and prior by integer cross products and test the four verdicts against the admissible profiles from all 16 Boolean support functions. Two profiles pass the weak requirements and one passes the full requirements.',
    '',
    '| Raven status | Samples | Weak fit | Full fit | Only black ravens confirm |',
    '| --- | ---: | ---: | ---: | ---: |',
    ...groups.map(g => `| ${g.label} | ${g.samples} | ${g.weak} | ${g.full} | ${g.only} |`),
    '',
    `In all ${selected} samples where H remains possible after selecting a nonblack object, learning that it is a nonraven raises the probability of H. In ${reversed} of these, observing a white shoe without prior selection lowers it. Each count vector has unit weight. These frequencies describe the bounded search only.`,
    ''
  ].join('\n')
}
