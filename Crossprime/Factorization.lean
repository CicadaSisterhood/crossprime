import Mathlib

namespace Crossprime

variable {F K ι : Type*} [Field F] [Field K] [Algebra F K]
  (A : ι → AbsoluteValue K ℝ) (r : K ≃ₗ[F] K)

/-- The three clauses of Siegel (3.12)–(3.14), for specified witnesses. -/
def IsFactorization (μ : Kˣ) (u : K ≃ₗ[F] K) : Prop :=
  (∀ z, r z = (μ : K) * u z) ∧
  (∀ i z, A i (u z) = A i z) ∧
  (∀ i z, A i (r z) = A i ((μ : K) * z))

def Factors : Prop := ∃ μ u, IsFactorization A r μ u

def Similar : Prop := ∀ i, ∃ c : ℝ, 0 < c ∧ ∀ z, A i (r z) = c * A i z

def Normalized (μ : Kˣ) (u : K ≃ₗ[F] K) : Prop :=
  IsFactorization A r μ u ∧ u 1 = 1

/-- Take μ = r(1) and divide r by μ simultaneously at all places. -/
theorem exists_normalized (h : Similar A r) :
    ∃ μ u, Normalized A r μ u := by
  let μ := Units.mk0 (r 1) (r.map_ne_zero_iff.mpr one_ne_zero)
  let u := r.trans ((LinearEquiv.smulOfUnit (M := K) μ⁻¹).restrictScalars F)
  have hu (z : K) : u z = (μ : K)⁻¹ * r z := by
    change (↑(μ⁻¹) : K) * r z = _
    rw [Units.val_inv_eq_inv_val]
  have scale (i : ι) (z : K) : A i (r z) = A i (μ : K) * A i z := by
    obtain ⟨c, _, hc⟩ := h i
    change A i (r z) = A i (r 1) * A i z
    rw [hc z, hc 1, map_one, mul_one]
  refine ⟨μ, u, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro z
    rw [hu, mul_inv_cancel_left₀ μ.ne_zero]
  · intro i z
    rw [hu, map_mul, map_inv₀, scale, inv_mul_cancel_left₀ ((A i).pos_iff.mpr μ.ne_zero).ne']
  · intro i z
    rw [map_mul, scale]
  · rw [hu]
    exact inv_mul_cancel₀ μ.ne_zero

/-- Fixing 1 determines both witnesses, even for an empty family. -/
theorem normalized_unique {μ ν : Kˣ} {u v : K ≃ₗ[F] K}
    (h : Normalized A r μ u) (g : Normalized A r ν v) : μ = ν ∧ u = v := by
  have e : μ = ν := by
    apply Units.ext
    simpa [h.2, g.2] using (h.1.1 1).symm.trans (g.1.1 1)
  subst ν
  refine ⟨rfl, ?_⟩
  ext z
  exact mul_left_cancel₀ μ.ne_zero ((h.1.1 z).symm.trans (g.1.1 z))

theorem factors_iff_similar : Factors A r ↔ Similar A r := by
  constructor
  · rintro ⟨μ, u, _, _, h⟩ i
    exact ⟨A i (μ : K), (A i).pos_iff.mpr μ.ne_zero, fun z =>
      (h i z).trans (map_mul _ _ _)⟩
  · intro h
    obtain ⟨μ, u, hu⟩ := exists_normalized A r h
    exact ⟨μ, u, hu.1⟩

end Crossprime
