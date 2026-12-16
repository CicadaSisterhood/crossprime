import Mathlib

open Polynomial Function
namespace Crossprime.FunctionField
noncomputable section

/-- Descent is needed only while both states remain active. -/
theorem exits {A : Type*} (T : A → A) (S : A → Prop)
    (rank : Subtype S → ℕ ×ₗ ℕ)
    (step : ∀ x : Subtype S, ∀ h : S (T x), rank ⟨T x, h⟩ < rank x)
    (x : A) : ∃ n : ℕ, ¬ S (T^[n] x) := by
  classical
  by_contra! h
  let r := fun n => rank ⟨T^[n] x, h n⟩
  obtain ⟨_, ⟨n, rfl⟩, hm⟩ := wellFounded_lt.has_min (Set.range r) (Set.range_nonempty _)
  apply hm (r (n+1)) ⟨_, rfl⟩
  have e := h (n+1)
  rw [iterate_succ_apply'] at e
  unfold r
  simp only [iterate_succ_apply']
  exact step ⟨_, h n⟩ e

abbrev B := ZMod 2
abbrev P := Polynomial B
abbrev K := RatFunc B

def H (f : P) : P := if constantCoeff f = 0 then f.divX else f + (f+1).divX

@[simp] theorem fixed_zero : H 0 = 0 := by simp [H]
@[simp] theorem fixed_one : H 1 = 1 := by simp [H, CharTwo.add_self_eq_zero]

lemma binary (a : B) : a = 0 ∨ a = 1 := by revert a; decide

lemma shift {f : P} (h : constantCoeff f = 0) : X * f.divX = f := by
  change f.coeff 0 = 0 at h
  simpa [h] using X_mul_divX_add f

theorem even_step {f : P} (hf : f ≠ 0) (h : constantCoeff f = 0) :
    H f ≠ 0 ∧ f.natDegree = (H f).natDegree + 1 := by
  have e : X * H f = f := by simp [H, h, shift h]
  have ne : H f ≠ 0 := fun z => hf (by simpa [z] using e.symm)
  exact ⟨ne, (congrArg natDegree e).symm.trans (natDegree_X_mul ne)⟩

theorem odd_step {f : P} (hf : f ≠ 1) (h : constantCoeff f = 1) :
    0 < f.natDegree ∧ (H f).natDegree = f.natDegree ∧
    (f+1).natTrailingDegree = (H f+1).natTrailingDegree + 1 := by
  let q := (f+1).divX
  have e : X * q = f+1 := shift (by rw [map_add, h, map_one, CharTwo.add_self_eq_zero])
  have nq : q ≠ 0 := fun z => hf (CharTwo.add_eq_zero.mp (by simpa [z] using e.symm))
  have d : (f+1).natDegree = q.natDegree + 1 :=
    (congrArg natDegree e).symm.trans (natDegree_X_mul nq)
  have df : f.natDegree = q.natDegree + 1 := by
    have u := natDegree_add_eq_left_of_natDegree_lt
      (p := f+1) (q := (1 : P)) (by simp [d])
    rwa [add_assoc, CharTwo.add_self_eq_zero, add_zero, d] at u
  have a : H f = f + q := by simp [H, h, q]
  have b : H f + 1 = (X+1)*q := by rw [a, add_mul, e, one_mul]; ac_rfl
  have c : constantCoeff (X+1 : P) ≠ 0 := by simp
  refine ⟨by omega, ?_, ?_⟩
  · rw [a]; exact natDegree_add_eq_left_of_natDegree_lt (by omega)
  · rw [b, ← e, natTrailingDegree_mul X_ne_zero nq,
      natTrailingDegree_mul (by intro z; simp [z] at c) nq,
      natTrailingDegree_eq_zero_of_constantCoeff_ne_zero c]
    simp [Nat.add_comm]

theorem nonzero {f : P} (h : f ≠ 0) : H f ≠ 0 := by
  by_cases u : f = 1
  · simp [u]
  rcases binary (constantCoeff f) with e|e
  · exact (even_step h e).1
  obtain ⟨p,d,_⟩ := odd_step u e
  intro z
  rw [z, natDegree_zero] at d
  omega

def active (f : P) := f ≠ 0 ∧ f ≠ 1
def rank (f : Subtype active) : ℕ ×ₗ ℕ :=
  toLex (f.val.natDegree, (f.val+1).natTrailingDegree)

theorem descent (f : Subtype active) (h : active (H f)) :
    rank ⟨H f,h⟩ < rank f := by
  change Prod.Lex (· < ·) (· < ·)
    ((H f).natDegree, (H f+1).natTrailingDegree)
    (f.val.natDegree, (f.val+1).natTrailingDegree)
  rcases binary (constantCoeff f.val) with e|e
  · exact Prod.Lex.left _ _ (by have := (even_step f.property.1 e).2; omega)
  obtain ⟨_,d,v⟩ := odd_step f.property.2 e
  rw [d]
  exact Prod.Lex.right _ (by omega)

theorem converges {f : P} (hf : f ≠ 0) : ∃ n : ℕ, H^[n] f = 1 := by
  obtain ⟨n,h⟩ := exits H active rank descent f
  have nz : H^[n] f ≠ 0 := by
    clear h
    induction n with
    | zero => exact hf
    | succ n ih => rw [iterate_succ_apply']; exact nonzero ih
  exact ⟨n, by_contra fun u => h ⟨nz,u⟩⟩

theorem periodic (f : P) : (∃ m > 0, IsPeriodicPt H m f) ↔ f = 0 ∨ f = 1 := by
  constructor
  · rintro ⟨m,hm,p⟩
    refine or_iff_not_imp_left.mpr fun h => ?_
    obtain ⟨n,e⟩ := converges h
    have a : H^[m*n] f = f := p.mul_const n
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.le_mul_of_pos_left n hm)
    rw [hk, Nat.add_comm, iterate_add_apply, e, iterate_fixed fixed_one] at a
    exact a.symm
  · rintro (rfl|rfl) <;> exact ⟨1, by decide, by simp [IsPeriodicPt, IsFixedPt]⟩

def OrbitClass (V : Set P) := V.Nonempty ∧ H ⁻¹' V = V
def Irred (V : Set P) := OrbitClass V ∧
  ¬ ∃ A D, OrbitClass A ∧ OrbitClass D ∧ Disjoint A D ∧ V = A ∪ D

lemma contains_one {V : Set P} (h : OrbitClass V) {f : P} (hf : f ≠ 0) :
    f ∈ V ↔ (1 : P) ∈ V := by
  obtain ⟨n,e⟩ := converges hf
  rw [← e]
  clear e
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply']
    exact ih.trans (Set.ext_iff.mp h.2 _).symm

theorem classes (V : Set P) : Irred V ↔ V = {0} ∨ V = {f | f ≠ 0} := by
  have z : OrbitClass {0} := by
    refine ⟨⟨0,rfl⟩, ?_⟩
    ext f
    exact ⟨fun e => by_contra fun h => nonzero h e, fun e => by
      change f = 0 at e
      simp [e]⟩
  have u : OrbitClass {f | f ≠ 0} := by
    refine ⟨⟨1,one_ne_zero⟩, ?_⟩
    ext f
    exact ⟨fun h e => h (by rw [e,fixed_zero]), fun h => nonzero h⟩
  constructor
  · rintro ⟨hv,hi⟩
    by_cases h : (0 : P) ∈ V
    · left
      ext f
      by_cases e : f = 0
      · simp [e,h]
      have a : (1 : P) ∉ V := by
        intro b
        refine hi ⟨_,_,z,u,by simp,?_⟩
        ext x
        by_cases c : x = 0
        · simp [c,h]
        simp [c,(contains_one hv c).mpr b]
      simp [e,contains_one hv e,a]
    right
    obtain ⟨x,hx⟩ := hv.1
    have b := (contains_one hv (show x ≠ 0 from fun e => h (e ▸ hx))).mp hx
    ext f
    exact ⟨fun hf e => h (e ▸ hf), fun e => (contains_one hv e).mpr b⟩
  · rintro (rfl|rfl)
    · refine ⟨z,?_⟩
      rintro ⟨A,D,⟨⟨x,hx⟩,_⟩,⟨⟨y,hy⟩,_⟩,hd,e⟩
      have a : x ∈ ({0} : Set P) := e.symm ▸ Or.inl hx
      have b : y ∈ ({0} : Set P) := e.symm ▸ Or.inr hy
      exact Set.disjoint_left.mp hd hx ((show y = x from Eq.trans b (Eq.symm a)) ▸ hy)
    · refine ⟨u,?_⟩
      rintro ⟨A,D,ha,hd,dis,e⟩
      obtain ⟨x,hx⟩ := ha.1
      obtain ⟨y,hy⟩ := hd.1
      have a : x ∈ {f : P | f ≠ 0} := by rw [e]; exact Or.inl hx
      have b : y ∈ {f : P | f ≠ 0} := by rw [e]; exact Or.inr hy
      exact Set.disjoint_left.mp dis ((contains_one ha a).mp hx) ((contains_one hd b).mp hy)

def Λ := RingHom.ker (constantCoeff : P →+* B)
theorem ideal : Λ = Ideal.span {X} := by
  ext f
  rw [Ideal.mem_span_singleton, X_dvd_iff]
  rfl

def residue : (P ⧸ Λ) ≃+* B :=
  RingHom.quotientKerEquivOfSurjective (fun a => ⟨C a, by simp⟩)

theorem residue_mk (f : P) : residue (Ideal.Quotient.mk Λ f) = constantCoeff f := rfl

def i := algebraMap P K
def num (j : B) (f : P) := if j = 0 then f else (X+1)*f+1
def branch (j : B) (x : K) := (if j = 0 then x else (i X+1)*x+1) / i X

lemma inj : Injective i := RatFunc.algebraMap_injective B
lemma tx : i X ≠ 0 := by rw [← map_zero i]; exact inj.ne X_ne_zero
lemma plus : i X + 1 ≠ 0 := by
  rw [← map_one i, ← map_add, ← map_zero i]
  apply inj.ne
  intro e
  simpa using congrArg (fun p : P => p.coeff 0) e

theorem clears (j : B) (f g : P) : branch j (i f) = i g ↔ num j f = X*g := by
  rw [branch, div_eq_iff tx, mul_comm (i g), ← map_mul, ← inj.eq_iff (a := num j f)]
  by_cases h : j = 0 <;> simp [num,h]

theorem integral (j : B) (f : P) :
    (∃ g, branch j (i f) = i g) ↔ constantCoeff f = j := by
  simp only [clears]
  change X ∣ num j f ↔ _
  rw [X_dvd_iff]
  rcases binary j with rfl|rfl <;> simp [num, CharTwo.add_eq_zero]

theorem assembled (f : P) : branch (constantCoeff f) (i f) = i (H f) := by
  rw [clears]
  rcases binary (constantCoeff f) with h|h
  · simp [num,H,h,shift h]
  · have e : X * (f+1).divX = f+1 :=
      shift (by rw [map_add,h,map_one,CharTwo.add_self_eq_zero])
    simp only [num,H,h,one_ne_zero,if_false,mul_add,e]
    ring

theorem ideal_bounds : Λ ≠ ⊥ ∧ Λ ≠ ⊤ := by
  rw [ideal]
  constructor
  · simp
  · intro e
    have h : (1 : P) ∈ Ideal.span {X} := by rw [e]; trivial
    simp [Ideal.mem_span_singleton,X_dvd_iff] at h

def slope (j : B) : K := (if j = 0 then 1 else i X + 1) / i X

theorem affine (j : B) :
    (∀ x, branch j x = slope j * x + branch j 0) ∧ Bijective (branch j) := by
  have e (x : K) : branch j x = slope j * x + branch j 0 := by
    unfold branch slope
    split <;> ring
  have a : slope j ≠ 0 := div_ne_zero (by split; exact one_ne_zero; exact plus) tx
  refine ⟨e, fun x y h => mul_left_cancel₀ a (add_right_cancel (by rw [← e,← e,h])), ?_⟩
  intro y
  refine ⟨(y - branch j 0)/slope j, ?_⟩
  rw [e, mul_div_cancel₀ _ a, sub_add_cancel]

theorem proper : IsUnit (1 - slope 0) := by
  rw [isUnit_iff_ne_zero, sub_ne_zero]
  simp only [slope, ↓reduceIte]
  intro h
  have e := (div_eq_iff tx).mp h.symm
  rw [one_mul, ← map_one i] at e
  have d := inj e
  simpa using congrArg (fun p : P => p.coeff 0) d

theorem centered : branch 0 0 = 0 := by simp [branch]

/-- Equation (5.10) with the actual quotient projection. -/
theorem hydra (f : P) :
    branch (residue (Ideal.Quotient.mk Λ f)) (i f) = i (H f) := assembled f

end
end Crossprime.FunctionField
