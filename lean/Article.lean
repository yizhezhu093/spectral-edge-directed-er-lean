module

public import Verified

/-!
Additional corollaries for the arXiv-style manuscript.  This file imports the
Bernoulli model and the proofs, never the unproved statements in Challenge.
In particular, the outer-radius argument below uses the edge criterion and
noncollapse, not the full-support conclusion.
-/

@[expose] public section

noncomputable section
namespace SpectralEdge.Article
open MeasureTheory Metric Filter Topology Radial
variable {d η r s : ℝ} {μ : Measure ℂ} [IsProbabilityMeasure μ]

/-- Proposition 3, with the actual limsup of the finite expected potentials. -/
theorem remove_regularization (hd : 1 < d) (hw : ModelEdge.Weak d μ) :
    ∀ᵐ z : ℂ ∂volume, Tendsto (fun η => Envelope.upper d η z)
      (𝓝[>] 0) (𝓝 (Hole.L μ z)) := by
  have hp := Envelope.limit_ae hd hw (ModelEdge.actual_upper hd) (Plant.small_log hd)
  filter_upwards [hp] with z hz
  exact hz.congr' (by
    filter_upwards [self_mem_nhdsWithin] with η he
    exact (Envelope.direction (zero_lt_one.trans hd).le (Neighborhood.trace_limit hd) he z).symm)

/-- Proposition 5. The convergence, bound and recursion hold on the same event. -/
theorem root_recursion (hd : 1 < d) (hr : 0 < r) (he : 0 < η) :
    ∀ᵐ ω ∂TreeSpace.law d,
      Tendsto (fun m => TreeSpace.iter r η m ω) atTop (𝓝 (TreeSpace.limit r η ω)) ∧
      (0 < TreeSpace.limit r η ω ∧ TreeSpace.limit r η ω ≤ 1/η) ∧
      TreeSpace.limit r η ω =
        Star.msg r (TreeSpace.branchSum η (TreeSpace.limit r η) false ω)
          (TreeSpace.branchSum η (TreeSpace.limit r η) true ω) := by
  filter_upwards [TreeSpace.good_ae hd, TreeSpace.recursion hd hr he] with ω h hrec
  obtain ⟨K, hK, hg⟩ := h
  exact ⟨TreeSpace.iter_tendsto hr he hK hg, TreeSpace.limit_bounds hr he ω, hrec⟩

/-- Proposition 7: dependence on the radius and the radial derivative. -/
theorem radial_derivative (hd : 1 < d) (he : 0 < η) :
    (∀ z : ℂ, Envelope.upper d η z = Envelope.radial d ‖z‖ η) ∧
    ∀ x : ℝ, 0 < x → HasDerivAt (fun t => Envelope.radial d t η)
      (TreeSpace.regular d x η / x) x := by
  have h := Neighborhood.trace_limit hd
  exact ⟨Envelope.direction (zero_lt_one.trans hd).le h he, Envelope.derivative h η he⟩

/-- Proposition 9, including the exact continuity-point condition. -/
theorem radial_limit (hd : 1 < d) (hw : ModelEdge.Weak d μ) :
    rotational μ ∧ Manuscript.RadialLimit d μ :=
  ⟨Manuscript.rotation hd hw (Plant.small_log hd),
    Manuscript.radial_limit hd hw (Plant.small_log hd)⟩

/-- Theorem 10 and Proposition 11 imply the strict inequality at continuity points. -/
theorem below_one_at (hd : 1 < d) (hw : ModelEdge.Weak d μ) (hr : 0 < r)
    (hs : r < Real.sqrt d) (hc : ContinuousAt (cdf μ) r) : cdf μ r < 1 := by
  have hm : cdf μ r ≤ 1 :=
    (measureReal_mono (μ := μ) (Set.subset_univ (closedBall 0 r))).trans_eq probReal_univ
  refine lt_of_le_of_ne hm ?_
  intro heq
  obtain ⟨δ, β, ρ, hδ, hβ, hρ, h⟩ := Manuscript.noncollapse hd hr hs
  have ht := (Verified.criterion hd hw hr hc).mp heq δ hδ
  apply (not_le_of_gt hβ)
  apply ge_of_tendsto ht
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hρ)]
    with η he he'
  exact h η he he'

