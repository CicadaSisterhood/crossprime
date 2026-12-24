import Mathlib

/-! A coordinate certificate over the Gaussian integers for the composite-selector
reading of Siegel–O'Dwyer v1, Theorem 5 and Remark 6. See OBSTRUCTION.md for
the number-field dictionary. All coordinates in Z² are (x,y) for x + i y.
The selector in the basis (1,1+i) has coordinates (x-y mod 6, y mod 3).
-/
namespace GaussianTrap
open Finset Filter
open scoped Topology

abbrev Point := ℤ × ℤ

def label (z : Point) : Point := ((z.1 - z.2) % 6, z.2 % 3)
def rep (j : Point) : Point := (j.1+j.2, j.2)
def trap (z : Point) : Prop := 2 ∣ z.1 - z.2
instance (z : Point) : Decidable (trap z) := by unfold trap; infer_instance

theorem selector (z w : Point) :
    label z = label w ↔ ∃ a b : ℤ, z-w = (3*a-3*b,3*a+3*b) := by
  simp only [label, Prod.ext_iff, Prod.fst_sub, Prod.snd_sub]
  constructor
  · intro h
    exact ⟨(z.1-w.1+z.2-w.2)/6, (z.2-w.2-z.1+w.1)/6, by omega⟩
  · rintro ⟨a,b,h⟩
    omega

theorem representatives (j : Point) (h : 0 ≤ j.1 ∧ j.1 < 6 ∧ 0 ≤ j.2 ∧ j.2 < 3) :
    label (rep j) = j := by
  simp only [label, rep, Prod.ext_iff]
  omega

/-- Numerators with common denominator 6. -/
def num (e : Bool) (u : Point) : Point :=
  if e then (7*u.1+9*u.2, 7*u.1-7*u.2) else (u.1+u.2, u.1-u.2)

def expanding (j : Point) := decide (2 ∣ j.1)

theorem exactSelection (j z : Point)
    (hj : 0 ≤ j.1 ∧ j.1 < 6 ∧ 0 ≤ j.2 ∧ j.2 < 3) :
    (6 ∣ (num (expanding j) (z-rep j)).1 ∧ 6 ∣ (num (expanding j) (z-rep j)).2)
      ↔ label z = j := by
  cases h : expanding j <;> simp only [num, rep, label, Prod.ext_iff, Prod.fst_sub,
    Prod.snd_sub, Bool.false_eq_true, if_false, if_true] <;> omega

def H (z : Point) : Point :=
  let v := num (expanding (label z)) (z-rep (label z))
  (v.1/6, v.2/6)

theorem selected (z : Point) :
    (6*(H z).1, 6*(H z).2) = num (expanding (label z)) (z-rep (label z)) := by
  obtain ⟨ha,hb⟩ := (exactSelection (label z) z (by unfold label; dsimp; omega)).mpr rfl
  exact Prod.ext (Int.mul_ediv_cancel' ha) (Int.mul_ediv_cancel' hb)

theorem invariant (z : Point) (hz : trap z) : trap (H z) := by
  have he : expanding (label z) = true := by
    simp [expanding, label]; unfold trap at hz; omega
  have h := selected z
  rw [he] at h
  simp [num, rep, label, Prod.ext_iff] at h
  unfold trap
  omega

/-- Scalar extension, with numerator as in num. -/
def lin (e : Bool) (x y : ℚ) : ℚ × ℚ :=
  if e then ((7*x+9*y)/6,(7*x-7*y)/6) else ((x+y)/6,(x-y)/6)

theorem matrices (e : Bool) (x y : ℚ) :
    (lin e x y = (0,0) ↔ x = 0 ∧ y = 0) ∧
    (lin true x y = (x,y) ↔ x = 0 ∧ y = 0) := by
  cases e <;> simp [lin,Prod.ext_iff] <;> constructor <;> constructor <;>
    rintro ⟨a,b⟩ <;> constructor <;> linarith

/-- MH2 and MH4 at the inert prime (3). Use coordinates a=x-y, b=y.
Multiplication by 3 after either branch gives an isometry. -/
local notation "v" => padicNorm 3

