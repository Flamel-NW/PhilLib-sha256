import PhilLib
import Lean.Elab.BuiltinCommand
import Lean.PrettyPrinter
import Lean.DocString
import Lean.Util.CollectAxioms
import Lean.Util.FoldConsts

/-!
Read the compiled API, including inferred arguments, before rendering any documentation.
The Node renderer handles metadata and output formats. It never infers entailment from text.
-/

open Lean

structure PremiseInfo where
  position : Nat
  proposition : String
  occurs : Bool
  deriving ToJson

structure RelationInfo where
  kind : String := ""
  carrier : String := ""
  terms : Array String := #[]
  premises : Array PremiseInfo := #[]
  subtypeCarrier : Bool := false
  deriving ToJson, Inhabited

structure ApiDecl where
  mod : String
  name : String
  category : String
  first : Nat
  last : Nat
  doc : String
  sig : String
  explicitSig : String
  deps : List String
  uses : Array String
  signatureUses : Array String
  comparison : RelationInfo
  deriving ToJson

/-- Retain the implicit carrier and each endpoint separately, inside the same telescope. -/
def relationInfo (type : Expr) (value : Option Expr) : MetaM RelationInfo :=
  Meta.forallTelescope type fun xs conclusion => do
    let some (.str ns kind) := conclusion.getAppFn.constName? | return {}
    unless ns == `PhilLib.Comparison do return {}
    -- Local satisfaction and coverage by a map are side conditions for comparisons.
    if #["joint", "jointOn", "omitOne", "CoversRegions"].contains kind then return {}
    let args := conclusion.getAppArgs
    let some carrier := args[0]? | throwError "Missing carrier on {kind}"
    let terms ← (args.extract 1 args.size).mapM fun arg => do
      return (← Meta.ppExpr arg).pretty 86
    -- Occurrence in the elaborated term is a syntactic check only.
    -- The carrier and its structure can impose further assumptions.
    let some proof := value | throwError "No proof body for {kind}"
    let body := (mkAppN proof xs).headBeta
    let mut premises := #[]
    for x in xs, i in [:xs.size] do
      let ty ← Meta.inferType x
      if ← Meta.isProp ty then
        premises := premises.push (⟨i + 1, (← Meta.ppExpr ty).pretty 96, body.containsFVar x.fvarId!⟩ : PremiseInfo)
    return ⟨kind, (← Meta.ppExpr carrier).pretty 96, terms, premises, carrier.isAppOf ``Subtype⟩

/-- Skip recursors, projections and equation lemmas sharing a declaration location. -/
def declaredName? (raw : String) : Option (String × String) := do
  let words := raw.trimAscii.toString.splitOn " " |>.filter (· != "")
  let words := if raw.trimAsciiStart.startsWith "@[" then
    words.dropWhile (fun w => !w.endsWith "]") |>.drop 1 else words
  let words := words.dropWhile (· == "noncomputable")
  let kind :: name :: _ := words | none
  guard (["theorem", "lemma", "def", "abbrev", "inductive", "structure", "class"].contains kind)
  return (kind, name)

def inspectModule (env : Environment) (mod : Name) (data : ModuleData) :
    MetaM (Array ApiDecl) := do
  let path := mod.toString.replace "." "/" ++ ".lean"
  let lines := (← IO.FS.readFile path).replace "\r\n" "\n" |>.splitOn "\n" |>.toArray
  let mut rows := #[]
  for c in data.constants do
    unless !c.name.isInternal && (`PhilLib).isPrefixOf c.name do continue
    let some r ← findDeclarationRanges? c.name | continue
    let first := r.selectionRange.pos.line
    let some raw := lines[first-1]? | continue
    let some (category, shortName) := declaredName? raw | continue
    unless c.name.toString.endsWith ("." ++ shortName) do continue
    let doc := (← findDocString? env c.name).getD "" |>.trimAscii.toString
    if c.isTheorem && doc.isEmpty then throwError "Missing docstring for {c.name}"
    let sig := (← PrettyPrinter.ppSignature c.name).fmt.pretty 96
    let explicitSig ← withOptions (fun o => o.setBool `pp.explicit true |>.setBool `pp.fullNames true
        |>.setBool `pp.proofs true) do
      return (← PrettyPrinter.ppSignature c.name).fmt.pretty 112
    let deps := (← collectAxioms c.name).toList.map (·.toString)
    -- References in the type help trace model parameters invisible in the proof body.
    let signatureUses := c.type.getUsedConstants.filter (fun n => (`PhilLib).isPrefixOf n) |>.map (·.toString)
    let uses := match c.value? (allowOpaque := true) with
      | some v => v.getUsedConstants.filter (fun n => (`PhilLib).isPrefixOf n) |>.map (·.toString)
      | none => #[]
    let info ← if c.isTheorem && ![`PhilLib.Logic.Comparison, `PhilLib.Logic.Background,
        `PhilLib.Logic.MinimalConflict].contains mod then relationInfo c.type (c.value? (allowOpaque := true)) else pure {}
    rows := rows.push (⟨mod.toString, c.name.toString, category, first, r.range.endPos.line,
      doc, sig, explicitSig, deps, uses, signatureUses, info⟩ : ApiDecl)
  for raw in lines, i in [:lines.size] do
    if let some (_, shortName) := declaredName? raw then
      unless (rows.filter (·.first == i + 1)).size == 1 do
        throwError "Unindexed or ambiguous declaration {shortName} in {path} line {i+1}. Run lake build first."
  return rows

-- Export the very constraints verified by Comparison.matrix_iff. The four
-- columns must follow the same verdict order in the offline client.
open PhilLib.Comparison in
private def matrixProfiles : Json :=
  let kinds : List (String × BinaryClaim) :=
    [("Strict",.Strict), ("Equivalent",.Equivalent), ("Conflict",.Conflict),
     ("Independent",.Independent), ("Implies",.Implies), ("Separates",.Separates),
     ("Compatible",.Compatible), ("Incomparable",.Incomparable)]
  let order : List VerdictPair := [.both,.firstOnly,.secondOnly,.neither]
  let mark := fun (v : Option Bool) =>
    match v with
    | some true => '+'
    | some false => '-'
    | none => '?'
  Json.mkObj (kinds.map fun (key,k) => (key,toJson (String.ofList (order.map (mark ∘ constraintAt k)))))

set_option maxHeartbeats 50000000 in
run_meta do
  let env ← getEnv
  for file in ← System.FilePath.walkDir "PhilLib" do
    if file.extension == some "lean" then
      let name := (String.intercalate "." (file.withExtension "").components).toName
      unless env.header.moduleNames.contains name do
        throwError "PhilLib.lean does not import {name}"
  let mut rows := #[]
  let mut imports := []
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless (`PhilLib).isPrefixOf mod do continue
    let direct := data.imports.map fun i => i.module.toString
    imports := (mod.toString, toJson direct) :: imports
    rows := rows ++ (← inspectModule env mod data)
  rows := rows.qsort fun a b => a.name < b.name
  IO.FS.createDirAll ".lake"
  IO.FS.writeFile ".lake/phillib-api.json" (toJson rows).compress
  IO.FS.writeFile ".lake/phillib-imports.json" (Json.mkObj imports).compress
  IO.FS.writeFile ".lake/phillib-profiles.json" matrixProfiles.compress
  logInfo m!"Extracted {rows.size} public declarations."
  let rendered ← IO.Process.output { cmd := "node", args := #["scripts/BuildDocs.mjs"] }
  unless rendered.exitCode == 0 do
    throwError "Documentation build failed. {rendered.stderr}"
  IO.println rendered.stdout.trimAscii.toString