/-- Monotonicity removes the continuity-point hypothesis. -/
theorem below_one (hd : 1 < d) (hw : ModelEdge.Weak d μ) (hr : 0 ≤ r)
    (hs : r < Real.sqrt d) : cdf μ r < 1 := by
  obtain ⟨v, ⟨hv, hv'⟩, hc⟩ := regular_radius (μ := μ) hs
  exact (measureReal_mono (μ := μ) (closedBall_subset_closedBall hv.le)).trans_lt
    (below_one_at hd hw (hr.trans_lt hv) hv' hc)

/-- Positive mass outside every smaller disk, without using full support. -/
theorem positive_tail (hd : 1 < d) (hw : ModelEdge.Weak d μ) (hr : 0 ≤ r)
    (hs : r < Real.sqrt d) : 0 < μ {z : ℂ | r < ‖z‖} := by
  by_contra! h
  have hz : μ.real {z : ℂ | r < ‖z‖} = 0 := by
    simp [measureReal_def, le_antisymm h bot_le]
  have hi : (Set.univ : Set ℂ) ⊆ closedBall 0 r ∪ {z : ℂ | r < ‖z‖} := by
    intro z _
    simpa only [Set.mem_union, mem_closedBall, dist_zero_right, Set.mem_ofPred_eq]
      using le_or_gt ‖z‖ r
  have hu := (measureReal_mono (μ := μ) hi).trans (measureReal_union_le _ _)
  rw [probReal_univ, hz, add_zero] at hu
  exact (not_le_of_gt (below_one hd hw hr hs)) hu

/-- The circle is in the support. The proof needs no comparison of two limiting radii. -/
theorem boundary (hd : 1 < d) (hw : ModelEdge.Weak d μ)
    (z : ℂ) (hz : ‖z‖ = Real.sqrt d) : supported μ z := by
  have hu := ModelEdge.actual_upper hd
  have hp := Real.sqrt_pos.mpr (zero_lt_one.trans hd)
  have hall : cdf μ (Real.sqrt d + 1) = 1 := by
    refine (measureReal_congr ?_).trans (probReal_univ (μ := μ))
    filter_upwards [LogKernel.support_bound hw hu] with w h
    simp [mem_closedBall, dist_zero_right, h]
  intro ε he
  have hh : max 0 (Real.sqrt d - ε/2) < Real.sqrt d := max_lt hp (by linarith)
  have hb := below_one hd hw (le_max_left 0 _) hh
  obtain ⟨w, hw₁, _, hw₂⟩ := annulus_point (hb.trans_eq hall.symm)
  have htop := ModelEdge.outer hw hu w hw₂
  have hl := (le_max_right 0 _).trans hw₁
  exact rotate_into_ball (radial_limit hd hw).1 hw₂
    (abs_lt.mpr ⟨by linarith, by linarith⟩)

/-- The outer radius in Theorem 1 before ruling out annular gaps. -/
theorem outer_radius (hd : 1 < d) (hw : ModelEdge.Weak d μ) :
    IsGreatest ((fun z : ℂ => ‖z‖) '' {z | supported μ z}) (Real.sqrt d) := by
  have hz : ‖(Real.sqrt d : ℂ)‖ = Real.sqrt d := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (Real.sqrt_nonneg d)]
  refine ⟨⟨(Real.sqrt d : ℂ), boundary hd hw _ hz, hz⟩, ?_⟩
  rintro _ ⟨z, hz', rfl⟩
  exact ModelEdge.outer hw (ModelEdge.actual_upper hd) z hz'

open OrderStatistics (cutoff cutoff_integral_pos cutoff_bounds cutoff_continuous)
open ModelEdge (radius_order cutoff_average_le_proportion radius average)
open Bernoulli (law)

/-- The cutoff computation from ModelEdge.positive_proportion, with only the
boundary point, as in the proof of Corollary 2. -/
theorem many_eigenvalues (hd : 1 < d) (hw : ModelEdge.Weak d μ)
    (hr : r < Real.sqrt d) :
    ∃ b : ℝ, 0 < b ∧
      Tendsto (fun n => law d n {ω | ModelEdge.proportion r ω < b}) atTop (𝓝 0) := by
  have heq : ‖(Real.sqrt d : ℂ)‖ = Real.sqrt d := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (Real.sqrt_nonneg d)]
  let c := ∫ w, cutoff r w ∂μ
  have hc : 0 < c := cutoff_integral_pos (boundary hd hw _ heq) (hr.trans_eq heq.symm)
  refine ⟨c / 2, half_pos hc, ?_⟩
  have hbad := hw (cutoff r) (cutoff_continuous r) (cutoff_bounds r)
    (c / 2) (half_pos hc)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hbad
    (Eventually.of_forall fun _ => zero_le) ?_
  filter_upwards with n
  apply measure_mono
  intro ω hω
  have htest : average (cutoff r) ω < c / 2 :=
    (cutoff_average_le_proportion r ω).trans_lt hω
  change c / 2 < |average (cutoff r) ω - c|
  exact lt_abs.mpr (Or.inr (by linarith))