theorem similarity (e : Bool) (x y : ℚ) :
    max (v (3*((lin e x y).1 - (lin e x y).2))) (v (3*(lin e x y).2)) =
      max (v (x-y)) (v y) ∧
    max (v ((lin e x y).1 - (lin e x y).2)) (v (lin e x y).2) =
      3 * max (v (x-y)) (v y) := by
  have h2 : v 2 = 1 := by simpa using (padicNorm.nat_eq_one_iff (p := 3) 2).mpr (by decide)
  have h7 : v 7 = 1 := by simpa using (padicNorm.nat_eq_one_iff (p := 3) 7).mpr (by decide)
  have h8 : v 8 = 1 := by simpa using (padicNorm.nat_eq_one_iff (p := 3) 8).mpr (by decide)
  have h3 : v 3 = 1/3 := by simpa [one_div] using padicNorm.padicNorm_p_of_prime (p := 3)
  have h : max (v (3*((lin e x y).1 - (lin e x y).2))) (v (3*(lin e x y).2)) =
      max (v (x-y)) (v y) := by
    cases e
    · rw [show 3*((lin false x y).1 - (lin false x y).2) = y by simp [lin]; ring,
          show 3*(lin false x y).2 = (x-y)/2 by simp [lin]; ring,
          padicNorm.div, h2, div_one, max_comm]
    · rw [show 3*((lin true x y).1 - (lin true x y).2) = 8*y by simp [lin]; ring,
          show 3*(lin true x y).2 = 7*(x-y)/2 by simp [lin]; ring,
          padicNorm.div, padicNorm.mul, padicNorm.mul, h7, h8, h2, one_mul, one_mul,
          div_one, max_comm]
  refine ⟨h,?_⟩
  rw [padicNorm.mul, padicNorm.mul, h3,
      ← mul_max_of_nonneg _ _ (by norm_num : (0:ℚ) ≤ 1/3)] at h
  linarith

/-- Bounds for squared Euclidean operator norms. -/
theorem archimedean (x y : ℝ) :
    (7*x+9*y)^2 + (7*x-7*y)^2 ≤ 36*4*(x^2+y^2) ∧
    (x+y)^2 + (x-y)^2 = 36*(1/18)*(x^2+y^2) := by
  constructor
  · nlinarith [sq_nonneg (x-y)]
  · ring

theorem dimension : (4 * (1/18 : ℚ))^9 < 1 ∧ 17^2 * (4 * (1/18 : ℚ))^9 < 1 := by
  norm_num

def sq (z : Point) : ℤ := z.1^2+z.2^2

theorem largeStep (z : Point) (hz : trap z) (hs : 900 ≤ sq z) : sq z < sq (H z) := by
  have he : expanding (label z) = true := by
    simp [expanding, label]; unfold trap at hz; omega
  have h := selected z
  rw [he] at h
  let u := z-rep (label z)
  have hb : sq (rep (label z)) ≤ 53 := by
    obtain ⟨a,b⟩ : (0 ≤ (rep (label z)).1 ∧ (rep (label z)).1 ≤ 7) ∧
        (0 ≤ (rep (label z)).2 ∧ (rep (label z)).2 ≤ 2) := by
      simp only [rep,label]; omega
    unfold sq
    nlinarith
  have ht (w : Point) : 3*sq z ≤ 4*sq (z-w) + 12*sq w := by
    simp only [sq,Prod.fst_sub,Prod.snd_sub]
    nlinarith [sq_nonneg (z.1-4*w.1),sq_nonneg (z.2-4*w.2)]
  have hu : 84*sq u ≤ 36*sq (H z) := by
    have h1 : 6*(H z).1 = 7*u.1+9*u.2 := congrArg Prod.fst h
    have h2 : 6*(H z).2 = 7*u.1-7*u.2 := congrArg Prod.snd h
    unfold sq
    nlinarith [congrArg (· ^ 2) h1, congrArg (· ^ 2) h2, sq_nonneg (u.1+u.2)]
  have hh : 3*sq z ≤ 4*sq u + 12*sq (rep (label z)) := ht _
  linarith

theorem escape (z : Point) (hz : trap z) (hs : 900 ≤ sq z) (n : ℕ) :
    trap (H^[n] z) ∧ sq z + n ≤ sq (H^[n] z) := by
  induction n with
  | zero => simp [hz]
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact ⟨invariant _ ih.1, by have := largeStep _ ih.1 (by omega); omega⟩
end GaussianTrap

namespace GaussianTrap
open Finset Filter
open scoped Topology
noncomputable section

def radius (z : Point) : ℝ := Real.sqrt (sq z)
def test (z : Point) : ℝ := radius z - 30
def succeeds (z : Point) : Prop := ∃ n : ℕ, radius (H^[n] z) < test z

theorem growth (M : ℝ) : ∀ z : Point, M + 30 < radius z → M < test z :=
  fun _ h => by unfold test; linarith

