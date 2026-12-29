import PhilLib
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
Check transitive axiom dependencies by module, including private declarations and other namespaces.
The audit covers imported library declarations without requiring a curated list of theorems.
-/

open Lean in
run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut count : Nat := 0
  let mut modules : Nat := 0
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless (`PhilLib).isPrefixOf mod do continue
    modules := modules + 1
    for n in data.constNames do
      count := count + 1
      let deps ← collectAxioms n
      for ax in deps do
        unless allowed.contains ax do
          throwError "{mod} / {n} depends on an unsupported axiom {ax}"
  if count == 0 then throwError "No PhilLib declarations found"
  logInfo m!"Axiom audit passed for {modules} modules and {count} declarations, including generated declarations."
