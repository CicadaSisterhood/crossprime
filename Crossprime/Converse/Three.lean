import Crossprime.Converse.Hydra
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

local notation "p3" => padicNorm 3

private theorem modThree (a b : ℤ) (h : ¬ (3 ∣ a ∧ 3 ∣ b)) :
    ¬ (3 : ℤ) ∣ a^2-2*b^2 := by
  have aux : ∀ x y : ZMod 3, x^2-2*y^2 = 0 → x = 0 ∧ y = 0 := by decide
  intro hd
  apply h
  have he := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr hd
  push_cast at he
  simpa [ZMod.intCast_zmod_eq_zero_iff_dvd] using aux a b he

theorem p_three : p3 3 = 1/3 := by
  simpa [one_div] using padicNorm.padicNorm_p_of_prime (p := 3)

private theorem scale (a b d : ℚ) :
    p3 ((d*a)^2-2*(d*b)^2) = (max (p3 (d*a)) (p3 (d*b)))^2 ↔
    (p3 d)^2 * p3 (a^2-2*b^2) = (p3 d)^2 * (max (p3 a) (p3 b))^2 := by
  rw [show (d*a)^2-2*(d*b)^2 = d*d*(a^2-2*b^2) by ring,
      padicNorm.mul, padicNorm.mul, padicNorm.mul, padicNorm.mul,
      ← mul_max_of_nonneg _ _ (padicNorm.nonneg d), mul_pow, pow_two (p3 d)]

private theorem int_norm (a b : ℤ) :
    p3 ((a:ℚ)^2-2*(b:ℚ)^2) = (max (p3 a) (p3 b))^2 := by
  by_cases hz : a = 0 ∧ b = 0
  · simp [hz.1,hz.2,padicNorm.zero]
  by_cases h : 3 ∣ a ∧ 3 ∣ b
  · obtain ⟨⟨x,rfl⟩,⟨y,rfl⟩⟩ := h
    push_cast
    rw [scale, int_norm x y]
  have he := (padicNorm.int_eq_one_iff (p := 3) (a^2-2*b^2)).mpr (modThree a b h)
  push_cast at he
  rw [he, show max (p3 a) (p3 b) = 1 from le_antisymm
    (max_le (padicNorm.of_int a) (padicNorm.of_int b)) (by
      by_cases ha : 3 ∣ a
      · exact le_max_of_le_right ((padicNorm.int_eq_one_iff (p := 3) b).mpr
          (fun hb => h ⟨ha,hb⟩)).ge
      · exact le_max_of_le_left ((padicNorm.int_eq_one_iff (p := 3) a).mpr ha).ge), one_pow]
termination_by a.natAbs + b.natAbs
decreasing_by simp at *; omega

theorem rat_norm (a b : ℚ) :
    p3 (a^2-2*b^2) = (max (p3 a) (p3 b))^2 := by
  let d : ℚ := a.den*b.den
  have hd : d ≠ 0 := by unfold d; positivity
  apply mul_left_cancel₀ (pow_ne_zero 2 (padicNorm.nonzero (p := 3) hd))
  rw [← scale]
  have ha : d*a = ((a.num*b.den:ℤ) : ℚ) := by
    unfold d
    push_cast
    rw [mul_right_comm, mul_comm _ a, Rat.mul_den_eq_num]
  have hb : d*b = ((b.num*a.den:ℤ) : ℚ) := by
    unfold d
    push_cast
    rw [mul_comm (a.den:ℚ), mul_right_comm, mul_comm _ b, Rat.mul_den_eq_num]
  rw [ha,hb,int_norm]

def size (x : K) := max (p3 x.re) (p3 x.im)

theorem size_nn (x : K) : 0 ≤ size x := le_max_of_le_left (padicNorm.nonneg _)

private theorem size_mul (x y : K) : size (x*y) = size x * size y := by
  apply (sq_eq_sq₀ (size_nn _) (mul_nonneg (size_nn _) (size_nn _))).mp
  unfold size
  rw [mul_pow, ← rat_norm, ← rat_norm, ← rat_norm, ← padicNorm.mul]
  congr 1
  simp
  ring

theorem size_add (x y : K) : size (x+y) ≤ max (size x) (size y) := by
  unfold size
  apply max_le
  · exact padicNorm.nonarchimedean.trans (max_le_max (le_max_left _ _) (le_max_left _ _))
  · exact padicNorm.nonarchimedean.trans (max_le_max (le_max_right _ _) (le_max_right _ _))