theorem outside {z : Point} (h : succeeds z) : 900 ≤ sq z ∧ ¬trap z := by
  obtain ⟨n,hn⟩ := h
  unfold test radius at hn
  have hr : (30:ℝ) < Real.sqrt (sq z) := by linarith [Real.sqrt_nonneg (sq (H^[n] z))]
  have hl : (900:ℝ) ≤ sq z := by linarith [(Real.lt_sqrt (by norm_num : (0:ℝ) ≤ 30)).mp hr]
  have hs : 900 ≤ sq z := by exact_mod_cast hl
  refine ⟨hs, fun hz => ?_⟩
  have he : sq z ≤ sq (H^[n] z) := by have := escape z hz hs n; omega
  have hc : (sq z : ℝ) ≤ sq (H^[n] z) := by exact_mod_cast he
  linarith [Real.sqrt_le_sqrt hc]

/-- Map every successful point into the trapped part of the same punctured
disk. Retain the unit displacement to make the map injective. -/
def dirs : Finset Point := {(1,0),(-1,0),(0,1),(0,-1)}
def dir (z : Point) : Point :=
  if 0 < z.1 then (1,0) else if z.1 < 0 then (-1,0) else
  if 0 < z.2 then (0,1) else (0,-1)
def push (z : Point) : Point × Point := (z-dir z,dir z)

theorem push_inj : Function.Injective push := by
  intro a b h
  simpa [push] using congrArg (fun p : Point × Point => p.1+p.2) h

theorem inward (z : Point) (h : succeeds z) :
    dir z ∈ dirs ∧ trap (z-dir z) ∧ 0 < sq (z-dir z) ∧ sq (z-dir z) ≤ sq z := by
  obtain ⟨hs,ht⟩ := outside h
  have hn : ∀ u : Point, ¬trap u → 900 ≤ sq u → ∀ d ∈ dirs, u ≠ d := by
    intro u _ hu d hd he
    subst u
    simp [dirs] at hd
    rcases hd with rfl|rfl|rfl|rfl <;> norm_num [sq] at hu
  have hm : dir z ∈ dirs := by unfold dir; split_ifs <;> simp [dirs]
  have hp : 0 < sq (z-dir z) := by
    have hne := hn z ht hs (dir z) hm
    by_contra! he
    apply hne
    simp only [sq, Prod.fst_sub, Prod.snd_sub] at he
    apply Prod.ext <;> nlinarith [sq_nonneg (z.1-(dir z).1),sq_nonneg (z.2-(dir z).2)]
  refine ⟨hm,?_,hp,?_⟩
  · unfold trap at *
    unfold dir
    split_ifs <;> simp only [Prod.fst_sub, Prod.snd_sub] <;> omega
  · unfold trap at ht
    unfold dir
    split_ifs <;> simp only [sq,Prod.fst_sub,Prod.snd_sub] <;> try nlinarith
    have hz : z.2 < 0 := by omega
    nlinarith

def wt (z : Point) : ℝ := (sq z : ℝ)⁻¹
theorem wt_nn (z : Point) : 0 ≤ wt z := by unfold wt sq; push_cast; positivity

/-- Exact weighted inequality for every finite punctured disk and every
subset on which the strict orbit inequality holds. R is the squared radius. -/
theorem mass (R : ℝ) (D S : Finset Point)
    (hd : ∀ z, z ∈ D ↔ 0 < sq z ∧ (sq z : ℝ) ≤ R)
    (hs : S ⊆ D) (hp : ∀ z ∈ S, succeeds z) :
    5 * ∑ z ∈ S, wt z ≤ 4 * ∑ z ∈ D, wt z := by
  have hi : S.image push ⊆ (D \ S) ×ˢ dirs := by
    intro q hq
    obtain ⟨z,hz,rfl⟩ := mem_image.mp hq
    obtain ⟨hm,ht,hpos,hle⟩ := inward z (hp z hz)
    have hl : (sq (z-dir z) : ℝ) ≤ sq z := by exact_mod_cast hle
    exact mem_product.mpr ⟨mem_sdiff.mpr ⟨(hd _).mpr ⟨hpos, hl.trans ((hd z).mp (hs hz)).2⟩,
      fun h => (outside (hp _ h)).2 ht⟩, hm⟩
  have hw : ∑ z ∈ S, wt z ≤ ∑ q ∈ S.image push, wt q.1 := by
    rw [sum_image push_inj.injOn]
    apply sum_le_sum
    intro z hz
    obtain ⟨_,_,hpos,hle⟩ := inward z (hp z hz)
    exact inv_anti₀ (by dsimp [push]; exact_mod_cast hpos) (by dsimp [push]; exact_mod_cast hle)
  have hb := hw.trans (sum_le_sum_of_subset_of_nonneg hi (fun z _ _ => wt_nn z.1))
  rw [sum_product_right] at hb
  dsimp only at hb
  rw [sum_const, show dirs.card = 4 by decide, nsmul_eq_mul] at hb
  norm_num at hb
  linarith [sum_sdiff hs (f := wt)]

