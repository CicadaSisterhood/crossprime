import Crossprime.Converse.Norms
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open Exploration.Orbit Filter Topology UniformSpace

def w := coord.symm tailPoint

theorem tail : B true w = w ∧ B false w = (startO:K) := by
  constructor <;> apply coord.injective <;> rw [transport,w,LinearEquiv.apply_symm_apply]
  · exact tail_and_prefix.1
  · rw [start_coord]; exact tail_and_prefix.2

theorem tail_not_integral : ¬ IsIntegral ℤ w := by
  intro h
  obtain ⟨z,hz⟩ := ((integral_pair (-9) (-3/2)).mp h).2
  have he : 2*z = -3 := by
    apply Int.cast_injective (α := ℚ)
    push_cast
    linarith
  omega

def System.X (s : System) (a : ℤ_[2]) (N : ℕ) : K :=
  run s.B (digits (residue a N)) 0

theorem truncation (k : ℕ) :
    system.X (-2) (k+1) = B false ((B true)^[k] 0) ∧
    system.X (-2) (k+1) = (startO:K) - R^[k+1] w := by
  have rep (x : K) (n : ℕ) : run B (List.replicate n true) x = (B true)^[n] x := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [List.replicate_succ,Function.iterate_succ_apply']
      exact congrArg (B true) ih
  have hw : run B (width (k+1)) w = (startO:K) := by
    change B false (run B (List.replicate k true) w) = _
    rw [rep, Function.IsFixedPt.iterate tail.1 k, tail.2]
  change run B (digits (residue (-2) (k+1))) 0 = _ ∧
    run B (digits (residue (-2) (k+1))) 0 = _
  rw [eval_width B 0 centered]
  refine ⟨congrArg (B false) (rep 0 k),?_⟩
  have he := linear_part system (width (k+1)) w
  rw [multiplier, show (width (k+1)).length = k+1 by simp [width]] at he
  change run B _ w = _ + run B _ 0 at he
  rw [hw] at he
  exact eq_sub_of_add_eq' he.symm

theorem error_bound (N : ℕ) (h : 0 < N) :
    A (system.X (-2) N - (startO:K)) ≤ (1/3:ℝ)^N * A w := by
  cases N with
  | zero => omega
  | succ n =>
    rw [(truncation n).2,sub_right_comm,sub_self,zero_sub,map_neg_eq_map]
    exact iter_bound _ _

abbrev Local (L : AbsoluteValue K ℝ) := Completion (WithAbs L)

def embed (L : AbsoluteValue K ℝ) (x : K) : Local L := (WithAbs.equiv L).symm x

theorem distance (L : AbsoluteValue K ℝ) (x y : K) :
    ‖embed L x - embed L y‖ = L (x-y) := by
  unfold embed
  rw [← Completion.coe_sub, ← map_sub,Completion.norm_coe,WithAbs.norm_eq_apply_ofAbs]
  rfl

def Value (s : System) (L : AbsoluteValue K ℝ) (a : ℤ_[2]) (x : O) :=
  Tendsto (fun n => embed L (s.X a n)) atTop (𝓝 (embed L x))

theorem full_limit : Value system A (-2) startO := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/3)
    (by norm_num : (1:ℝ)/3 < 1)).mul_const (A w)
  rw [zero_mul] at h
  refine squeeze_zero' (Eventually.of_forall (fun n => norm_nonneg _)) ?_ h
  filter_upwards [eventually_gt_atTop 0] with n hn
  rw [distance]
  exact error_bound n hn

theorem embed_injective (L : AbsoluteValue K ℝ) : Function.Injective (embed L) := by
  intro x y h
  have he := distance L x y
  rw [h,sub_self,norm_zero] at he
  exact sub_eq_zero.mp (L.eq_zero.mp he.symm)

theorem odd_start : digit startO = true := by
  rw [← Bool.not_eq_false, parity (x := startO) (a := -9) (b := -18) rfl]
  decide
