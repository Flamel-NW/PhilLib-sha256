# Existence, essence, constitution and qualities

The five modules use different comparison classes. A countermodel refutes a proposed implication only within the specified class. The [regression examples](../PhilLibTest/MetaphysP2.lean) exercise these restrictions directly.

## Which bearer is required?

[Dependence](../PhilLib/Metaphysics/Dependence.lean) uses the common outer domain of `Quantified.Domain`. Let `E w x` mean that `x` exists at `w`. In the terminology of [Ontological Dependence, §§2.1 and 3](https://plato.stanford.edu/entries/dependence-ontological/), the rigid requirement EDR is `∀ w, E w x → E w y`. The generic requirement EDG allows the witness to vary within the scope of necessity.

| Reading | Requirement when `x` exists |
| --- | --- |
| `Rigid x y` | The specified `y` exists. |
| `Generic x F` | Some existing individual fills role `F` in this world. |
| `Uniform x F` | One individual exists and fills `F` across all relevant worlds. |
| `FixedMember x K` | Some member of the fixed class `K` is rigidly required. |

`fixed_iff` relates the last two readings for a fixed class and a possible subject. Without possibility, an empty class blocks `FixedMember` even though the uniform conditional can hold vacuously. In `alternating` the subject is always present, yet each world supplies a different sole bearer. The reverse complication occurs in `role_loss` when a fixed individual remains present but loses eligibility.

Rigid necessitation is reflexive and transitive. The asymmetric version EDA requires a world with the requisite but no dependent. Neither reading encodes explanation or grounding.

## What does necessity tell us about essence?

[Essence](../PhilLib/Metaphysics/Essence.lean) distinguishes property labels from their extensions. For an existence-entailing predication, `categorical_iff` decomposes unconditional necessity into conditional necessity and necessary existence. See [Essential vs. Accidental Properties, §1.1](https://plato.stanford.edu/entries/essential-accidental/).

`analysis_iff` assumes every essential property is conditionally necessary and each subject has at least one essential property. Under these assumptions the modal analysis is equivalent to invariance under coextension at worlds containing the subject. To see the converse, choose one essential property. A conditionally necessary property agrees with it throughout the subject's existence. Invariance then transfers the verdict. `empty_separates` shows why the initial property matters.

[Fine (1994), pp. 4–5](https://doi.org/10.2307/2214160) considers Socrates and his singleton. `singleton_objection` combines the singleton's availability whenever Socrates exists, membership when both exist, and the judgment that membership is inessential to Socrates. This defeats the sufficiency direction of the modal analysis. Inessentiality enters as a philosophical premise.

In `pair u v`, `u` enables unconditional singleton availability and `v` makes membership essential. Essential containment is held fixed.

| `u` | `v` | Modal analysis | Singleton available whenever Socrates exists | Inessential membership |
| --- | --- | --- | --- | --- |
| true | true | yes | yes | no |
| false | false | yes | no | yes |
| true | false | no | yes | yes |

These witnesses establish the pairwise compatibility in `singleton_trilemma`. No unrestricted set formation principle is imposed. The two property labels encode the two perspectives on membership.

## When do the statue and its clay diverge?

[Constitution](../PhilLib/Metaphysics/Constitution.lean) keeps constitution primitive. `AtIssue` requires an actual instance and a shared nonempty material profile now. Both designators are rigid. A stage is `none` when its bearer is absent. The profile type can record spatial occupancy and constituent matter.

Within that background, numerical identity strictly implies agreement at all times in all modeled worlds. This in turn strictly implies agreement throughout actual history. Identical profiles can leave numerical identity unsettled. By `historical_iff`, identifying objects by actual histories is equivalent to `Identity.PII` on actual stage tests.

The temporal case needs one actual time at which the clay exists without the statue. The modal case in `gibbard` allows the two actual histories to coincide. Crushing is possible with surviving clay and excludes the statue in every designated crushing outcome. This defeats identity even with complete actual agreement. See [Material Constitution, §§1 and 3](https://plato.stanford.edu/entries/material-constitution/). The indices carry no chronology, and the argument leaves counterpart semantics open.

## Does fusion cover every instant?

[Persistence](../PhilLib/Metaphysics/Persistence.lean) uses the atemporal variant in [Sider (1997), author PDF pp. 9–10](https://tedsider.org/papers/4d.pdf). An instantaneous slice is a part confined to a time that overlaps each part present then. Under `Background` the subject persists at two times and each part has a nonempty lifespan contained in that of its whole.

Complete slicing entails fusion by overlap. In `incomplete_fusion` only the first instant has an attached part. Every object overlapping the subject overlaps this part even though the subject continues at the second instant. This countermodel uses a weak partial order without supplementation. `sliced_iff` recovers the converse if each occupied time has some part confined to it. Such a part must overlap a slice, and the common subpart forces a match in time.

`AllPartsPresent` is a strong whole-presence condition on a fixed atemporal inventory. `Unsliced` excludes instantaneous slices while leaving longer temporal parts open. [Temporal Parts, §2](https://plato.stanford.edu/entries/temporal-parts/) discusses the competing accounts of persistence and the difficulty of expressing endurance in these terms.

## Which qualities make two bundles identical?

[Qualities](../PhilLib/Metaphysics/Qualities.lean) separates the incidence of qualities from exact resemblance. `Particular` gives each quality at most one actual bearer. `UniqueQuality` identifies exactly resembling qualities. `Shared` requires an actual common quality of distinct objects. A commitment to universals alone need not imply actual multiple instantiation. See [Properties, §1.6](https://plato.stanford.edu/entries/properties/).

The model assumes exact resemblance is an equivalence relation, as discussed in [Tropes, §§3.1–3.2](https://plato.stanford.edu/entries/tropes/). `classes` uses Lean's quotient to replace qualities with exact resemblance classes. `common_iff` proves that a common kind becomes literal sharing at the class level. `pii_iff` identifies qualitative PII with bundle extensionality on that quotient.

In `replicas` each bearer owns a different trope. The bundles differ but their class inventories coincide. `bundle_iff` shows that one representative per kind restores equivalence between numerical bundle individuation and qualitative PII. These are tests of individuation given a membership relation. The source of compresence and unity remains open.
