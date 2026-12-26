import Gaussian

/-! The Gaussian specialization of S v1. Adapted from Crossprime.SqrtTwo and
Crossprime.Converse.Integers. The integral-basis test here is modulo four. -/
namespace GaussianField
open GaussianTrap NumberField
noncomputable section
abbrev K := QuadraticAlgebra ℚ (-1) 0

scoped instance nonsquare : Fact (∀ r : ℚ, r ^ 2 ≠ -1 + 0 * r) := by
  constructor
  intro r h
  simp only [zero_mul, add_zero] at h
  nlinarith [sq_nonneg r]

scoped instance numberField : NumberField K where
  to_charZero := inferInstance
  to_finiteDimensional := by
    unfold FiniteDimensional
    convert Module.Finite.of_basis (QuadraticAlgebra.basis (-1 : ℚ) 0) using 1
    all_goals exact Subsingleton.elim _ _

theorem degree : Module.finrank ℚ K = 2 := QuadraticAlgebra.finrank_eq_two (-1) 0

def t : K := QuadraticAlgebra.omega
attribute [local instance high] QuadraticAlgebra.instAlgebra
abbrev O := 𝓞 K
theorem t_sq : t ^ 2 = -1 := by
  rw [pow_two, t, QuadraticAlgebra.omega_mul_omega_eq_mk]
  ext <;> simp <;> rfl

theorem t_integral : IsIntegral ℤ t := by
  apply IsIntegral.of_pow (n := 2) (by decide)
  rw [t_sq]
  exact isIntegral_one.neg
def pair (a b : ℚ) : K := ⟨a,b⟩

theorem repr (a b : ℚ) :
    pair a b = algebraMap ℚ K a + algebraMap ℚ K b * t := by
  change pair a b = pair a 0 + pair b 0 * t
  ext <;> simp [pair,t]

private theorem ic (n : ℤ) : IsIntegral ℤ (n : K) := by
  simpa using (isIntegral_algebraMap : IsIntegral ℤ (algebraMap ℤ K n))

theorem whole (a b : ℤ) : IsIntegral ℤ (pair a b) := by
  rw [repr, map_intCast, map_intCast]
  exact (ic _).add ((ic _).mul t_integral)

private theorem rational {r : ℚ} (h : IsIntegral ℤ (algebraMap ℚ K r)) :
    ∃ n : ℤ, (n : ℚ) = r := by
  have hr : IsIntegral ℤ r :=
    (isIntegral_algebraMap_iff (algebraMap ℚ K).injective).mp h
  simpa using (IsIntegrallyClosed.isIntegral_iff.mp hr)

private theorem modFour (a b : ℤ) (h : (4 : ℤ) ∣ a^2+b^2) :
    2 ∣ a ∧ 2 ∣ b := by
  have aux : ∀ x y : ZMod 4, x^2+y^2 = 0 → 2 ∣ x.val ∧ 2 ∣ y.val := by decide
  have e : (a:ZMod 4)^2+(b:ZMod 4)^2 = 0 := by
    convert (ZMod.intCast_zmod_eq_zero_iff_dvd (a^2+b^2) 4).mpr h using 1
    push_cast
    rfl
  have := aux _ _ e
  have ea := ZMod.val_intCast (n := 4) a
  have eb := ZMod.val_intCast (n := 4) b
  omega

