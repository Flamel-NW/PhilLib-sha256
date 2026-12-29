import PhilLib
import Lean.Elab.BuiltinCommand
import Lean.PrettyPrinter
import Lean.DocString
import Lean.Util.CollectAxioms

/-! Run lake env lean scripts/Index.lean from the project root to index compiled theorems. -/

open Lean

/-- Classify by the actual conclusion, after opening binders. The name or
English summary of a theorem never determines its logical direction. -/
def relationKind (name : Name) : MetaM (Option String) := do
  let type := (← getConstInfo name).type
  Meta.forallTelescope type fun _ conclusion => do
    let some (.str ns kind) := conclusion.getAppFn.constName? | return none
    unless ns == `PhilLib.Comparison do return none
    return some kind

def relationGlossary : List (String × String) := [
  ("Strict", "P implies Q, P is realizable, and some Q fails P."),
  ("Equivalent", "P and Q agree on every admissible model."),
  ("Conflict", "P and Q are separately realizable but have no joint model."),
  ("Trilemma", "Every pair has a model, but all three positions together have none."),
  ("Independent", "All four truth-value combinations occur."),
  ("Incomparable", "Each direction of implication has a countermodel."),
  ("Separates", "Some model satisfies P and fails Q."),
  ("Implies", "P implies Q. This alone leaves the converse open."),
  ("Compatible", "At least one model satisfies both positions."),
  ("Reversal", "Two preference relations give opposite verdicts on one pair.")
]

structure Entry where
  kind : String
  area : String
  name : String
  doc : String
  sig : String
  proof : String
  url : String
  deps : String
  deriving ToJson

def writeComparisons (rows : Array Entry) : IO Unit := do
  let rows := rows.qsort (fun a b => a.name < b.name)
  let mut md := "# Theory comparisons\n\n"
  md := md ++ s!"{rows.size} checked results. [Open the offline explorer](Explorer.html) after downloading the repository. [See all theorems](Theorems.md).\n\n"
  md := md ++ "These entries have a comparison predicate as their conclusion. Open each proof to check the carrier, extra hypotheses, and direction. A ranking reversal is weaker than inconsistency.\n\n"
  let mut body := ""
  for (kind, meaning) in relationGlossary do
    let selected := rows.filter (·.kind == kind)
    if selected.isEmpty then continue
    md := md ++ s!"- [{kind}](#{kind.toLower}) ({selected.size})\n"
    body := body ++ s!"\n## {kind}\n\n{meaning}\n"
    for row in selected do
      body := body ++ s!"\n### [`{row.name}`]({row.url})\n\n{row.doc}\n\n```lean\n{row.sig}\n```\n"
  IO.FS.writeFile "docs/Comparisons.md" (md ++ body)
  let template := (← IO.FS.readFile "scripts/Explorer.html").replace "\r\n" "\n"
  let payload := Json.mkObj [("rows", toJson rows), ("glossary", toJson relationGlossary)]
  let safe := payload.compress.replace "<" "\\u003c"
  IO.FS.writeFile "docs/Explorer.html" (template.replace "__PHILLIB_DATA__" safe)
  IO.println s!"Indexed {rows.size} checked comparisons."

set_option maxHeartbeats 12000000 in
run_meta do
  let env ← getEnv
  -- Check that the umbrella import includes all source modules.
  for file in ← System.FilePath.walkDir "PhilLib" do
    if file.extension == some "lean" then
      let name := (String.intercalate "." (file.withExtension "").components).toName
      unless env.header.moduleNames.contains name do
        throwError "PhilLib.lean does not import {name}"
  let mut text := ""
  let mut total : Nat := 0
  let mut toc := ""
  let mut sources : Array (String × String) := #[]
  let mut comparisons : Array Entry := #[]
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless (`PhilLib).isPrefixOf mod && mod != `PhilLib do continue
    let path := mod.toString.replace "." "/" ++ ".lean"
    let lines := (← IO.FS.readFile path).replace "\r\n" "\n" |>.splitOn "\n" |>.toArray
    let mut decls : Array (Nat × Nat × Name) := #[]
    for c in data.constants do
      unless c.isTheorem && !c.name.isInternal do continue
      let some r ← findDeclarationRanges? c.name | continue
      let line := r.selectionRange.pos.line
      let some raw := lines[line-1]? | continue
      let .str _ shortName := c.name | continue
      unless (raw.contains "theorem " || raw.contains "lemma ") && raw.contains shortName do continue
      decls := decls.push (line, r.range.endPos.line, c.name)
    if decls.isEmpty then throwError "Module {mod} has no indexable theorems"
    for raw in lines, i in [:lines.size] do
      let t := raw.trimAsciiStart
      if t.startsWith "theorem " || t.startsWith "lemma " ||
          (t.startsWith "@[" && (raw.contains "] theorem " || raw.contains "] lemma ")) then
        unless decls.any (·.1 == i + 1) do
          throwError "Unindexed declaration at {path} line {i+1}. Run lake build before indexing."
    let mut body := s!"\n## {mod}\n\n[Module source](../{path}) · {decls.size} theorems\n"
    for (line, last, name) in decls.qsort (fun a b => a.1 < b.1) do
      let sig := (← PrettyPrinter.ppSignature name).fmt.pretty 96
      let desc := (← findDocString? env name).getD ""
      if desc.isEmpty then throwError "Missing docstring for {name}"
      let axs := (← collectAxioms name).toList.map (·.toString)
      let deps := if axs.isEmpty then "none" else String.intercalate ", " axs
      if mod != `PhilLib.Logic.Comparison then
        if let some kind ← relationKind name then
          unless relationGlossary.any (·.1 == kind) do
            throwError "Missing comparison glossary entry for {kind}"
          let area := mod.toString.splitOn "." |>.drop 1 |>.headD "General"
          let proof := String.intercalate "\n" (lines.extract (line-1) last).toList
          comparisons := comparisons.push ⟨kind, area, name.toString, desc.trimAscii.toString,
            sig, proof, s!"../{path}#L{line}", deps⟩
      body := body ++ s!"\n### [`{name}`](../{path}#L{line})\n\n"
      body := body ++ desc.trimAscii.toString ++ "\n\n"
      body := body ++ s!"```lean\n{sig}\n```\n\n**Axiom dependencies**  {deps}\n"
      total := total + 1
    sources := sources.push (mod.toString, body)
  for (name, body) in sources.qsort (fun a b => a.1 < b.1) do
    toc := toc ++ s!"- [{name}](#{name.toLower.replace "." ""})\n"
    text := text ++ body
  let intro := s!"# PhilLib theorem index\n\n{total} named theorems. Signatures and transitive axiom dependencies come from Lean. Select a theorem name to view its proof.\n\n"
  IO.FS.createDirAll "docs"
  if comparisons.isEmpty then throwError "No typed comparisons found"
  writeComparisons comparisons
  IO.FS.writeFile "docs/Theorems.md" (intro ++ toc ++ text)
  logInfo m!"Indexed {total} theorems."
