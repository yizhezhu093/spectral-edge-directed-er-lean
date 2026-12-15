import Lean
import ArticleAudit
import Solution
import VerifiedAudit

/-!
Run from the supplied lean/ directory, after lake build.
This is a read-only check of the imported environment, not a proof input.
Inspect the actual theorem bodies, including private helpers in project modules.
External modules were built before this project and cannot use its theorems.
-/

open Lean

private def projectClosure (env : Environment) (project : NameSet)
    (root : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo := #[root]
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    if let some ci := env.find? n then
      for k in ci.getUsedConstantsAsSet do
        if project.contains k && !seen.contains k then todo := todo.push k
  return seen

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let mut project : NameSet := {}
  let mut modules : Nat := 0
  let mut thms : Nat := 0
  let mut decls : Nat := 0
  let mut axioms : NameSet := {}
  for m in env.header.moduleNames, md in env.header.moduleData do
    unless (← System.FilePath.pathExists ⟨m.toString ++ ".lean"⟩) do continue
    modules := modules + 1
    for n in md.constNames do
      if project.contains n then continue
      project := project.insert n
      let some ci := env.find? n | throwError "missing imported declaration: {n}"
      decls := decls + 1
      if ci.isTheorem then thms := thms + 1
      for ax in ← collectAxioms n do
        axioms := axioms.insert ax
        unless [`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "nonstandard axiom {ax} reachable from {n}"
  unless modules == 241 do throwError "expected 241 imported project modules, got {modules}"
  logInfo m!"Project modules: {modules}; declarations: {decls}; theorem constants: {thms}"
  logInfo m!"Axiom union: {axioms.toList}"
  let cases := [
    `SpectralEdge.Article.outer_radius,
    `SpectralEdge.Article.corollary_two,
    `SpectralEdge.Article.no_annular_gaps,
    `SpectralEdge.Article.paper]
  for root in cases do
    unless project.contains root do throwError "missing theorem: {root}"
    let deps := projectClosure env project root
    logInfo m!"{root} uses {deps.toList.length} project constants including itself"
    for n in [`SpectralEdge.Plant.small_log, `SpectralEdge.ModelEdge.actual_upper,
        `SpectralEdge.Verified.limiting_measure, `SpectralEdge.Neighborhood.trace_limit,
        `SpectralEdge.TreeSpace.strict_mono, `SpectralEdge.Verified.criterion,
        `SpectralEdge.Manuscript.noncollapse, `SpectralEdge.Article.boundary,
        `SpectralEdge.Profile.uniform_small_ball, `SpectralEdge.Paper.small_positive_moment,
        `SpectralEdge.Manuscript.annular_gain, `SpectralEdge.Radial.disk_in_support,
        `SpectralEdge.Verified.theorem_one] do
      unless project.contains n do throwError "missing check target: {n}"
      logInfo m!"  {n}: {deps.contains n}"
