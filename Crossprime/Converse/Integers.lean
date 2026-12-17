import Crossprime.Refutation
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

def coord : K ≃ₗ[ℚ] ℚ × ℚ where
  toFun x := (x.re, x.im)
  invFun x := ⟨x.1, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def pair (a b : ℚ) : K := ⟨a,b⟩

theorem repr (a b : ℚ) :
    pair a b = algebraMap ℚ K a + algebraMap ℚ K b * t := by
  change pair a b = pair a 0 + pair b 0 * t
  ext <;> simp [pair,t]

private theorem ic (n : ℤ) : IsIntegral ℤ (n : K) := by
  simpa using (isIntegral_algebraMap : IsIntegral ℤ (algebraMap ℤ K n))

theorem whole (a b : ℤ) : IsIntegral ℤ (pair a b) := by
  rw [repr, map_intCast, map_intCast]
  exact (ic _).add ((ic _).mul T.property)

private theorem rational {r : ℚ} (h : IsIntegral ℤ (algebraMap ℚ K r)) :
    ∃ n : ℤ, (n : ℚ) = r := by
  have hr : IsIntegral ℤ r :=
    (isIntegral_algebraMap_iff (algebraMap ℚ K).injective).mp h
  simpa using (IsIntegrallyClosed.isIntegral_iff.mp hr)

private theorem modEight (a b : ℤ) (h : (8 : ℤ) ∣ 2*a^2-b^2) :
    2 ∣ a ∧ 4 ∣ b := by
  have aux : ∀ x y : ZMod 8, 2*x^2-y^2 = 0 → 2 ∣ x.val ∧ 4 ∣ y.val := by decide
  have e : (2:ZMod 8)*(a:ZMod 8)^2-(b:ZMod 8)^2 = 0 := by
    convert (ZMod.intCast_zmod_eq_zero_iff_dvd (2*a^2-b^2) 8).mpr h using 1
    push_cast
    rfl
  have := aux _ _ e
  have ea := ZMod.val_intCast (n := 8) a
  have eb := ZMod.val_intCast (n := 8) b
  omega

theorem integral_pair (a b : ℚ) :
    IsIntegral ℤ (pair a b) ↔ (∃ m : ℤ, (m:ℚ) = a) ∧ (∃ n : ℤ, (n:ℚ) = b) := by
  refine ⟨fun hx => ?_, ?_⟩
  · have hs : IsIntegral ℤ (star (pair a b)) :=
      hx.map (starRingEnd K).toIntAlgHom
    have tr : algebraMap ℚ K (2*a) = pair a b + star (pair a b) := by
      change pair (2*a) 0 = _
      ext <;> simp [pair, QuadraticAlgebra.star_mk]; ring
    have nm : algebraMap ℚ K (a^2-2*b^2) = pair a b * star (pair a b) := by
      change pair (a^2-2*b^2) 0 = _
      ext <;> simp [pair, QuadraticAlgebra.star_mk] <;> ring
    obtain ⟨A,hA⟩ := rational (tr.symm ▸ hx.add hs)
    obtain ⟨C,hC⟩ := rational (nm.symm ▸ hx.mul hs)
    have hb : (4*b)^2 = ((2*A^2-8*C : ℤ) : ℚ) := by push_cast; rw [hA,hC]; ring
    obtain ⟨B,hB⟩ := rational (r := 4*b) (IsIntegral.of_pow (n := 2) (by decide) (by
      rw [← map_pow, hb, map_intCast]; exact ic _))
    have eq : 2*A^2-B^2 = 8*C := by
      apply Int.cast_injective (α := ℚ)
      push_cast
      rw [hA,hB,hC]
      ring
    obtain ⟨⟨m,hm⟩,⟨n,hn⟩⟩ := modEight A B ⟨C,eq⟩
    rw [hm] at hA
    rw [hn] at hB
    push_cast at hA hB
    exact ⟨⟨m,by linarith⟩,⟨n,by linarith⟩⟩
  · rintro ⟨⟨m,rfl⟩,⟨n,rfl⟩⟩
    exact whole m n

theorem integral_coordinates (x : O) : ∃ a b : ℤ, (x : K) = pair a b := by
  obtain ⟨⟨m,hm⟩,⟨n,hn⟩⟩ := (integral_pair (x:K).re (x:K).im).mp x.property
  exact ⟨m,n,by rw [hm,hn]; rfl⟩

theorem mem_P {x : O} {a b : ℤ} (hx : (x:K) = pair a b) : x ∈ P ↔ 2 ∣ a := by
  rw [P, Ideal.mem_span_singleton]
  constructor
  · rintro ⟨y,rfl⟩
    obtain ⟨c,d,hy⟩ := integral_coordinates y
    change t * (y:K) = _ at hx
    rw [hy] at hx
    have e := congrArg QuadraticAlgebra.re hx
    simp [pair,t] at e
    exact ⟨d,by exact_mod_cast e.symm⟩
  · rintro ⟨d,rfl⟩
    refine ⟨⟨_,whole b d⟩, ?_⟩
    apply Subtype.ext
    change (x:K) = t * pair b d
    rw [hx]
    ext <;> simp [pair,t]

theorem order_P : multiplicity primeTwo.asIdeal P = 1 := multiplicity_self

open scoped Classical in
def bit (z : O ⧸ P) : Bool := decide (z ≠ 0)

theorem bit_false (z : O ⧸ P) : bit z = false ↔ z = 0 := by
  classical
  simp [bit]

theorem quotient_binary : Function.Bijective bit := by
  classical
  have h : Nat.card (O ⧸ P) = Nat.card Bool := by
    change Ideal.absNorm P = _
    rw [norm_P]; simp
  haveI : Finite (O ⧸ P) := Nat.finite_of_card_ne_zero (by rw [h]; simp)
  letI := Fintype.ofFinite (O ⧸ P)
  simp only [Nat.card_eq_fintype_card] at h
  apply (Fintype.bijective_iff_surjective_and_card bit).mpr
  refine ⟨?_,h⟩
  rintro (_|_)
  · exact ⟨0,(bit_false _).mpr rfl⟩
  · refine ⟨Ideal.Quotient.mk P 1, ?_⟩
    rw [← Bool.not_eq_false, bit_false, Ideal.Quotient.eq_zero_iff_mem]
    exact fun h1 => primeTwo.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr h1)

def digit (x : O) := bit (Ideal.Quotient.mk P x)

theorem parity {x : O} {a b : ℤ} (hx : (x:K) = pair a b) :
    digit x = false ↔ 2 ∣ a := by
  rw [digit, bit_false, Ideal.Quotient.eq_zero_iff_mem, mem_P hx]
