import Crossprime.Factorization

namespace Crossprime.Exploration

variable {F : Type*} [Field F]

/-- Algebraic descent along a projection, e.g. from scalar extension to one completion. -/
theorem descent_iff {V W : Type*} [AddCommGroup V] [Module F V]
    [AddCommGroup W] [Module F W] [FiniteDimensional F W]
    (p : V →ₗ[F] W) (hp : Function.Surjective p) (T : V ≃ₗ[F] V) :
    (∃! S : W ≃ₗ[F] W, ∀ x, S (p x) = p (T x)) ↔
    ∀ x, p x = 0 → p (T x) = 0 := by
  constructor
  · rintro ⟨S, h, _⟩ x hx
    rw [← h, hx, map_zero]
  intro h
  obtain ⟨s, hs⟩ := p.exists_rightInverse_of_surjective (LinearMap.range_eq_top.mpr hp)
  have sec (y : W) : p (s y) = y := DFunLike.congr_fun hs y
  let L := p.comp (T.toLinearMap.comp s)
  have fac (x : V) : L (p x) = p (T x) := by
    have e := h (s (p x) - x) (by rw [map_sub, sec, sub_self])
    rw [map_sub, map_sub, sub_eq_zero] at e
    exact e
  have sur : Function.Surjective L := by
    intro y
    obtain ⟨x, rfl⟩ := hp y
    exact ⟨p (T.symm x), by rw [fac, T.apply_symm_apply]⟩
  refine ⟨LinearEquiv.ofBijective L ⟨LinearMap.injective_iff_surjective.mpr sur, sur⟩,
    fac, ?_⟩
  intro S hS
  ext y
  obtain ⟨x, rfl⟩ := hp y
  exact (hS x).trans (fac x).symm

variable {K : Type*} [Field K] [Algebra F K] (r : K ≃ₗ[F] K)

theorem split_one :
    ∃! u : K ≃ₗ[F] K, u 1 = 1 ∧ ∀ z, r z = r 1 * u z := by
  let a := Units.mk0 (r 1) (r.map_ne_zero_iff.mpr one_ne_zero)
  let u := r.trans ((LinearEquiv.smulOfUnit (M := K) a⁻¹).restrictScalars F)
  have hu (z : K) : u z = (a : K)⁻¹ * r z := by
    change (↑(a⁻¹) : K) * r z = _
    rw [Units.val_inv_eq_inv_val]
  have eq (z : K) : r z = r 1 * u z := by
    rw [hu]
    exact (mul_inv_cancel_left₀ a.ne_zero _).symm
  refine ⟨u, ⟨?_, eq⟩, ?_⟩
  · rw [hu]
    exact inv_mul_cancel₀ a.ne_zero
  · intro v hv
    ext z
    exact mul_left_cancel₀ a.ne_zero ((hv.2 z).symm.trans (eq z))

variable (v : AbsoluteValue K ℝ)

noncomputable def ratio (z : K) : ℝ := v (r z) / v z

theorem ratio_trans (s : K ≃ₗ[F] K) (z : K) :
    ratio (r.trans s) v z = ratio s v (r z) * ratio r v z := by
  by_cases hz : z = 0
  · simp [ratio, hz]
  have h := (v.pos_iff.mpr (r.map_ne_zero_iff.mpr hz)).ne'
  simp only [ratio, LinearEquiv.trans_apply]
  field_simp

theorem factors_iff_ratio {ι : Type*} (A : ι → AbsoluteValue K ℝ) :
    Factors A r ↔ ∀ i z, z ≠ 0 → ratio r (A i) z = A i (r 1) := by
  rw [factors_iff_similar]
  constructor
  · intro h i z hz
    obtain ⟨c, _, hc⟩ := h i
    rw [ratio, hc, hc, map_one, mul_one, mul_div_cancel_right₀ _ ((A i).pos_iff.mpr hz).ne']
  · intro h i
    refine ⟨_, (A i).pos_iff.mpr (r.map_ne_zero_iff.mpr one_ne_zero), fun z => ?_⟩
    by_cases hz : z = 0
    · simp [hz]
    exact (div_eq_iff ((A i).pos_iff.mpr hz).ne').mp (h i z hz)

end Crossprime.Exploration
