import Mathlib

namespace Crossprime.Converse

def digits (n : ℕ) : List Bool := (Nat.digits 2 n).map (fun d => decide (d = 1))

noncomputable def residue (a : ℤ_[2]) (N : ℕ) := (PadicInt.toZModPow N a).val

def width (N : ℕ) : List Bool :=
  match N with
  | 0 => []
  | k+1 => false :: List.replicate k true

def run {α : Type*} (B : Bool → α → α) (u : List Bool) (x : α) : α :=
  u.foldr B x

theorem order {α : Type*} (B : Bool → α → α) (u v : List Bool) (x : α) :
    run B (u ++ v) x = run B u (run B v x) := List.foldr_append

theorem padding {α : Type*} (B : Bool → α → α) (x : α) (h : B false x = x)
    (u : List Bool) (n : ℕ) : run B (u ++ List.replicate n false) x = run B u x := by
  rw [order]
  suffices run B (List.replicate n false) x = x by rw [this]
  induction n with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ]; exact (congrArg (B false) ih).trans h

theorem residue_neg (N : ℕ) : residue (-2) N = 2^N - 2 := by
  cases N with
  | zero => rw [residue, map_neg, map_ofNat]; decide
  | succ n =>
    cases n with
    | zero => rw [residue, map_neg, map_ofNat]; decide
    | succ k =>
      have h : 2 < 2^(k+2) := by
        rw [pow_succ,pow_succ]
        have : 0 < 2^k := by positivity
        omega
      haveI : NeZero (2 : ZMod (2^(k+2))) := by
        constructor
        intro he
        have hh := congrArg ZMod.val he
        rw [ZMod.val_ofNat_of_lt h, ZMod.val_zero] at hh
        contradiction
      rw [residue, map_neg, map_ofNat, ZMod.val_neg_of_ne_zero, ZMod.val_ofNat_of_lt h]

theorem ones (k : ℕ) : digits (2^k-1) = List.replicate k true := by
  induction k with
  | zero => simp [digits]
  | succ k ih =>
    have : 0 < 2^k := by positivity
    unfold digits at *
    rw [pow_succ, Nat.digits_of_two_le_of_pos (by decide) (by omega),
      show (2^k*2-1)/2 = 2^k-1 by omega, show (2^k*2-1)%2 = 1 by omega,
      List.map_cons, ih, List.replicate_succ]
    rfl

theorem spelling (k : ℕ) : digits (residue (-2) (k+2)) = width (k+2) := by
  rw [residue_neg, pow_succ]
  have : 0 < 2^k := by positivity
  have hp : 1 < 2^(k+1) := by rw [pow_succ]; omega
  unfold digits
  rw [Nat.digits_of_two_le_of_pos (by decide) (by omega),
    show (2^(k+1)*2-2)/2 = 2^(k+1)-1 by omega,
    show (2^(k+1)*2-2)%2 = 0 by omega, List.map_cons]
  exact congrArg (List.cons false) (ones (k+1))

theorem boundaries :
    digits (residue (-2) 0) = [] ∧ width 0 = [] ∧
    digits (residue (-2) 1) = [] ∧ width 1 = [false] ∧ width 2 = [false,true] := by
  simp [residue_neg,digits,width]

theorem eval_width {α : Type*} (B : Bool → α → α) (x : α) (h : B false x = x)
    (N : ℕ) : run B (digits (residue (-2) N)) x = run B (width N) x := by
  match N with
  | 0 => rw [boundaries.1]; rfl
  | 1 => rw [boundaries.2.2.1]; exact h.symm
  | k+2 => rw [spelling]