theorem integral_pair (a b : ℚ) :
    IsIntegral ℤ (pair a b) ↔ (∃ m : ℤ, (m:ℚ) = a) ∧ (∃ n : ℤ, (n:ℚ) = b) := by
  refine ⟨fun hx => ?_, ?_⟩
  · have hs : IsIntegral ℤ (star (pair a b)) :=
      hx.map (starRingEnd K).toIntAlgHom
    have tr : algebraMap ℚ K (2*a) = pair a b + star (pair a b) := by
      change pair (2*a) 0 = _
      ext <;> simp [pair, QuadraticAlgebra.star_mk]; ring
    have nm : algebraMap ℚ K (a^2+b^2) = pair a b * star (pair a b) := by
      change pair (a^2+b^2) 0 = _
      ext <;> simp [pair, QuadraticAlgebra.star_mk] <;> ring
    obtain ⟨A,hA⟩ := rational (tr.symm ▸ hx.add hs)
    obtain ⟨C,hC⟩ := rational (nm.symm ▸ hx.mul hs)
    have hb : (2*b)^2 = ((4*C-A^2 : ℤ) : ℚ) := by push_cast; rw [hA,hC]; ring
    obtain ⟨B,hB⟩ := rational (r := 2*b) (IsIntegral.of_pow (n := 2) (by decide) (by
      rw [← map_pow, hb, map_intCast]; exact ic _))
    have eq : A^2+B^2 = 4*C := by
      apply Int.cast_injective (α := ℚ)
      push_cast
      rw [hA,hB,hC]
      ring
    obtain ⟨⟨m,hm⟩,⟨n,hn⟩⟩ := modFour A B ⟨C,eq⟩
    rw [hm] at hA
    rw [hn] at hB
    push_cast at hA hB
    exact ⟨⟨m,by linarith⟩,⟨n,by linarith⟩⟩
  · rintro ⟨⟨m,rfl⟩,⟨n,rfl⟩⟩
    exact whole m n

theorem integral_coordinates (x : O) : ∃ a b : ℤ, (x : K) = pair a b := by
  obtain ⟨⟨m,hm⟩,⟨n,hn⟩⟩ := (integral_pair (x:K).re (x:K).im).mp x.property
  exact ⟨m,n,by rw [hm,hn]; rfl⟩

def pt (z : Point) : O := ⟨pair z.1 z.2, whole _ _⟩

theorem pt_inj : Function.Injective pt := by
  intro a b h
  have e : pair a.1 a.2 = pair b.1 b.2 := congrArg Subtype.val h
  exact Prod.ext (Int.cast_injective (α := ℚ) (congrArg QuadraticAlgebra.re e))
    (Int.cast_injective (α := ℚ) (congrArg QuadraticAlgebra.im e))

theorem pt_surj : Function.Surjective pt := by
  intro x
  obtain ⟨a,b,h⟩ := integral_coordinates x
  exact ⟨(a,b), Subtype.ext h.symm⟩

def points : Point ≃ O := Equiv.ofBijective pt ⟨pt_inj, pt_surj⟩

theorem pt_sub (a b : Point) : pt (a-b) = pt a - pt b := by
  apply Subtype.ext
  change pair _ _ = pair _ _ - pair _ _
  ext <;> simp [pair]

theorem pt_mul (a b : Point) :
    pt a * pt b = pt (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1) := by
  apply Subtype.ext
  change pair _ _ * pair _ _ = pair _ _
  ext <;> simp [pair]; ring

def gaussianEquiv : GaussianInt ≃+* O where
  toFun a := pt (a.re,a.im)
  invFun x := ⟨(points.symm x).1,(points.symm x).2⟩
  left_inv a := by
    change (⟨(points.symm (points (a.re,a.im))).1,
      (points.symm (points (a.re,a.im))).2⟩ : GaussianInt) = a
    rw [points.symm_apply_apply]
  right_inv x := points.apply_symm_apply x
  map_add' a b := by
    apply Subtype.ext
    change pair (↑(a.re+b.re)) (↑(a.im+b.im)) = pair _ _ + pair _ _
    ext <;> simp [pair]
  map_mul' a b := by
    rw [pt_mul]
    apply congrArg pt
    apply Prod.ext
    · change a.re*b.re + -1*a.im*b.im = _
      dsimp
      ring
    · rfl

def Λ : Ideal O := Ideal.span {pt (3,3)}
def P : Ideal O := Ideal.span {3}
def Q : Ideal O := Ideal.span {pt (1,1)}

theorem three_pt : (3:O) = pt (3,0) := by
  apply Subtype.ext
  change algebraMap O K 3 = pair (3:ℤ) (0:ℤ)
  rw [map_ofNat,show (3:K) = 1+1+1 by norm_num]
  ext <;> norm_num [pair] <;> rfl

theorem factors : Λ = P * Q := by
  rw [Λ,P,Q,Ideal.span_singleton_mul_span_singleton,three_pt,pt_mul]
  norm_num

