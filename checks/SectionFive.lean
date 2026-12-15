import Article

/-!
Check the constants in (5.1) and (5.5)–(5.6) on the actual tree.
The general edge proof needs only a gap for sufficiently small η. This
check retains the explicit bound for *every* η > 0 in the printed proof.
Run: lake env lean ../checks/SectionFive.lean  (from lean/)
-/

noncomputable section
namespace SpectralEdge.Article
open MeasureTheory ProbabilityTheory TreeSpace

/-- The choice of parameters is the one in Section 5. -/
theorem section_five {d r α : ℝ} (hd : 1 < d) (hr : 0 < r)
    (ha : 1 / d < α) (ha' : α < min 1 (1 / r^2)) :
    let τ := 1 / (1 - α)
    let b := Cavity.cap τ (1 - α * r^2)
    let κ := (d * α - 1) * b / (d * α * (1 + b))
    let β := κ / (4 * d)
    0 < τ ∧ 0 < κ ∧ 0 < β ∧
    ∀ η : ℝ, ∀ he : 0 < η,
      κ ≤ (((radiusData hd hr hr).law η he).law (sq_pos_of_pos hr)).y τ ∧
      κ^2 / (1 + r^2 * τ^2) ≤ 1 - regular d r η ∧
      (η < κ / (2 * τ) → β ≤ (law d).real {ω | β / τ ≤ limit r η ω}) := by
  let τ := 1 / (1 - α)
  let b := Cavity.cap τ (1 - α * r^2)
  let κ := (d * α - 1) * b / (d * α * (1 + b))
  let β := κ / (4 * d)
  have hd0 := zero_lt_one.trans hd
  have hs := sq_pos_of_pos hr
  have hα : 0 < α := (one_div_pos.mpr hd0).trans ha
  have hα' : α < 1 := ha'.trans_le (min_le_left _ _)
  have hc : 0 < 1 - α * r^2 := sub_pos.mpr
    ((lt_div_iff₀ hs).mp (ha'.trans_le (min_le_right _ _)))
  have hda : 1 < d * α := by rw [mul_comm]; exact (div_lt_iff₀ hd0).mp ha
  have ht : 0 < τ := div_pos one_pos (sub_pos.mpr hα')
  have hb : 0 < b := Cavity.cap_pos ht hc
  have hk : 0 < κ := div_pos (mul_pos (sub_pos.mpr hda) hb) (by positivity)
  have hβ : 0 < β := div_pos hk (by positivity)
  refine ⟨ht, hk, hβ, ?_⟩
  intro η he
  let L := ((radiusData hd hr hr).law η he).law hs
  have hy : κ ≤ L.y τ := L.lower_y hd0 hs he hα hα' hc ht (Cavity.cap_one hα')
  refine ⟨hy, ?_, ?_⟩
  · have h := (pow_le_pow_left₀ hk.le hy 2).trans (L.mean_deficit hs ht)
    apply (div_le_iff₀ (by positivity : 0 < 1 + r^2 * τ^2)).mpr
    change κ^2 ≤ (1 - regular d r η) * (1 + r^2 * τ^2)
    rw [mul_comm (1 - regular d r η), add_comm (1 : ℝ) (r^2 * τ^2)]
    exact h
  · intro hη
    have h₁ : κ ≤ τ * η + d * L.u τ := hy.trans (L.laplace_bounds he ht).2
    have h₂ := (lt_div_iff₀ (by positivity : 0 < 2 * τ)).mp hη
    have h₃ : 2 * β ≤ L.u τ := by
      have hβ' : β * (4 * d) = κ := div_mul_cancel₀ κ (by positivity)
      apply le_of_mul_le_mul_left _ hd0
      linarith
    have h₄ : τ * (β / τ) = β := mul_div_cancel₀ β ht.ne'
    have h₅ : β ≤ L.P.real {ω | β / τ ≤ L.X ω} := by
      linarith [L.tail_bound hs ht (β / τ) (div_pos hβ ht)]
    have hmark : IdentDistrib L.X (limit r η ∘ branch (false,0)) L.P (law d) :=
      ((radiusData hd hr hr).sample η he).mark_law 0
    have h := hmark.trans ((branch_law d (false,0)).comp (limit_meas r η))
    exact h₅.trans_eq (congrArg ENNReal.toReal (h.measure_mem_eq (measurableSet_Ici (a := β / τ))))

end SpectralEdge.Article
end

#check SpectralEdge.Article.section_five
#print axioms SpectralEdge.Article.section_five