theorem ratio (R : ℝ) (D S : Finset Point)
    (hd : ∀ z, z ∈ D ↔ 0 < sq z ∧ (sq z : ℝ) ≤ R)
    (hs : S ⊆ D) (hp : ∀ z ∈ S, succeeds z) :
    (∑ z ∈ S, wt z) / (∑ z ∈ D, wt z) ≤ 4/5 := by
  have h : 0 ≤ ∑ z ∈ D, wt z := sum_nonneg fun z _ => wt_nn z
  rcases h.eq_or_lt with h|h
  · rw [← h]; norm_num
  exact (div_le_iff₀ h).mpr (by linarith [mass R D S hd hs hp])

/-- Exhibit the actual disks, indexed by integer radii. -/
def disk (n : ℕ) : Finset Point :=
  ((Icc (-(n:ℤ)) n) ×ˢ (Icc (-(n:ℤ)) n)).filter fun z => 0 < sq z ∧ sq z ≤ (n:ℤ)^2

theorem mem_disk (n : ℕ) (z : Point) :
    z ∈ disk n ↔ 0 < sq z ∧ (sq z : ℝ) ≤ (n:ℝ)^2 := by
  simp only [disk, mem_filter, mem_product, mem_Icc]
  have h : (sq z : ℝ) ≤ (n:ℝ)^2 ↔ sq z ≤ (n:ℤ)^2 := by norm_cast
  rw [h]
  refine ⟨And.right,fun hz => ⟨?_,hz⟩⟩
  unfold sq at hz
  have hn : (0:ℤ) ≤ n := by omega
  constructor <;> constructor <;> nlinarith [sq_nonneg z.1,sq_nonneg z.2]

open Classical in
def logRatio (S : Set Point) (n : ℕ) : ℝ :=
  (∑ z ∈ (disk n).filter (· ∈ S), wt z) / ∑ z ∈ disk n, wt z

theorem no_density_one :
    ¬ ∃ S : Set Point, Tendsto (logRatio S) atTop (𝓝 1) ∧ ∀ z ∈ S, succeeds z := by
  classical
  rintro ⟨S,hl,hg⟩
  obtain ⟨n,hn⟩ := (hl.eventually_const_lt (by norm_num : (4:ℝ)/5 < 1)).exists
  exact hn.not_ge (ratio _ (disk n) ((disk n).filter (· ∈ S)) (mem_disk n)
    (filter_subset _ _) fun z h => hg z (mem_filter.mp h).2)

end
end GaussianTrap

namespace GaussianTrap

/-- Mod 3 the norm vanishes only at the origin. -/
theorem inert (x y : ZMod 3) : x^2 + y^2 = 0 ↔ x = 0 ∧ y = 0 := by
  revert x y
  decide

theorem linear_num (e : Bool) (u : Point) :
    lin e u.1 u.2 = ((num e u).1 / (6:ℚ), (num e u).2 / (6:ℚ)) := by
  cases e <;> simp [lin,num]

theorem mu : padicValRat 3 (1/3) = -1 := by
  have h : padicValRat 3 3 = 1 := by simpa using padicValRat.self (p := 3) (by decide)
  rw [padicValRat.div (by norm_num) (by norm_num),h]; norm_num

def labels : Finset Point := (Finset.range 6 ×ˢ Finset.range 3).image
  (fun j => ((j.1:ℤ),(j.2:ℤ)))

theorem census : labels.card = 18 ∧ (labels.filter (fun j => expanding j)).card = 9 ∧
    (labels.filter (fun j => ¬expanding j)).card = 9 := by decide

theorem is_label (j : Point) :
    j ∈ labels ↔ 0 ≤ j.1 ∧ j.1 < 6 ∧ 0 ≤ j.2 ∧ j.2 < 3 := by
  simp only [labels,Finset.mem_image,Finset.mem_product,Finset.mem_range, Prod.ext_iff]
  constructor
  · rintro ⟨⟨a,b⟩,h⟩
    dsimp at h
    omega
  · intro h
    exact ⟨(j.1.toNat,j.2.toNat),by dsimp; omega⟩

end GaussianTrap
