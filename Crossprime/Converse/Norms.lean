import Crossprime.Converse.Binary
import Crossprime.Converse.Three
import Crossprime.Converse.Two
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

/-- Definition 3.4 with the undefined ratio at zero omitted. -/
def ratios (L : AbsoluteValue K ℝ) (f : K → K) : Set ℝ :=
  {d | ∃ x : K, x ≠ 0 ∧ L x ≤ 1 ∧ d = L (f x) / L x}

def op (L : AbsoluteValue K ℝ) (f : K → K) := sSup (ratios L f)

theorem op_bound {L : AbsoluteValue K ℝ} {f : K → K} {d : ℝ}
    (h : ∀ x, L (f x) ≤ d * L x) :
    BddAbove (ratios L f) ∧ op L f ≤ d := by
  have hu : d ∈ upperBounds (ratios L f) := by
    rintro _ ⟨x,hx,_,rfl⟩
    exact (div_le_iff₀ (L.pos_iff.mpr hx)).mpr (h x)
  exact ⟨⟨_,hu⟩, csSup_le ⟨_,1,one_ne_zero,(map_one L).le,rfl⟩ hu⟩

theorem expansion :
    BddAbove (ratios v R) ∧ op v R = Real.sqrt 2 := by
  obtain ⟨hb,hu⟩ := op_bound expansion_bound
  refine ⟨hb,hu.antisymm (le_csSup hb ?_)⟩
  exact ⟨1,one_ne_zero,(map_one v).le,by rw [expansion_one,map_one,div_one]⟩

def System.M (s : System) (u : List Bool) : K → K := run (fun j => s.r j) u

theorem linear_part (s : System) (u : List Bool) (x : K) :
    run s.B u x = s.M u x + run s.B u 0 := by
  induction u with
  | nil => exact (add_zero x).symm
  | cons j u ih =>
    change s.B j (run s.B u x) = s.r j (s.M u x) + s.B j (run s.B u 0)
    rw [ih,System.B,System.B,map_add,add_assoc]

theorem iter_bound (n : ℕ) (x : K) :
    A (R^[n] x) ≤ (1/3:ℝ)^n * A x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',pow_succ',mul_assoc]
    exact (contract _).trans (mul_le_mul_of_nonneg_left ih (by norm_num))

theorem multiplier (u : List Bool) (x : K) : system.M u x = R^[u.length] x := by
  induction u with
  | nil => rfl
  | cons j u ih =>
    rw [List.length_cons,Function.iterate_succ_apply']
    exact congrArg R ih

theorem word_bound (u : List Bool) :
    BddAbove (ratios A (system.M u)) ∧ op A (system.M u) ≤ (1/3:ℝ)^u.length :=
  op_bound (fun x => by rw [multiplier]; exact iter_bound _ _)

def Contracts (s : System) (L : AbsoluteValue K ℝ) (u : List Bool) :=
  BddAbove (ratios L (s.M u)) ∧ op L (s.M u) < 1

theorem every_word (u : List Bool) (h : u ≠ []) : Contracts system A u :=
  ⟨(word_bound u).1, (word_bound u).2.trans_lt
    (pow_lt_one₀ (by norm_num) (by norm_num) (List.length_pos_iff.mpr h).ne')⟩

def HypI (s : System) := ∀ n : ℕ, 0 < n →
  ∃ L : AbsoluteValue K ℝ, Contracts s L (digits n)

def HypII (s : System) :=
  ∃ (p : IsDedekindDomain.HeightOneSpectrum O) (L : AbsoluteValue K ℝ),
    AtPrime (algebraMap O K) p L ∧ 1 ≤ multiplicity p.asIdeal P ∧
    ∀ j, BddAbove (ratios L (s.r j)) ∧ 1 < op L (s.r j)

theorem canonical (n : ℕ) (h : 0 < n) : Contracts system A (digits n) := by
  apply every_word
  simpa [digits] using (Nat.digits_ne_nil_iff_ne_zero (b := 2)).mpr h.ne'

theorem condition_i : HypI system := fun n h => ⟨A,canonical n h⟩

theorem condition_ii : HypII system := by
  refine ⟨primeTwo,v,v_at,order_P.ge,fun _ => ⟨expansion.1,?_⟩⟩
  change 1 < op v R
  rw [expansion.2]
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2), Real.sqrt_nonneg (2:ℝ)]

theorem padded (u : List Bool) (n : ℕ) :
    run B (u ++ List.replicate n false) 0 = run B u 0 :=
  padding B 0 centered u n

theorem padding_changes : system.M [] ≠ system.M [false] := by
  intro he
  have h : v 1 = v (R 1) := congrArg v (congrFun he 1)
  rw [map_one,expansion_one] at h
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]

/-- At either witness place rational scaling puts every direction into the unit ball. -/
theorem unit_ratios (L : AbsoluteValue K ℝ) (h : L = A ∨ L = v)
    (f : K → K) (hf : ∀ (q : ℚ) x, f (q • x) = q • f x) :
    ratios L f = {d | ∃ x : K, x ≠ 0 ∧ d = L (f x) / L x} := by
  have hc : ∃ q : ℚ, 0 < L (algebraMap ℚ K q) ∧ L (algebraMap ℚ K q) < 1 := by
    rcases h with rfl | rfl
    · exact ⟨3, by rw [map_ofNat,A_three]; norm_num⟩
    · exact ⟨2, by rw [map_ofNat,v_two]; norm_num⟩
  obtain ⟨q,hq,hlt⟩ := hc
  ext d
  constructor
  · rintro ⟨x,hx,_,he⟩
    exact ⟨x,hx,he⟩
  rintro ⟨x,hx,rfl⟩
  have hp := L.pos_iff.mpr hx
  obtain ⟨n,hn⟩ := exists_pow_lt_of_lt_one (one_div_pos.mpr hp) hlt
  have scale (y : K) : L ((q^n) • y) = L (algebraMap ℚ K q)^n * L y := by
    rw [Algebra.smul_def,map_mul,map_pow,map_pow]
  refine ⟨q^n • x,L.pos_iff.mp ?_,?_,?_⟩
  · rw [scale]; positivity
  · rw [scale]; exact ((lt_div_iff₀ hp).mp hn).le
  · rw [hf,scale,scale,mul_div_mul_left _ _ (pow_ne_zero n hq.ne')]

theorem word_hom (u : List Bool) (q : ℚ) (x : K) :
    system.M u (q • x) = q • system.M u x := by
  induction u with
  | nil => rfl
  | cons j u ih =>
    change R (system.M u _) = q • R (system.M u _)
    rw [ih,map_smul]
