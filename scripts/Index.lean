import PhilLib
import Lean.Elab.BuiltinCommand
import Lean.PrettyPrinter
import Lean.DocString
import Lean.Util.CollectAxioms

/-! Run lake env lean scripts/Index.lean from the project root to index compiled theorems. -/

open Lean

set_option maxHeartbeats 4000000 in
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
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless (`PhilLib).isPrefixOf mod && mod != `PhilLib do continue
    let path := mod.toString.replace "." "/" ++ ".lean"
    let lines := (← IO.FS.readFile path).splitOn "\n" |>.toArray
    let mut decls : Array (Nat × Name) := #[]
    for c in data.constants do
      unless c.isTheorem && !c.name.isInternal do continue
      let some r ← findDeclarationRanges? c.name | continue
      let line := r.selectionRange.pos.line
      let some raw := lines[line-1]? | continue
      let .str _ shortName := c.name | continue
      unless (raw.contains "theorem " || raw.contains "lemma ") && raw.contains shortName do continue
      decls := decls.push (line, c.name)
    if decls.isEmpty then throwError "Module {mod} has no indexable theorems"
    let mut body := s!"\n## {mod}\n\n[Module source](../{path}) · {decls.size} theorems\n"
    for (line, name) in decls.qsort (fun a b => a.1 < b.1) do
      let sig := (← PrettyPrinter.ppSignature name).fmt.pretty 96
      let desc := (← findDocString? env name).getD ""
      if desc.isEmpty then throwError "Missing docstring for {name}"
      let axs := (← collectAxioms name).toList.map (·.toString)
      let deps := if axs.isEmpty then "none" else String.intercalate ", " axs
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
  IO.FS.writeFile "docs/Theorems.md" (intro ++ toc ++ text)
  logInfo m!"Indexed {total} theorems."
