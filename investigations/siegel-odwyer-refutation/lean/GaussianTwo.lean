import GaussianRefutation

/-! The factor over 2. This witness fails pullback already at one step,
and the expanding branch does not expand every vector at this prime. -/
namespace GaussianField
open GaussianTrap NumberField
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open IsDedekindDomain
open scoped NNReal

theorem Q_mem (a : Point) : pt a ∈ Q ↔ trap a := by
  rw [Q,Ideal.mem_span_singleton,trap]
  constructor
  · rintro ⟨x,h⟩
    obtain ⟨b,rfl⟩ := pt_surj x
    rw [pt_mul,pt_inj.eq_iff] at h
    simp [h]; omega
  · intro h
    refine ⟨pt ((a.1+a.2)/2,(a.2-a.1)/2),?_⟩
    rw [pt_mul,pt_inj.eq_iff]
    simp [Prod.ext_iff]; omega

theorem Q_prime : Q.IsPrime := by
  constructor
  · intro h
    have := (Q_mem (1,0)).mp (h ▸ (show pt (1,0) ∈ (⊤ : Ideal O) from trivial))
    norm_num [trap] at this
  · intro x y
    obtain ⟨a,rfl⟩ := pt_surj x
    obtain ⟨b,rfl⟩ := pt_surj y
    rw [pt_mul,Q_mem,Q_mem,Q_mem]
    have aux : ∀ x y z w : ZMod 2, x*z-y*w-(x*w+y*z) = 0 →
        x-y=0 ∨ z-w=0 := by decide
    have dv (n : ℤ) : 2 ∣ n ↔ (n:ZMod 2) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd n 2).symm
    simp only [trap,dv,Int.cast_sub,Int.cast_add,Int.cast_mul]
    exact aux _ _ _ _

def primeTwo : HeightOneSpectrum O := ⟨Q,Q_prime,by
  intro h
  exact Λ_ne (by rw [factors,h]; exact mul_zero P)⟩

theorem above_two : (2:O) ∈ Q ∧ Q ∣ Λ := by
  have he : (2:O) = pt (2,0) := by
    apply Subtype.ext
    change algebraMap O K 2 = pair (2:ℤ) (0:ℤ)
    rw [map_ofNat,show (2:K) = 1+1 by norm_num]
    ext <;> norm_num [pair] <;> rfl
  rw [he,Q_mem]
  exact ⟨by norm_num [trap],P,by rw [factors,mul_comm]⟩

theorem zero_label (z : Point) : pt z ∈ Λ ↔ label z = (0,0) := by
  have he : pt 0 = 0 := by simpa using pt_sub 0 0
  rw [← Ideal.Quotient.eq_zero_iff_mem,← map_zero (Ideal.Quotient.mk Λ),← he,cosets]
  rfl

/-- In the (1,1+i) basis the image lattice is exactly 8ℤ × 7ℤ. -/
theorem image_zero (z : Point) :
    (∃ w ∈ Λ, witness.act w = pt z) ↔ 8 ∣ z.1-z.2 ∧ 7 ∣ z.2 := by
  have aux (a : Point) (ha : label a = (0,0)) :
      6*(H a).1 = 7*a.1+9*a.2 ∧ 6*(H a).2 = 7*a.1-7*a.2 := by
    have h := selected a
    simpa [ha,expanding,num,rep,Prod.ext_iff] using h
  constructor
  · rintro ⟨w,hw,he⟩
    obtain ⟨a,rfl⟩ := pt_surj w
    rw [act_pt,pt_inj.eq_iff] at he
    subst z
    have := aux a ((zero_label a).mp hw)
    omega
  · rintro ⟨⟨u,hu⟩,⟨v,hv⟩⟩
    let a : Point := (6*v+3*u,3*u)
    have ha : label a = (0,0) := by simp only [a,label,Prod.ext_iff]; omega
    refine ⟨pt a,(zero_label a).mpr ha,?_⟩
    rw [act_pt,pt_inj.eq_iff,Prod.ext_iff]
    have h := aux a ha
    simp only [a] at h ⊢
    omega

theorem misses_one : ¬ ∃ w ∈ Λ, Ideal.Quotient.mk Q (witness.act w) = 1 := by
  rintro ⟨w,hw,h⟩
  obtain ⟨z,hz⟩ := pt_surj (witness.act w)
  have he := (image_zero z).mp ⟨w,hw,hz.symm⟩
  have hm : witness.act w ∈ Q := by
    rw [← hz,Q_mem,trap]
    omega
  have ho : (1:O) ∈ Q := Ideal.Quotient.eq_zero_iff_mem.mp (by
    rw [map_one,← h,Ideal.Quotient.eq_zero_iff_mem]; exact hm)
  exact Q_prime.ne_top ((Ideal.eq_top_iff_one _).mpr ho)

/-- On z = 3(1+i), E z = 8. At Q this cannot be a strictly expanding similarity. -/
theorem two_test (b : ℝ≥0) (hb : 1 < b) :
    let N : AbsoluteValue K ℝ := primeTwo.adicAbv hb
    N (slope true (pt (3,3))) ≤ N (pt (3,3)) := by
  intro N
  have h3 : N 3 = 1 := by
    rw [← map_ofNat (algebraMap O K) 3]
    apply (primeTwo.adicAbv_coe_eq_one_iff hb _).mpr
    change (3:O) ∉ Q
    rw [three_pt,Q_mem]
    norm_num [trap]
  have h8 : slope true (pt (3,3)) = (pt (8,0):K) := by
    rw [on_pt]
    change _ = pair (8:ℤ) (0:ℤ)
    ext <;> norm_num [pair,num]
  have he : (3:K) * (pt (8,0):K) = (pt (3,3):K) * (pt (4,-4):K) := by
    rw [← map_ofNat (algebraMap O K) 3]
    change algebraMap O K (3 * pt (8,0)) = algebraMap O K (pt (3,3) * pt (4,-4))
    rw [three_pt,pt_mul,pt_mul]
    norm_num
  rw [h8,← one_mul (N (pt (8,0))),← h3,← map_mul,he,map_mul]
  exact mul_le_of_le_one_right (N.nonneg _) (primeTwo.adicAbv_coe_le_one hb _)

end
end GaussianField
