import Mathlib

/-! Siegel–O'Dwyer v1, Definitions 39, 45 and 48, Lemma 50.
The event "first run length one" is measurable from the first two labels
and is a cylinder of every nonempty run vector. Use one complete positive
residue system for each precision. -/
namespace Runs
open Finset Filter
open scoped Topology

def shift (j : ℤ) : ℤ := if j = 0 then 0 else if j = 1 then 5 else 1
theorem selection (j z : ℤ) (hj : 0 ≤ j ∧ j < 3) : 3 ∣ z + shift j ↔ z % 3 = j := by
  unfold shift
  split_ifs <;> omega

theorem parameters :
    (1/3 : ℚ) ≠ 0 ∧ 1 - (1/3 : ℚ) ≠ 0 ∧ (1/3 : ℚ)^3 < 1 ∧
    (3-1)^2 * ((1/3 : ℚ)^3)^1 < 1 ∧ padicValRat 3 (1/3) = -1 ∧
    ∀ q : ℚ, padicNorm 3 (1/3*q) = 3*padicNorm 3 q := by
  have h : padicValRat 3 3 = 1 := by
    simpa using padicValRat.self (p := 3) (by decide)
  have hv : padicValRat 3 (1/3) = -1 := by
    rw [padicValRat.div (by norm_num) (by norm_num),h]; norm_num
  have hs : padicNorm 3 (1/3) = 3 := by
    rw [padicNorm.eq_zpow_of_nonzero (by norm_num),hv]; norm_num
  norm_num [hv, padicNorm.mul, hs]

def step (n : ℕ) : ℕ :=
  if n%3 = 0 then n/3 else if n%3 = 1 then (n+5)/3 else (n+1)/3

theorem selected (n : ℕ) : 3 * (step n : ℤ) = n + shift ((n:ℤ)%3) := by
  unfold step shift
  split_ifs <;> omega

theorem cycles (n : ℕ) (hn : 0 < n) : ∃ k, step^[k] n = 1 ∨ step^[k] n = 2 := by
  by_cases h : n ≤ 2
  · exact ⟨0, by simp; omega⟩
  have hp : 0 < step n ∧ step n < n := by unfold step; split_ifs <;> omega
  obtain ⟨k,hk⟩ := cycles (step n) hp.1
  exact ⟨k+1, by rw [Function.iterate_succ_apply]; exact hk⟩
termination_by n

theorem changes (n t : ℕ) (hn : 0 < n) :
    ∃ k ≥ t, (step^[k] n)%3 ≠ (step^[k+1] n)%3 := by
  have hp : 0 < step^[t] n := by
    induction t with
    | zero => exact hn
    | succ t ih =>
      have p : ∀ m : ℕ, 0 < m → 0 < step m := by
        intro m hm; unfold step; split_ifs <;> omega
      rw [Function.iterate_succ_apply']; exact p _ ih
  obtain ⟨k,hk⟩ := cycles _ hp
  refine ⟨k+t, by omega, ?_⟩
  rw [Function.iterate_succ_apply',Function.iterate_add_apply]
  rcases hk with hk|hk <;> rw [hk] <;> decide

def oneRun (z : ℕ) : ℕ := if z%3 ≠ (step z)%3 then 1 else 0

theorem periodic (b z : ℕ) : oneRun (9*b+z) = oneRun z := by
  unfold oneRun step
  split_ifs <;> omega

theorem count (t : ℕ) : ∑ i ∈ range (9*t), oneRun (i+1) = 6*t := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.mul_succ, sum_range_add, ih, Nat.mul_succ 6]
    congr 1
    simp_rw [Nat.add_assoc,periodic]
    decide

noncomputable def prob (k : ℕ) : ℝ :=
  (↑(∑ i ∈ range (3^k), oneRun (i+1)) : ℝ) / (3:ℝ)^k
noncomputable def geom (p m : ℕ) : ℝ := (1 / (p:ℝ)) * (1-1/(p:ℝ))^(m-1)

theorem gap (k : ℕ) (hk : 2 ≤ k) : |prob k - geom 3 1| = 1/3 := by
  obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le hk
  unfold prob geom
  rw [pow_add, show (3:ℕ)^2 = 9 by decide, count, pow_add]
  push_cast
  have h : (6:ℝ)*3^l/(3^2*3^l) = 2/3 := by field_simp; ring
  rw [h]
  norm_num

/-- Necessary consequence of (3.20) even if allowed to choose the
precision afresh at each n. Test only exact uniforms, permit any k ≥ 2,
and permit any decaying geometric majorant. -/
def MarginalComparison : Prop :=
  ∃ C r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ᶠ _n : ℕ in atTop,
    ∃ k ≥ 2, |prob k - geom 3 1| ≤ C*r^_n

theorem not_comparison : ¬ MarginalComparison := by
  rintro ⟨C,r,hr,hr',h⟩
  have hl : Tendsto (fun n : ℕ => C*r^n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hr hr').const_mul C
  obtain ⟨n,⟨k,hk,he⟩,hn⟩ := (h.and (hl.eventually_lt_const (by norm_num : (0:ℝ) < 1/3))).exists
  rw [gap k hk] at he
  exact hn.not_ge he

/-- Push any event through the paper's unhalved l1 comparison (2.44). -/
theorem event_bound {ι : Type} (a b : ι → ℝ) (E : ι → Prop) [DecidablePred E]
    (ha : Summable a) (hb : Summable b) :
    |(∑' i, if E i then a i else 0) - ∑' i, if E i then b i else 0| ≤
      ∑' i, |a i - b i| := by
  have he (f : ι → ℝ) (hf : Summable f) : Summable (fun i => if E i then f i else 0) := by
    have hh : (fun i => if E i then f i else 0) = ({i | E i} : Set ι).indicator f := by
      funext i; by_cases h : E i <;> simp [h]
    rw [hh]; exact hf.indicator _
  rw [← (he a ha).tsum_sub (he b hb)]
  rw [← Real.norm_eq_abs]
  refine (norm_tsum_le_tsum_norm ((he a ha).sub (he b hb)).norm).trans ?_
  refine ((he a ha).sub (he b hb)).norm.tsum_le_tsum ?_ (ha.sub hb).abs
  intro i
  by_cases h : E i <;> simp [h, Real.norm_eq_abs]

end Runs
