# Finite checks for the four research cases

[Case guide](Pilots.md) · [Review register](Audit.md) · [Reproduction](../CONTRIBUTING.md#reproduce-a-private-snapshot)

These tables are computed by four Node programs that implement small models separately from Lean. They check selected implications against direct searches and help locate counterexamples. Counts describe labeled inputs in the stated ranges. They provide no sampling estimates, philosophical endorsement or independent human validation.

## Knowledge and belief

For each labeled world set evaluate D, T, 4, 5 and the three interaction schemas on all subsets of worlds. Keep KD45 belief relations fixed while varying S4 knowledge. Count a bridged S4 expansion once per pair (B, K). The last two columns count belief relations admitting a bridged non-S5 expansion or all four bridge combinations under S5, respectively.

| Worlds | Relations | KD45 | Bridged S4 pairs | S4 separates | Independent bridges |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 2 | 1 | 1 | 0 | 0 |
| 2 | 16 | 4 | 6 | 2 | 0 |
| 3 | 512 | 17 | 44 | 12 | 9 |

Each KD45 relation yielded one bridged S5 expansion. Its box can see beyond the current world and belief successors exactly in the nonfactive cases. This is a finite check of the obstruction. [The proof by induction on formulas](BeliefScope.md) covers unbounded modal depth.

## Ravens and joint confirmation

The [raven study](RavenScope.md) uses four columns for black ravens, black shoes, white shoes and white ravens. Under H the first three counts range from 0 to 3 with positive sum and the last is zero. Each rival count ranges from 1 to 3.

We compare posterior and prior by integer cross products and test the four verdicts against the admissible profiles from all 16 Boolean support functions. Two profiles pass the weak requirements and one passes the full requirements.

| Raven status | Samples | Weak fit | Full fit | Only black ravens confirm |
| --- | ---: | ---: | ---: | ---: |
| Neutral | 288 | 125 | 0 | 38 |
| Nonneutral | 4815 | 1334 | 429 | 490 |
| All | 5103 | 1459 | 429 | 528 |

In all 3888 samples where H remains possible after selecting a nonblack object, learning that it is a nonraven raises the probability of H. In 673 of these, observing a white shoe without prior selection lowers it. Each count vector has unit weight. These frequencies describe the bounded search only.

## Personal identity and fission

For each date vector, enumerate every subset of the strictly forward links on labeled stages. Search all 52 and 15 stage partitions, respectively, retaining only assignments with at most one stage per person per date. Compute positive-length reachability C⁺ from the link matrix C. Adjacent rows are subsets of the forward rows.

| Dates | Links allowed | Graphs | Local(C) | Local(C⁺) | Fits(C) | Exact(C⁺) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 0,2,1,4,0 | Forward | 512 | 216 | 152 | 150 | 64 |
| 0,2,1,4,0 | Adjacent | 8 | 6 | 6 | 6 | 6 |
| 0,1,1,2 | Forward | 32 | 18 | 18 | 16 | 12 |
| 0,1,1,2 | Adjacent | 16 | 9 | 9 | 9 | 9 |

In the [crossed diagram](FissionScope.md), both local bans hold on C⁺ but no labeling fits. Each of the 4 single-edge deletions admits two labels separating the omitted endpoints. The second vector yields the [minimum four-stage counterexample](FissionScope.md#how-many-stages-are-necessary). The links 1 ← 0 → 3 ← 2 force coeval stages 1 and 2 to share a label despite both local bans on C⁺.

Counts concern only these date vectors and count each graph once regardless of the number of labelings.

## Rights and unanimity

Each person submits one of six strict rankings. At each of the 36 ordered profiles, filter all 512 binary relations by the [two protected pairs and unanimity](RightsScope.md). For each of the 630 unordered pairs of distinct profiles, search for two outputs that preserve each social verdict whenever both individual votes on that pair are unchanged.

| Output criterion | Relations before demands | Feasible profiles | Two-profile domains without IIA | With IIA |
| --- | ---: | ---: | ---: | ---: |
| Strict ranking | 6 | 34 | 561 | 553 |
| Undominated choice on every menu | 25 | 34 | 561 | 561 |
| Asymmetry | 27 | 36 | 630 | 630 |

The search for outputs uses the original demands directly. Each result is checked against the chain and coherence conditions. Larger domains are covered by the Lean proofs, outside this enumeration.

## Reproduction details

Run `node scripts/BuildDocs.mjs --check` after extraction. Review the [frame](../scripts/CensusBelief.mjs), [count table](../scripts/CensusRavens.mjs), [stage graph](../scripts/CensusFission.mjs) and [social relation](../scripts/CensusRights.mjs) implementations. Each enumeration is deterministic. The general results are the Lean statements linked by the case guides.
