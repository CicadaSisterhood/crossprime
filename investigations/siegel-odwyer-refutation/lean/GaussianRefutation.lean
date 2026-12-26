import GaussianLocal

/-! A counterexample to the Gaussian instance of S v1 Theorem 5, with
selected cosets, Remark 6, modulus (1.4) and punctured disks (2.41).
The statement quantifies over all selectors of index 18 via quotient
enumerations by J and all affine systems, including arbitrary constants. -/
namespace GaussianField
open GaussianTrap NumberField
attribute [local instance high] QuadraticAlgebra.instAlgebra
noncomputable section

open Filter Finset IsDedekindDomain
open scoped Topology NNReal
open Classical

def window (x : ℝ) := (disk ⌈x⌉₊).filter fun z => radius z ≤ x
def ball (x : ℝ) : Finset O := (window x).map points.toEmbedding

theorem window_spec (x : ℝ) (z : Point) :
    z ∈ window x ↔ 0 < GaussianTrap.sq z ∧ (GaussianTrap.sq z:ℝ) ≤ x^2 ∧ 0 ≤ x := by
  rw [window,mem_filter,mem_disk,radius,Real.sqrt_le_iff]
  have h := Nat.le_ceil x
  constructor
  · rintro ⟨⟨ha,_⟩,hb,hc⟩; exact ⟨ha,hc,hb⟩
  · rintro ⟨ha,hb,hc⟩
    exact ⟨⟨ha,hb.trans (pow_le_pow_left₀ hc h 2)⟩,hc,hb⟩

theorem ball_spec (x : ℝ) (z : O) : z ∈ ball x ↔ 0 < R z ∧ R z ≤ x := by
  obtain ⟨a,rfl⟩ := pt_surj z
  change points.toEmbedding a ∈ (window x).map points.toEmbedding ↔ 0 < R (pt a) ∧ R (pt a) ≤ x
  rw [Finset.mem_map',window_spec,R_pt,radius,Real.sqrt_pos,Real.sqrt_le_iff]
  norm_cast
  tauto

def weight (z : O) : ℝ := (R z ^ Module.finrank ℚ K)⁻¹
def proportion (S : Set O) (x : ℝ) :=
  (∑ z ∈ (ball x).filter (· ∈ S), weight z) / ∑ z ∈ ball x, weight z

theorem weight_pt (z : Point) : weight (pt z) = wt z := by
  rw [weight,degree,R_pt_sq]; rfl

def Grows (f : O → ℝ) := ∀ M : ℝ, ∃ B : ℝ, ∀ z : O, B < R z → M < f z

def AlmostBounded (s : System) :=
  ∀ f : O → ℝ, Grows f → ∃ S : Set O, Tendsto (proportion S) atTop (𝓝 1) ∧
    ∀ z ∈ S, ∃ n : ℕ, R (s.act^[n] z) < f z

def threshold (z : O) : ℝ := R z - 30

theorem grows : Grows threshold := by
  intro M
  exact ⟨M+30,fun z hz => by unfold threshold; linarith⟩

theorem uniform_obstruction (S : Set O)
    (hit : ∀ z ∈ S, ∃ n : ℕ, R (witness.act^[n] z) < threshold z)
    (x : ℝ) (hx : 0 ≤ x) : proportion S x ≤ 4/5 := by
  have hd (z : Point) : z ∈ window x ↔ 0 < GaussianTrap.sq z ∧ (GaussianTrap.sq z:ℝ) ≤ x^2 := by
    rw [window_spec,and_iff_left hx]
  have hh : ∀ z ∈ (window x).filter (fun a => pt a ∈ S), succeeds z := by
    intro z hz
    obtain ⟨n,hn⟩ := hit (pt z) (mem_filter.mp hz).2
    rw [iterate,R_pt,threshold,R_pt] at hn
    exact ⟨n,hn⟩
  have hw (z : Point) : weight (points.toEmbedding z) = wt z := weight_pt z
  unfold proportion ball
  rw [filter_map,sum_map,sum_map]
  simp only [hw]
  exact ratio _ _ _ hd (filter_subset _ _) hh

theorem failure : ¬ AlmostBounded witness := by
  intro h
  obtain ⟨S,hl,hh⟩ := h threshold grows
  obtain ⟨x,hx,hg⟩ := ((eventually_ge_atTop (0:ℝ)).and
    (hl.eventually_const_lt (by norm_num : (4:ℝ)/5 < 1))).exists
  exact hg.not_ge (uniform_obstruction S hh x hx)

/-- The multiplicative valuation inequality encodes additive order ≤ -1.
The same prime and choice of absolute value serve every branch. -/
def LocalConditions (L : Ideal O) (s : System) :=
  ∃ (v : HeightOneSpectrum O) (b : ℝ≥0) (hb : 1 < b), v.asIdeal ∣ L ∧
    let N : AbsoluteValue K ℝ := v.adicAbv hb
    ∀ j, (BddAbove (ratios N (s.r j)) ∧ 1 < op N (s.r j)) ∧
      ∃ (μ : K) (u : K ≃ₗ[ℚ] K), μ ≠ 0 ∧ WithZero.exp 1 ≤ v.valuation K μ ∧
        (∀ z, N (u z) = N z) ∧ ∀ z, s.r j z = μ * u z

structure Hypotheses (L : Ideal O) (e : J ≃ (O ⧸ L)) (s : System) : Prop where
  nonzero : L ≠ ⊥
  properIdeal : L ≠ ⊤
  index_ge : 2 ≤ Nat.card (O ⧸ L)
  hydra : Valid L e s
  finite : ∀ j, BddAbove (ratios R (s.r j))
  mh1 : rho s < 1
  mh2_mh4 : LocalConditions L s
  mh3 : ((Nat.card (O ⧸ L) : ℝ)-1)^2 * rho s ^ Module.finrank ℚ K < 1

theorem hypotheses : Hypotheses Λ classes witness := by
  refine ⟨Λ_ne,?_,by rw [index]; decide,valid,
    fun j => (op_bounds (bound (expanding j))).1,contraction.1,?_,contraction.2⟩
  · intro h
    have hp : Λ ≤ P := Ideal.dvd_iff_le.mp ⟨Q,factors⟩
    exact P_prime.ne_top (top_unique (h ▸ hp))
  · refine ⟨primeThree,3,by norm_num,⟨Q,factors⟩,?_⟩
    intro N j
    obtain ⟨hb,he⟩ := local_op (expanding j)
    exact ⟨⟨hb,lt_of_lt_of_eq (by norm_num : (1:ℝ) < 3) he.symm⟩,
      1/3,unitPart (expanding j),by norm_num,val_scalar.ge,local_factor _⟩

def Theorem5Gaussian : Prop :=
  ∀ (L : Ideal O) (e : J ≃ (O ⧸ L)) (s : System), Hypotheses L e s → AlmostBounded s

theorem refutation : ¬ Theorem5Gaussian :=
  fun h => failure (h Λ classes witness hypotheses)

end
end GaussianField
