import Crossprime.Converse.Limit
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

/-- The input is integral at 2 by type. Rationality is tested in its fraction field. -/
def RationalInput (a : ℤ_[2]) : Prop := ∃ q : ℚ, (a : ℚ_[2]) = q

def WitnessPlace (s : System) (L : AbsoluteValue K ℝ) : Prop :=
  ∃ n : ℕ, 0 < n ∧ Contracts s L (digits n)

/-- Theorem 6.1 converse, restricted to the field and ideal of Integers.lean.
The specified place witnesses (i) for some positive integer. -/
def SpecifiedConverse : Prop :=
  ∀ s : System, Valid s → HypI s → HypII s →
    ∀ (x : O) (a : ℤ_[2]), RationalInput a →
      ∀ L, WitnessPlace s L → Value s L a x → x ∈ Function.periodicPts s.H

def ExistentialConverse : Prop :=
  ∀ s : System, Valid s → HypI s → HypII s →
    ∀ (x : O) (a : ℤ_[2]), RationalInput a →
      (∃ L, WitnessPlace s L ∧ Value s L a x) → x ∈ Function.periodicPts s.H

theorem readings : SpecifiedConverse ↔ ExistentialConverse := by
  constructor
  · rintro h s hv hi hii x a ha ⟨L,hL,hx⟩
    exact h s hv hi hii x a ha L hL hx
  · exact fun h s hv hi hii x a ha L hL hx => h s hv hi hii x a ha ⟨L,hL,hx⟩

theorem code : RationalInput (-2) ∧ ∀ n : ℕ, (-2 : ℤ_[2]) ≠ n := by
  constructor
  · exact ⟨-2,by norm_num; rfl⟩
  · intro n hn
    have he : (-2 : ℤ) = n := by
      apply Int.cast_injective (α := ℤ_[2])
      push_cast
      exact hn
    omega

theorem start_value : (startO:K) = -9 - 18*t := by
  change pair ((-9:ℤ):ℚ) ((-18:ℤ):ℚ) = _
  rw [repr, map_intCast, map_intCast]
  push_cast
  ring

theorem concrete :
    Valid system ∧ HypI system ∧ HypII system ∧
    (∀ u, u ≠ [] → Contracts system A u) ∧
    RationalInput (-2) ∧ (∀ n : ℕ, (-2 : ℤ_[2]) ≠ n) ∧
    WitnessPlace system A ∧ Value system A (-2) startO ∧
    startO ∉ Function.periodicPts system.H :=
  ⟨valid, condition_i, condition_ii, every_word, code.1, code.2,
   ⟨1,by decide,canonical 1 (by decide)⟩,full_limit,nonperiodic⟩

theorem counterexample :
    ∃ (s : System) (x : O) (a : ℤ_[2]) (L : AbsoluteValue K ℝ),
      Valid s ∧ HypI s ∧ HypII s ∧ RationalInput a ∧ (∀ n : ℕ, a ≠ n) ∧
      WitnessPlace s L ∧ Value s L a x ∧ x ∉ Function.periodicPts s.H := by
  obtain ⟨hv,hi,hii,_,ha,hn,hL,hx,hp⟩ := concrete
  exact ⟨system,startO,-2,A,hv,hi,hii,ha,hn,hL,hx,hp⟩

theorem not_specified : ¬ SpecifiedConverse := by
  obtain ⟨s,x,a,L,hv,hi,hii,ha,_,hL,hx,hp⟩ := counterexample
  exact fun h => hp (h s hv hi hii x a ha L hL hx)

theorem not_existential : ¬ ExistentialConverse :=
  fun h => not_specified (readings.mpr h)