def A : AbsoluteValue K ℝ where
  toFun x := (size x : ℝ)
  map_mul' x y := by rw [size_mul, Rat.cast_mul]
  nonneg' x := by exact_mod_cast size_nn x
  eq_zero' x := by
    rw [Rat.cast_eq_zero]
    constructor
    · intro h
      have h1 : p3 x.re ≤ 0 := (le_max_left _ _).trans_eq h
      have h2 : p3 x.im ≤ 0 := (le_max_right _ _).trans_eq h
      exact QuadraticAlgebra.ext
        (padicNorm.zero_of_padicNorm_eq_zero (h1.antisymm (padicNorm.nonneg _)))
        (padicNorm.zero_of_padicNorm_eq_zero (h2.antisymm (padicNorm.nonneg _)))
    · rintro rfl
      simp [size,padicNorm.zero]
  add_le' x y := by
    have h := (size_add x y).trans (max_le (le_add_of_nonneg_right (size_nn y))
      (le_add_of_nonneg_left (size_nn x)))
    exact_mod_cast h

theorem A_ultra : IsNonarchimedean A := by
  intro x y
  change (size (x+y) : ℝ) ≤ max (size x : ℝ) (size y : ℝ)
  exact_mod_cast size_add x y

theorem A_rat (r : ℚ) : A (algebraMap ℚ K r) = (p3 r : ℝ) := by
  change ((max (p3 r) (p3 0) : ℚ) : ℝ) = _
  rw [padicNorm.zero, max_eq_left (padicNorm.nonneg _)]

theorem A_three : A 3 = 1/3 := by
  have h := A_rat 3
  rw [map_ofNat, p_three] at h
  norm_num at h ⊢
  exact h

theorem contract (x : K) : A (R x) ≤ (1/3) * A x := by
  suffices size (R x) ≤ (1/3) * size x by
    change (size (R x) : ℝ) ≤ 1/3 * (size x : ℝ)
    simpa only [Rat.cast_mul, Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] using (Rat.cast_le (K := ℝ)).mpr this
  have h2 : p3 2 = 1 := by
    simpa using (padicNorm.nat_eq_one_iff (p := 3) 2).mpr (by decide)
  change max (p3 (6*x.im)) (p3 (3*x.re/2+3*x.im)) ≤ _
  have h6 : p3 6 = 1/3 := by
    rw [show (6:ℚ) = 3*2 by norm_num, padicNorm.mul,p_three,h2,mul_one]
  apply max_le
  · rw [padicNorm.mul,h6]
    exact mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num)
  · apply padicNorm.nonarchimedean.trans
    rw [padicNorm.div,padicNorm.mul,padicNorm.mul,p_three,h2,div_one,
      ← mul_max_of_nonneg _ _ (by norm_num : (0:ℚ) ≤ 1/3)]
    exact le_rfl

def P3 : Ideal O := Ideal.span {3}

theorem center_three (x : O) : A x < 1 ↔ x ∈ P3 := by
  rw [P3,Ideal.mem_span_singleton]
  constructor
  · obtain ⟨a,b,hx⟩ := integral_coordinates x
    rw [hx]
    change ((max (p3 a) (p3 b) : ℚ) : ℝ) < 1 → _
    rw [← Rat.cast_one (α := ℝ), Rat.cast_lt, max_lt_iff, padicNorm.int_lt_one_iff, padicNorm.int_lt_one_iff]
    rintro ⟨⟨m,rfl⟩,⟨n,rfl⟩⟩
    refine ⟨⟨_,whole m n⟩, ?_⟩
    apply Subtype.ext
    change (x:K) = ((algebraMap O K) 3) * pair m n
    rw [hx,map_ofNat, show (3:K) = pair 1 0+pair 1 0+pair 1 0 by change (3:K) = 1+1+1; norm_num]
    ext <;> simp [pair] <;> ring_nf <;> simp
  · rintro ⟨y,rfl⟩
    change A (algebraMap O K (3*y)) < 1
    rw [map_mul,map_ofNat,map_mul,A_three]
    have h : A (algebraMap O K y) ≤ 1 := by
      obtain ⟨a,b,hy⟩ := integral_coordinates y
      change A (y:K) ≤ 1
      rw [hy]
      change ((max (p3 a) (p3 b) : ℚ) : ℝ) ≤ 1
      exact_mod_cast max_le (padicNorm.of_int (p := 3) a) (padicNorm.of_int (p := 3) b)
    linarith

def primeThree : IsDedekindDomain.HeightOneSpectrum O where
  asIdeal := P3
  ne_bot := by
    intro e
    have h : (3:O) ∈ P3 := Ideal.subset_span (Set.mem_singleton _)
    rw [e,Ideal.mem_bot] at h
    norm_num at h
  isPrime := by
    constructor
    · intro h
      have he := (center_three 1).mpr (by rw [h]; trivial)
      simp at he
    · intro x y h
      simp only [← center_three] at h ⊢
      rw [show ((x*y:O):K) = (x:K)*(y:K) from rfl, map_mul] at h
      by_contra! hn
      exact h.not_ge (one_le_mul_of_one_le_of_one_le hn.1 hn.2)

theorem A_at : AtPrime (algebraMap O K) primeThree A := ⟨A_ultra, center_three⟩
