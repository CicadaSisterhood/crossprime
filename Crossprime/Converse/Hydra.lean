import Crossprime.Converse.Integers
import Crossprime.Exploration.Orbit
namespace Crossprime.Converse
open SqrtTwo
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open Exploration.Orbit

structure System where
  r : Bool → K ≃ₗ[ℚ] K
  c : Bool → K
  H : O → O

def System.B (s : System) (j : Bool) (x : K) := s.r j x + s.c j

structure Valid (s : System) : Prop where
  assembled : ∀ x, (s.H x : K) = s.B (digit x) x
  integral : ∀ (x : O) j, IsIntegral ℤ (s.B j x) ↔ digit x = j
  proper : Function.Bijective (fun x => x - s.r false x)
  centered : s.B false 0 = 0

def R : K ≃ₗ[ℚ] K where
  toFun x := pair (6*x.im) (3*x.re/2 + 3*x.im)
  invFun y := pair ((2*y.im-y.re)/3) (y.re/6)
  left_inv x := by ext <;> simp [pair]; ring
  right_inv x := by ext <;> simp [pair] <;> ring
  map_add' x y := by ext <;> simp [pair] <;> ring
  map_smul' c x := by ext <;> simp [pair] <;> ring

theorem proper : Function.Bijective (fun x => x - R x) := by
  let g := fun y : K => pair ((2*y.re-6*y.im)/11) (-(3*y.re/2+y.im)/11)
  apply Function.bijective_iff_has_inverse.mpr
  exact ⟨g, fun x => by ext <;> simp [g,R,pair] <;> ring,
    fun x => by ext <;> simp [g,R,pair] <;> ring⟩

def c (j : Bool) := pair 0 (if j then 33/2 else 0)

def B (j : Bool) (x : K) := R x + c j

theorem transport (j : Bool) (x : K) : coord (B j x) = branch j (coord x) := by
  simp [coord, B, R, c, pair, branch]

theorem exact_integral (x : O) (j : Bool) : IsIntegral ℤ (B j x) ↔ digit x = j := by
  obtain ⟨a,b,h⟩ := integral_coordinates x
  have hp := parity h
  rw [h]
  change IsIntegral ℤ (pair (6*(b:ℚ)+0)
    (3*(a:ℚ)/2 + 3*b + if j then 33/2 else 0)) ↔ _
  rw [integral_pair, and_iff_right (show ∃ m : ℤ, (m:ℚ) = 6*b+0 from
    ⟨6*b,by push_cast; ring⟩)]
  cases j
  · rw [hp]
    constructor
    · rintro ⟨n,hn⟩
      simp at hn
      have he : 2*n = 3*a+6*b := by
        apply Int.cast_injective (α := ℚ); push_cast; linarith
      omega
    · rintro ⟨m,hm⟩
      exact ⟨3*m+3*b,by rw [hm]; push_cast; simp; ring⟩
  · rw [if_pos rfl, ← Bool.not_eq_false, hp]
    constructor
    · rintro ⟨n,hn⟩
      have he : 2*n = 3*a+6*b+33 := by
        apply Int.cast_injective (α := ℚ); push_cast; linarith
      omega
    · intro ha
      have he : a = 2*(a/2)+1 := by omega
      generalize hq : a/2 = m at he
      exact ⟨3*m+3*b+18,by rw [he]; push_cast; ring⟩

def H (x : O) : O := ⟨_, (exact_integral x (digit x)).mpr rfl⟩

def system : System := ⟨fun _ => R, c, H⟩

theorem centered : B false 0 = 0 := by ext <;> norm_num [B,c,pair]

theorem valid : Valid system := ⟨fun _ => rfl, exact_integral, proper, centered⟩

theorem step (x : O) : coord (H x : K) = branch (digit x) (coord x) :=
  transport _ _

def startO : O := ⟨_,whole (-9) (-18)⟩

theorem start_coord : coord (startO : K) = start := by
  norm_num [coord,startO,pair,start]

theorem nonperiodic : startO ∉ Function.periodicPts H := by
  rw [Function.mem_periodicPts]
  rintro ⟨_|n,hp,hr⟩
  · omega
  apply no_return (fun k => coord (H^[k] startO : K)) start_coord _ n
  · rw [show H^[n+1] startO = startO from hr, start_coord]
  · intro k
    dsimp only
    rw [Function.iterate_succ_apply']
    exact ⟨_,step _⟩