theorem P_mem (a : Point) : pt a ∈ P ↔ 3 ∣ a.1 ∧ 3 ∣ a.2 := by
  rw [P,Ideal.mem_span_singleton,three_pt]
  constructor
  · rintro ⟨x,h⟩
    obtain ⟨b,rfl⟩ := pt_surj x
    rw [pt_mul,pt_inj.eq_iff] at h
    simp [h]
  · rintro ⟨⟨x,hx⟩,⟨y,hy⟩⟩
    exact ⟨pt (x,y), by rw [pt_mul,pt_inj.eq_iff]; simp [Prod.ext_iff,hx,hy]⟩

theorem P_prime : P.IsPrime := by
  constructor
  · intro h
    have := (P_mem (1,0)).mp (h ▸ (show pt (1,0) ∈ (⊤ : Ideal O) from trivial))
    norm_num at this
  · intro x y
    obtain ⟨a,rfl⟩ := pt_surj x
    obtain ⟨b,rfl⟩ := pt_surj y
    rw [pt_mul,P_mem,P_mem,P_mem]
    have aux : ∀ x y z w : ZMod 3, x*z-y*w = 0 ∧ x*w+y*z = 0 →
        (x=0 ∧ y=0) ∨ (z=0 ∧ w=0) := by decide
    have dv (n : ℤ) : 3 ∣ n ↔ (n:ZMod 3) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd n 3).symm
    simp only [dv,Int.cast_sub,Int.cast_mul,Int.cast_add]
    exact aux _ _ _ _

theorem P_ne : P ≠ ⊥ := by
  intro h
  have : (3:O) ∈ P := Ideal.subset_span (Set.mem_singleton _)
  rw [h,Ideal.mem_bot] at this
  norm_num at this

def primeThree : IsDedekindDomain.HeightOneSpectrum O := ⟨P,P_prime,P_ne⟩

theorem Λ_ne : Λ ≠ ⊥ := by
  rw [factors]
  refine mul_ne_zero P_ne ?_
  intro e
  have h : pt (1,1) ∈ Q := Ideal.subset_span (Set.mem_singleton _)
  change Q = ⊥ at e
  rw [e,Ideal.mem_bot] at h
  have he : pair (1:ℤ) (1:ℤ) = 0 := congrArg Subtype.val h
  have hr := congrArg QuadraticAlgebra.re he
  norm_num [pair] at hr

theorem cosets (a b : Point) :
    Ideal.Quotient.mk Λ (pt a) = Ideal.Quotient.mk Λ (pt b) ↔ label a = label b := by
  rw [Ideal.Quotient.eq,← pt_sub,Λ,Ideal.mem_span_singleton,selector]
  constructor
  · rintro ⟨x,h⟩
    obtain ⟨⟨u,v⟩,rfl⟩ := pt_surj x
    rw [pt_mul,pt_inj.eq_iff] at h
    exact ⟨u,v,by simpa [add_comm] using h⟩
  · rintro ⟨u,v,h⟩
    exact ⟨pt (u,v),by rw [pt_mul,pt_inj.eq_iff]; simpa [add_comm] using h⟩

abbrev J := ↥labels
def idx (z : Point) : J := ⟨label z,(is_label _).mpr (by unfold label; dsimp; omega)⟩
def residue (j : J) := Ideal.Quotient.mk Λ (pt (rep j))

theorem rep_label (j : J) : label (rep j) = j.val :=
  representatives _ ((is_label _).mp j.property)

theorem residue_idx (a : Point) :
    residue (idx a) = Ideal.Quotient.mk Λ (pt a) :=
  (cosets _ _).mpr (rep_label (idx a))

def classes : J ≃ (O ⧸ Λ) := Equiv.ofBijective residue (by
  constructor
  · intro i j h
    apply Subtype.ext
    simpa only [rep_label] using (cosets (rep i) (rep j)).mp h
  · intro y
    obtain ⟨x,rfl⟩ := Ideal.Quotient.mk_surjective y
    obtain ⟨a,rfl⟩ := pt_surj x
    exact ⟨idx a,residue_idx a⟩)

theorem index : Nat.card (O ⧸ Λ) = 18 := by
  rw [← Nat.card_congr classes,Nat.card_eq_fintype_card,Fintype.card_coe,census.1]

theorem zero_class : classes (idx 0) = 0 := by
  change residue (idx 0) = _
  rw [residue_idx,show pt 0 = 0 by
    simpa using pt_sub 0 0,map_zero]

end
end GaussianField
