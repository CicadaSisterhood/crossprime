import GaussianField

/-! The selected-coset interpretation of S Definitions 16 and 19.
All branch indices are representatives of the actual ideal quotient. -/
namespace GaussianField
open GaussianTrap NumberField
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

def matrix (e : Bool) : K →ₗ[ℚ] K where
  toFun x := pair (lin e x.re x.im).1 (lin e x.re x.im).2
  map_add' x y := by cases e <;> ext <;> simp [lin,pair] <;> ring
  map_smul' c x := by cases e <;> ext <;> simp [lin,pair] <;> ring

theorem bijective_of_kernel (f : K →ₗ[ℚ] K) (h : ∀ z, f z = 0 → z = 0) :
    Function.Bijective f := by
  have hi := LinearMap.ker_eq_bot.mp (LinearMap.ker_eq_bot'.mpr h)
  exact ⟨hi,LinearMap.injective_iff_surjective.mp hi⟩

def slope (e : Bool) : K ≃ₗ[ℚ] K := LinearEquiv.ofBijective (matrix e) (by
  apply bijective_of_kernel
  intro z h
  obtain ⟨a,b⟩ := (matrices e z.re z.im).1.mp
    (Prod.ext (congrArg QuadraticAlgebra.re h) (congrArg QuadraticAlgebra.im h))
  exact QuadraticAlgebra.ext a b)

theorem proper : Function.Bijective (fun z => z - slope true z) := by
  refine bijective_of_kernel (LinearMap.id - matrix true) ?_
  intro z h
  have he : matrix true z = z := (sub_eq_zero.mp h).symm
  obtain ⟨a,b⟩ := (matrices true z.re z.im).2.mp
    (Prod.ext (congrArg QuadraticAlgebra.re he) (congrArg QuadraticAlgebra.im he))
  exact QuadraticAlgebra.ext a b

theorem on_pt (e : Bool) (a : Point) :
    slope e (pt a) = pair ((num e a).1/6) ((num e a).2/6) := by
  change pair (lin e a.1 a.2).1 (lin e a.1 a.2).2 = _
  rw [linear_num]

structure System where
  r : J → K ≃ₗ[ℚ] K
  c : J → K
  act : O → O

def System.B (s : System) (j : J) (x : K) := s.r j x + s.c j

structure Valid (L : Ideal O) (e : J ≃ (O ⧸ L)) (s : System) : Prop where
  assembled : ∀ x, (s.act x : K) = s.B (e.symm (Ideal.Quotient.mk L x)) x
  integral : ∀ (x : O) j, IsIntegral ℤ (s.B j x) ↔ Ideal.Quotient.mk L x = e j
  proper : Function.Bijective (fun x => x - s.r (e.symm 0) x)

def witness : System where
  r j := slope (expanding j)
  c j := -slope (expanding j) (pt (rep j))
  act z := pt (H (points.symm z))

theorem act_pt (z : Point) : witness.act (pt z) = pt (H z) := by
  change pt (H (points.symm (points z))) = _
  rw [points.symm_apply_apply]

theorem branch (j : J) (z : Point) :
    witness.B j (pt z) = slope (expanding j) (pt (z-rep j)) := by
  rw [pt_sub]
  change slope (expanding j) (pt z) + -slope (expanding j) (pt (rep j)) = slope (expanding j) ((pt z:K) - (pt (rep j):K))
  rw [map_sub,sub_eq_add_neg]

private theorem sixth (x : ℤ) : (∃ m : ℤ, (m : ℚ) = x/6) ↔ 6 ∣ x := by
  constructor
  · rintro ⟨m,h⟩
    refine ⟨m,Int.cast_injective (α := ℚ) ?_⟩
    push_cast
    linarith
  · rintro ⟨m,rfl⟩
    exact ⟨m,by push_cast; ring⟩

theorem valid : Valid Λ classes witness := by
  constructor
  · intro x
    obtain ⟨z,rfl⟩ := pt_surj x
    have hj : classes.symm (Ideal.Quotient.mk Λ (pt z)) = idx z :=
      classes.symm_apply_eq.mpr (residue_idx z).symm
    rw [hj,act_pt,branch,on_pt]
    change pair (H z).1 (H z).2 = pair ((num (expanding (label z)) (z-rep (label z))).1/6)
      ((num (expanding (label z)) (z-rep (label z))).2/6)
    rw [← selected]; push_cast
    ext <;> simp [pair]
  · intro x j
    obtain ⟨z,rfl⟩ := pt_surj x
    rw [branch,on_pt,integral_pair,sixth,sixth,exactSelection _ _ ((is_label _).mp j.property)]
    change _ ↔ Ideal.Quotient.mk Λ (pt z) = Ideal.Quotient.mk Λ (pt (rep j))
    rw [cosets,rep_label]
  · rw [classes.symm_apply_eq.mpr zero_class.symm]
    exact proper

theorem iterate (z : Point) (n : ℕ) : witness.act^[n] (pt z) = pt (H^[n] z) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,act_pt]

end
end GaussianField
