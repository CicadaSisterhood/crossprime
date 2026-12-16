import Mathlib

namespace Crossprime.Exploration.Orbit

/-- Coordinates in the basis (1, √2). True is the odd branch. -/
def branch (j : Bool) (x : ℚ × ℚ) : ℚ × ℚ :=
  (6 * x.2, 3 * x.1 / 2 + 3 * x.2 + if j then 33 / 2 else 0)

def tailPoint : ℚ × ℚ := (-9, -3 / 2)
def start : ℚ × ℚ := (-9, -18)

theorem tail_and_prefix :
    branch true tailPoint = tailPoint ∧ branch false tailPoint = start := by
  norm_num [branch, tailPoint, start, Prod.ext_iff]

/-- Even arbitrary choices of branch cannot return this point to itself. -/
theorem no_return (x : ℕ → ℚ × ℚ) (hx : x 0 = start)
    (step : ∀ n, ∃ j, x (n+1) = branch j (x n)) (n : ℕ) :
    x (n+1) ≠ start := by
  have inv (m : ℕ) : (x m).1 ≤ -9 ∧ (x m).2 ≤ -18 := by
    induction m with
    | zero => norm_num [hx, start]
    | succ k ih =>
      obtain ⟨j, hj⟩ := step k
      rcases ih with ⟨ha, hb⟩
      rw [hj]
      cases j <;> norm_num [branch] <;> constructor <;> linarith
  obtain ⟨j, hj⟩ := step n
  intro he
  have h := congrArg Prod.fst (hj.symm.trans he)
  change 6 * (x n).2 = -9 at h
  linarith [(inv n).2]

end Crossprime.Exploration.Orbit