/-- ModelEdge.edge also needs only that same boundary point. -/
theorem edge_from_boundary (hd : 1 < d) (hw : ModelEdge.Weak d μ) :
    ModelEdge.Edge d := by
  intro j hj ε hε
  have hu := ModelEdge.actual_upper hd
  let R := Real.sqrt d
  have hR : 0 < R := Real.sqrt_pos.mpr (zero_lt_one.trans hd)
  have heq : ‖(R : ℂ)‖ = R := by rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR]
  have hlo := ModelEdge.lower_tail hw (boundary hd hw R heq)
    (show R - ε < ‖(R : ℂ)‖ by rw [heq]; linarith) j
  have hlim := hlo.add (hu ε hε)
  rw [add_zero] at hlim
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
    (Eventually.of_forall fun _ => zero_le) ?_
  filter_upwards [eventually_gt_atTop j] with n hn
  apply le_trans _ (measure_union_le _ _)
  apply measure_mono
  intro ω hω
  change radius ω j ≤ R - ε ∨ R + ε < radius ω 1
  change ε < |radius ω j - R| at hω
  rcases lt_abs.mp hω with h | h
  · exact Or.inr ((show R + ε < radius ω j by linarith).trans_le
      (radius_order ω hj hn))
  · exact Or.inl (by linarith)

/-- Corollary 2 in the one-based indexing of the manuscript. -/
theorem corollary_two (hd : 1 < d) {j : ℕ} (hj : 2 ≤ j) (ε : ℝ) (hε : 0 < ε) :
    Tendsto (fun n => law d n {ω | ε < |radius ω (j-1) - Real.sqrt d|}) atTop (𝓝 0) := by
  obtain ⟨μ, hm, hw⟩ := Verified.limiting_measure hd
  exact edge_from_boundary hd hw (j-1) (by omega) ε hε

/-- The open annuli in (1.8), not merely mass outside smaller disks. -/
theorem no_annular_gaps (hd : 1 < d) (hw : ModelEdge.Weak d μ)
    (hr : 0 ≤ r) (hrs : r < s) (hs : s < Real.sqrt d) :
    0 < μ {z : ℂ | r < ‖z‖ ∧ ‖z‖ < s} := by
  obtain ⟨u, ⟨hur, hus⟩, cu⟩ := regular_radius (μ := μ) hrs
  obtain ⟨v, ⟨huv, hvs⟩, cv⟩ := regular_radius (μ := μ) hus
  have ht := Manuscript.annular_gain hd (radial_limit hd hw).2
    (hr.trans_lt hur) huv (hvs.trans hs) cu cv
  let A := {z : ℂ | r < ‖z‖ ∧ ‖z‖ < s}
  have hsub : closedBall (0 : ℂ) v ⊆ closedBall 0 u ∪ A := by
    intro z hz
    simp only [mem_closedBall, dist_zero_right] at hz
    rcases le_or_gt ‖z‖ u with huz | huz
    · exact Or.inl (by simpa only [mem_closedBall, dist_zero_right] using huz)
    · exact Or.inr ⟨hur.trans huz, hz.trans_lt hvs⟩
  by_contra! h
  have hz : μ.real A = 0 := by simp [measureReal_def, A, le_antisymm h bot_le]
  have hu := (measureReal_mono (μ := μ) hsub).trans (measureReal_union_le _ _)
  rw [hz, add_zero] at hu
  exact (not_le_of_gt ht) hu

/-- Discharge the limiting-measure and regularity inputs for the actual Bernoulli
model. The two implications in the paper are kept separate. -/
theorem paper (hd : 1 < d) :
    (∃ μ : Measure ℂ, IsProbabilityMeasure μ ∧ ModelEdge.Weak d μ ∧
      ModelEdge.StrongTests d μ ∧ rotational μ ∧
      (∀ r : ℝ, 0 ≤ r → r < Real.sqrt d → 0 < μ {z : ℂ | r < ‖z‖}) ∧
      IsGreatest ((fun z : ℂ => ‖z‖) '' {z | supported μ z}) (Real.sqrt d) ∧
      (∀ r s : ℝ, 0 ≤ r → r < s → s < Real.sqrt d →
        0 < μ {z : ℂ | r < ‖z‖ ∧ ‖z‖ < s}) ∧
      {z : ℂ | supported μ z} = closedBall 0 (Real.sqrt d) ∧
      ENNReal.ofReal (Real.exp (-d)) ≤ μ {0}) ∧ ModelEdge.Edge d := by
  obtain ⟨μ, hm, hw⟩ := Verified.limiting_measure hd
  have hr := (radial_limit hd hw).1
  exact ⟨⟨μ, hm, hw, ModelEdge.complex_tests hw, hr,
    fun _ => positive_tail hd hw, outer_radius hd hw,
    fun _ _ => no_annular_gaps hd hw,
    (Verified.theorem_one hd hw).1, ModelEdge.zero_atom hd hw⟩,
    edge_from_boundary hd hw⟩

end SpectralEdge.Article
end
