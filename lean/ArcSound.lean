import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.Polynomial.SpecificDegree
import Mathlib.Algebra.CharP.CharAndCard
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum.Prime
import Mathlib.FieldTheory.Finite.Basic
import ArcCheck

/-!
# Soundness of the arc checker

`HasArc F n r` says that the projective plane PG(2,F) contains an (n,r)-arc. The main result
`Coord.hasArc` says: if `ArcCheck.certOK dot q r P = true`, then `HasArc F P.length r` holds for
every field `F` that carries integer coordinates `Coord F q dot`. We build such coordinates for
every field with `q` elements, `q` prime (`coordPrime`), `q = 25` (`coord25`) and `q = 27`
(`coord27`).
-/

open scoped LinearAlgebra.Projectivization
open Projectivization ArcCheck

namespace Arcs

/-- `HasArc F n r`: the projective plane `PG(2,F) = ℙ(F³)` contains a set of `n` points that has at
most `r` points on every line. A line is given by its dual coordinates `ℓ`, and a point `p` lies on
it iff `p ⬝ ℓ = 0` (`Projectivization.orthogonal`). In the notation of finite geometry this is
`m_r(2,q) ≥ n` for `|F| = q`. -/
def HasArc (F : Type*) [Field F] (n r : ℕ) : Prop :=
  ∃ S : Finset (ℙ F (Fin 3 → F)), S.card = n ∧
    ∀ ℓ : ℙ F (Fin 3 → F), ∀ T ⊆ S, (∀ p ∈ T, p.orthogonal ℓ) → T.card ≤ r

section Projective

variable {F : Type*} [Field F]

/-- A vector whose first nonzero coordinate is `1`. -/
def Normed (v : Fin 3 → F) : Prop :=
  v 0 = 1 ∨ (v 0 = 0 ∧ v 1 = 1) ∨ (v 0 = 0 ∧ v 1 = 0 ∧ v 2 = 1)

lemma Normed.ne_zero {v : Fin 3 → F} (h : Normed v) : v ≠ 0 := by
  rintro rfl
  simp [Normed] at h

lemma Normed.eq_of_smul {u v : Fin 3 → F} (hu : Normed u) (hv : Normed v) {c : F}
    (h : c • v = u) : u = v := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp only [Pi.smul_apply, smul_eq_mul] at h0 h1 h2
  have hc : c = 1 := by
    rcases hv with hv | ⟨hv0, hv1⟩ | ⟨hv0, hv1, hv2⟩ <;>
    rcases hu with hu | ⟨hu0, hu1⟩ | ⟨hu0, hu1, hu2⟩ <;> simp_all
  subst hc
  simpa using h.symm

lemma exists_normed (w : Fin 3 → F) (hw : w ≠ 0) : ∃ n, Normed n ∧ ∃ c : F, c • n = w := by
  by_cases h0 : w 0 = 0
  · by_cases h1 : w 1 = 0
    · have h2 : w 2 ≠ 0 := by
        intro h2
        apply hw
        funext i
        fin_cases i <;> simp [h0, h1, h2]
      refine ⟨(w 2)⁻¹ • w, Or.inr (Or.inr ⟨?_, ?_, ?_⟩), w 2, ?_⟩
      · simp [h0]
      · simp [h1]
      · simp [h2]
      · rw [smul_smul, mul_inv_cancel₀ h2, one_smul]
    · refine ⟨(w 1)⁻¹ • w, Or.inr (Or.inl ⟨?_, ?_⟩), w 1, ?_⟩
      · simp [h0]
      · simp [h1]
      · rw [smul_smul, mul_inv_cancel₀ h1, one_smul]
  · refine ⟨(w 0)⁻¹ • w, Or.inl ?_, w 0, ?_⟩
    · simp [h0]
    · rw [smul_smul, mul_inv_cancel₀ h0, one_smul]

/-- A finite set of normalized vectors with at most `r` of them on each normalized line gives an
(|T|, r)-arc. -/
theorem hasArc_of_normed [DecidableEq F] (T : Finset (Fin 3 → F)) (r : ℕ)
    (hT : ∀ v ∈ T, Normed v)
    (hL : ∀ w, Normed w → (T.filter fun v => v ⬝ᵥ w = 0).card ≤ r) :
    HasArc F T.card r := by
  classical
  have hn0 : Normed (![0, 0, 1] : Fin 3 → F) := Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)
  let f : (Fin 3 → F) → ℙ F (Fin 3 → F) := fun v =>
    if h : v = 0 then mk F _ hn0.ne_zero else mk F v h
  have hf : ∀ v (hv : v ≠ 0), f v = mk F v hv := fun v hv => dif_neg hv
  refine ⟨T.image f, ?_, ?_⟩
  · apply Finset.card_image_of_injOn
    intro u hu v hv huv
    have hu' := hT u hu
    have hv' := hT v hv
    rw [hf u hu'.ne_zero, hf v hv'.ne_zero, mk_eq_mk_iff'] at huv
    obtain ⟨c, hc⟩ := huv
    exact hu'.eq_of_smul hv' hc
  · intro ℓ S hS hSℓ
    obtain ⟨n, hn, c, hc⟩ := exists_normed ℓ.rep ℓ.rep_nonzero
    have hℓ : ℓ = mk F n hn.ne_zero :=
      calc ℓ = mk F ℓ.rep ℓ.rep_nonzero := (mk_rep ℓ).symm
        _ = mk F n hn.ne_zero := (mk_eq_mk_iff' F _ _ _ _).mpr ⟨c, hc⟩
    calc S.card ≤ ((T.filter fun v => v ⬝ᵥ n = 0).image f).card := by
          apply Finset.card_le_card
          intro p hp
          obtain ⟨v, hvT, rfl⟩ := Finset.mem_image.mp (hS hp)
          have hv := hT v hvT
          have hpo := hSℓ _ hp
          rw [hℓ, hf v hv.ne_zero, orthogonal_mk] at hpo
          exact Finset.mem_image.mpr ⟨v, Finset.mem_filter.mpr ⟨hvT, hpo⟩, rfl⟩
      _ ≤ (T.filter fun v => v ⬝ᵥ n = 0).card := Finset.card_image_le
      _ ≤ r := hL n hn

end Projective

section Lists

lemma incr_cons : ∀ (l : List ℕ) (a : ℕ), incr (a :: l) = true →
    (∀ c ∈ l, a < c) ∧ l.Pairwise (· < ·)
  | [], _, _ => by simp
  | b :: t, a, h => by
    simp only [incr, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨hab, ht⟩ := h
    obtain ⟨h1, h2⟩ := incr_cons t b ht
    refine ⟨?_, List.pairwise_cons.mpr ⟨h1, h2⟩⟩
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hc
    · exact hab
    · exact lt_trans hab (h1 c hc)

lemma incr_pairwise {l : List ℕ} (h : incr l = true) : l.Pairwise (· < ·) := by
  cases l with
  | nil => exact List.Pairwise.nil
  | cons a t =>
    obtain ⟨h1, h2⟩ := incr_cons t a h
    exact List.pairwise_cons.mpr ⟨h1, h2⟩

lemma nodup_of_incr {q : ℕ} {P : List Pt} (h : incr (P.map (key q)) = true) : P.Nodup :=
  List.Nodup.of_map (key q) ((incr_pairwise h).imp fun hab => ne_of_lt hab)

lemma inRange_of_mem_allLines {q : ℕ} (hq : 1 < q) {l : Pt} (hl : l ∈ allLines q) :
    inRange q l = true := by
  simp only [allLines, List.mem_cons, List.mem_append, List.mem_map, List.mem_flatMap,
    List.mem_range] at hl
  simp only [inRange, Bool.and_eq_true, decide_eq_true_eq]
  rcases hl with (rfl | ⟨a, ha, rfl⟩) | ⟨a, ha, b, hb, rfl⟩ <;> simp <;> omega

/-- The pieces `headOK` and `rowOK a` (`a < q`) together give `certOK`. -/
lemma certOK_of_parts {dot : Pt → Pt → Bool} {q r : ℕ} {P : List Pt}
    (hh : headOK dot q r P = true) (hr : ∀ a, a < q → rowOK dot q r P a = true) :
    certOK dot q r P = true := by
  simp only [headOK, Bool.and_eq_true, List.all_eq_true] at hh
  obtain ⟨⟨⟨hP, hs⟩, h0⟩, h1⟩ := hh
  simp only [certOK, Bool.and_eq_true, List.all_eq_true]
  refine ⟨⟨hP, hs⟩, fun l hl => ?_⟩
  simp only [allLines, List.mem_cons, List.mem_append, List.mem_map, List.mem_flatMap,
    List.mem_range] at hl
  rcases hl with (rfl | ⟨a, ha, rfl⟩) | ⟨a, ha, b, hb, rfl⟩
  · exact h0
  · exact h1 _ (List.mem_map.mpr ⟨a, List.mem_range.mpr ha, rfl⟩)
  · have := hr a ha
    simp only [rowOK, List.all_eq_true] at this
    exact this _ (List.mem_map.mpr ⟨b, List.mem_range.mpr hb, rfl⟩)

end Lists

/-- Integer coordinates on a field `F` with `q` elements: `φ` maps `{0, …, q-1}` bijectively onto
`F`, sends `0, 1` to `0, 1`, and `dot` detects every zero dot product. -/
structure Coord (F : Type*) [Field F] (q : ℕ) (dot : Pt → Pt → Bool) where
  φ : ℕ → F
  one_lt : 1 < q
  map_zero : φ 0 = 0
  map_one : φ 1 = 1
  inj : ∀ a b, a < q → b < q → φ a = φ b → a = b
  surj : ∀ y : F, ∃ a, a < q ∧ φ a = y
  dot_spec : ∀ l x : Pt, inRange q l = true → inRange q x = true →
    φ x.1 * φ l.1 + φ x.2.1 * φ l.2.1 + φ x.2.2 * φ l.2.2 = 0 → dot l x = true

/-- An injective map from `{0, …, q-1}` into a field with `q` elements is onto. -/
lemma surj_of_inj {F : Type*} [Fintype F] {q : ℕ} (hF : Fintype.card F = q) (φ : ℕ → F)
    (inj : ∀ a b, a < q → b < q → φ a = φ b → a = b) : ∀ y, ∃ a, a < q ∧ φ a = y := by
  classical
  have hcard : ((Finset.range q).image φ).card = Fintype.card F := by
    rw [Finset.card_image_of_injOn, Finset.card_range, hF]
    intro a ha b hb hab
    exact inj a b (Finset.mem_range.mp ha) (Finset.mem_range.mp hb) hab
  have huniv := Finset.eq_univ_of_card _ hcard
  intro y
  have hy : y ∈ (Finset.range q).image φ := huniv ▸ Finset.mem_univ y
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hy
  exact ⟨a, Finset.mem_range.mp ha, rfl⟩

namespace Coord

variable {F : Type*} [Field F] {q : ℕ} {dot : Pt → Pt → Bool} (C : Coord F q dot)

/-- The vector in `F³` of an integer triple. -/
def vec (x : Pt) : Fin 3 → F := ![C.φ x.1, C.φ x.2.1, C.φ x.2.2]

lemma vec_dot (x l : Pt) : C.vec x ⬝ᵥ C.vec l =
    C.φ x.1 * C.φ l.1 + C.φ x.2.1 * C.φ l.2.1 + C.φ x.2.2 * C.φ l.2.2 := by
  simp [vec, dotProduct, Fin.sum_univ_three]

lemma vec_inj {x y : Pt} (hx : inRange q x = true) (hy : inRange q y = true)
    (h : C.vec x = C.vec y) : x = y := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨y1, y2, y3⟩ := y
  simp only [inRange, Bool.and_eq_true, decide_eq_true_eq] at hx hy
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [vec] at h0 h1 h2
  rw [C.inj _ _ hx.1.1 hy.1.1 h0, C.inj _ _ hx.1.2 hy.1.2 h1, C.inj _ _ hx.2 hy.2 h2]

lemma vec_normed {x : Pt} (hx : normN x = true) : Normed (C.vec x) := by
  obtain ⟨a, b, c⟩ := x
  simp only [normN, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hx
  rcases hx with (h | ⟨h0, h1⟩) | ⟨⟨h0, h1⟩, h2⟩ <;> subst_vars <;>
    simp [Normed, vec, C.map_zero, C.map_one]

lemma exists_line {w : Fin 3 → F} (hw : Normed w) : ∃ l ∈ allLines q, C.vec l = w := by
  rcases hw with h0 | ⟨h0, h1⟩ | ⟨h0, h1, h2⟩
  · obtain ⟨a, ha, hφa⟩ := C.surj (w 1)
    obtain ⟨b, hb, hφb⟩ := C.surj (w 2)
    refine ⟨(1, a, b), ?_, ?_⟩
    · simp [allLines, ha, hb]
    · funext i
      fin_cases i <;> simp [vec, C.map_one, h0, hφa, hφb]
  · obtain ⟨a, ha, hφa⟩ := C.surj (w 2)
    refine ⟨(0, 1, a), ?_, ?_⟩
    · simp [allLines, ha]
    · funext i
      fin_cases i <;> simp [vec, C.map_zero, C.map_one, h0, h1, hφa]
  · refine ⟨(0, 0, 1), ?_, ?_⟩
    · simp [allLines]
    · funext i
      fin_cases i <;> simp [vec, C.map_zero, C.map_one, h0, h1, h2]

include C in
/-- **Soundness of the checker.** -/
theorem hasArc {r : ℕ} {P : List Pt} (h : certOK dot q r P = true) :
    HasArc F P.length r := by
  classical
  simp only [certOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hP, hsort⟩, hlines⟩ := h
  have hnd : P.Nodup := nodup_of_incr hsort
  have hnorm : ∀ x ∈ P, normN x = true := fun x hx => (hP x hx).1
  have hrange : ∀ x ∈ P, inRange q x = true := fun x hx => (hP x hx).2
  have hcard : (P.map C.vec).toFinset.card = P.length := by
    rw [List.toFinset_card_of_nodup, List.length_map]
    exact hnd.map_on fun x hx y hy hxy => C.vec_inj (hrange x hx) (hrange y hy) hxy
  rw [← hcard]
  apply hasArc_of_normed _ r
  · intro v hv
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hv)
    exact C.vec_normed (hnorm x hx)
  · intro w hw
    obtain ⟨l, hl, rfl⟩ := C.exists_line hw
    have hlr := inRange_of_mem_allLines C.one_lt hl
    calc ((P.map C.vec).toFinset.filter fun v => v ⬝ᵥ C.vec l = 0).card
        ≤ ((P.filter fun x => dot l x).map C.vec).toFinset.card := by
          apply Finset.card_le_card
          intro v hv
          obtain ⟨hvT, hv0⟩ := Finset.mem_filter.mp hv
          obtain ⟨x, hx, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hvT)
          rw [C.vec_dot] at hv0
          have hd := C.dot_spec l x hlr (hrange x hx) hv0
          exact List.mem_toFinset.mpr
            (List.mem_map.mpr ⟨x, List.mem_filter.mpr ⟨hx, hd⟩, rfl⟩)
      _ ≤ ((P.filter fun x => dot l x).map C.vec).length := List.toFinset_card_le _
      _ = P.countP (dot l) := by rw [List.length_map, List.countP_eq_length_filter]
      _ ≤ r := hlines l hl

end Coord

/-! ## Prime fields -/

/-- Coordinates on any field with `p` elements, `p` prime: `a ↦ (a : F)`. -/
noncomputable def coordPrime (p : ℕ) [hp : Fact p.Prime] (F : Type*) [Field F] [Fintype F]
    (hF : Fintype.card F = p) : Coord F p (dotP p) :=
  haveI : CharP F p := charP_of_card_eq_prime hF
  have inj : ∀ a b, a < p → b < p → (a : F) = (b : F) → a = b := by
    intro a b ha hb h
    have h' := (CharP.natCast_eq_natCast F p).mp h
    unfold Nat.ModEq at h'
    rwa [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at h'
  { φ := fun a => (a : F)
    one_lt := hp.out.one_lt
    map_zero := Nat.cast_zero
    map_one := Nat.cast_one
    inj := inj
    surj := surj_of_inj hF _ inj
    dot_spec := by
      intro l x _ _ h
      have h' : ((l.1 * x.1 + l.2.1 * x.2.1 + l.2.2 * x.2.2 : ℕ) : F) = 0 := by
        push_cast
        linear_combination h
      rw [CharP.cast_eq_zero_iff F p] at h'
      simp only [dotP, beq_iff_eq]
      exact Nat.mod_eq_zero_of_dvd h' }

/-! ## GF(25) = GF(5)[x]/(x^2 + 4x + 2) -/

section GF25
open Polynomial

instance : Fact (Nat.Prime 5) := ⟨by norm_num⟩

/-- The defining polynomial of GF(25) used in the certificates. -/
noncomputable def f25 : (ZMod 5)[X] := X ^ 2 + 4 * X + 2

lemma f25_natDegree : f25.natDegree = 2 := by unfold f25; compute_degree!

lemma f25_degree : f25.degree = 2 := by unfold f25; compute_degree!

lemma f25_irreducible : Irreducible f25 := by
  apply irreducible_of_degree_le_three_of_not_isRoot
  · rw [f25_natDegree]; decide
  · intro x
    have hx : ∀ y : ZMod 5, y ^ 2 + 4 * y + 2 ≠ 0 := by decide
    show ¬ (eval x f25 = 0)
    simpa [f25] using hx x

instance : Fact (Irreducible f25) := ⟨f25_irreducible⟩

/-- A field with 25 elements, `GF(5)[x]/(f25)`. -/
abbrev K25 := AdjoinRoot f25

/-- The class of `x`. -/
noncomputable abbrev α25 : K25 := AdjoinRoot.root f25

lemma K25_five : (5 : K25) = 0 := by
  have h := map_ofNat (AdjoinRoot.of f25) 5
  rw [show (OfNat.ofNat 5 : ZMod 5) = 0 by decide, map_zero] at h
  exact h.symm

lemma α25_sq : α25 ^ 2 = α25 + 3 := by
  have h : eval₂ (AdjoinRoot.of f25) α25 (X ^ 2 + 4 * X + 2) = 0 := AdjoinRoot.eval₂_root f25
  simp only [eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat] at h
  linear_combination h - (α25 + 1) * K25_five

lemma indep25 (s0 s1 : ℕ) (h : (s0 : K25) + s1 * α25 = 0) : 5 ∣ s0 ∧ 5 ∣ s1 := by
  let g : (ZMod 5)[X] := C (s0 : ZMod 5) + C (s1 : ZMod 5) * X
  have hg : AdjoinRoot.mk f25 g = 0 := by simpa [g] using h
  rw [AdjoinRoot.mk_eq_zero] at hg
  have hdeg : g.degree < f25.degree := by
    rw [f25_degree]
    calc g.degree ≤ 1 := by simp only [g]; compute_degree
      _ < 2 := by decide
  have g0 : g = 0 := eq_zero_of_dvd_of_degree_lt hg hdeg
  have c0 := congrArg (fun g => coeff g 0) g0
  have c1 := congrArg (fun g => coeff g 1) g0
  simp [g] at c0 c1
  exact ⟨(CharP.cast_eq_zero_iff (ZMod 5) 5 s0).mp c0, (CharP.cast_eq_zero_iff (ZMod 5) 5 s1).mp c1⟩

/-- The field element with base-5 digits of `a`. -/
noncomputable def φ25 (a : ℕ) : K25 := ((a % 5 : ℕ) : K25) + ((a / 5 % 5 : ℕ) : K25) * α25

lemma mul_form25 (a0 a1 b0 b1 : ℕ) :
    ((a0 : K25) + a1 * α25) * ((b0 : K25) + b1 * α25) =
      ((a0 * b0 + 3 * (a1 * b1) : ℕ) : K25) + ((a0 * b1 + a1 * b0 + a1 * b1 : ℕ) : K25) * α25 := by
  push_cast
  linear_combination ((a1 : K25) * b1) * α25_sq

lemma φ25_mul (a b : ℕ) : φ25 a * φ25 b =
    ((mul25 a b).1 : K25) + ((mul25 a b).2.1 : K25) * α25 := by
  unfold φ25 mul25
  exact mul_form25 _ _ _ _

noncomputable instance : Fintype K25 :=
  Module.fintypeOfFintype (AdjoinRoot.powerBasis (Irreducible.ne_zero f25_irreducible)).basis

lemma K25_card : Fintype.card K25 = 25 := by
  rw [Module.card_fintype (AdjoinRoot.powerBasis (Irreducible.ne_zero f25_irreducible)).basis,
    ZMod.card, Fintype.card_fin, AdjoinRoot.powerBasis_dim, f25_natDegree]
  norm_num

/-- Coordinates on any field with 25 elements. -/
noncomputable def coord25 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 25) :
    Coord F 25 dot25 :=
  let e : K25 ≃+* F := FiniteField.ringEquivOfCardEq (K25_card.trans hF.symm)
  have inj : ∀ a b, a < 25 → b < 25 → e (φ25 a) = e (φ25 b) → a = b := by
    intro a b ha hb h
    have hab := e.injective h
    unfold φ25 at hab
    have h0 : ((a % 5 + 4 * (b % 5) : ℕ) : K25) + ((a / 5 % 5 + 4 * (b / 5 % 5) : ℕ) : K25) * α25
        = 0 := by
      push_cast
      linear_combination hab + (((b % 5 : ℕ) : K25) + ((b / 5 % 5 : ℕ) : K25) * α25) * K25_five
    obtain ⟨d0, d1⟩ := indep25 _ _ h0
    have e0 : a % 5 = b % 5 := by omega
    have e1 : a / 5 % 5 = b / 5 % 5 := by omega
    omega
  { φ := fun a => e (φ25 a)
    one_lt := by norm_num
    map_zero := by simp [φ25]
    map_one := by simp [φ25]
    inj := inj
    surj := surj_of_inj hF _ inj
    dot_spec := by
      intro l x _ _ h
      simp only [← map_mul, ← map_add] at h
      rw [map_eq_zero_iff e e.injective] at h
      rw [mul_comm (φ25 x.1), mul_comm (φ25 x.2.1), mul_comm (φ25 x.2.2),
        φ25_mul, φ25_mul, φ25_mul] at h
      have h' : (((mul25 l.1 x.1).1 + (mul25 l.2.1 x.2.1).1 + (mul25 l.2.2 x.2.2).1 : ℕ) : K25) +
          (((mul25 l.1 x.1).2.1 + (mul25 l.2.1 x.2.1).2.1 + (mul25 l.2.2 x.2.2).2.1 : ℕ) : K25) *
            α25 = 0 := by
        push_cast
        linear_combination h
      obtain ⟨d0, d1⟩ := indep25 _ _ h'
      simp only [dot25, dotExt, Bool.and_eq_true, beq_iff_eq]
      refine ⟨⟨by omega, by omega⟩, ?_⟩
      simp [mul25] }

end GF25

/-! ## GF(27) = GF(3)[x]/(x^3 + 2x + 1) -/

section GF27
open Polynomial

instance : Fact (Nat.Prime 3) := ⟨by norm_num⟩

/-- The defining polynomial of GF(27) used in the certificates. -/
noncomputable def f27 : (ZMod 3)[X] := X ^ 3 + 2 * X + 1

lemma f27_natDegree : f27.natDegree = 3 := by unfold f27; compute_degree!

lemma f27_degree : f27.degree = 3 := by unfold f27; compute_degree!

lemma f27_irreducible : Irreducible f27 := by
  apply irreducible_of_degree_le_three_of_not_isRoot
  · rw [f27_natDegree]; decide
  · intro x
    have hx : ∀ y : ZMod 3, y ^ 3 + 2 * y + 1 ≠ 0 := by decide
    show ¬ (eval x f27 = 0)
    simpa [f27] using hx x

instance : Fact (Irreducible f27) := ⟨f27_irreducible⟩

/-- A field with 27 elements, `GF(3)[x]/(f27)`. -/
abbrev K27 := AdjoinRoot f27

/-- The class of `x`. -/
noncomputable abbrev α27 : K27 := AdjoinRoot.root f27

lemma K27_three : (3 : K27) = 0 := by
  have h := map_ofNat (AdjoinRoot.of f27) 3
  rw [show (OfNat.ofNat 3 : ZMod 3) = 0 by decide, map_zero] at h
  exact h.symm

lemma α27_cube : α27 ^ 3 = α27 + 2 := by
  have h : eval₂ (AdjoinRoot.of f27) α27 (X ^ 3 + 2 * X + 1) = 0 := AdjoinRoot.eval₂_root f27
  simp only [eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat, eval₂_one] at h
  linear_combination h - (α27 + 1) * K27_three

lemma indep27 (s0 s1 s2 : ℕ) (h : (s0 : K27) + s1 * α27 + s2 * α27 ^ 2 = 0) :
    3 ∣ s0 ∧ 3 ∣ s1 ∧ 3 ∣ s2 := by
  let g : (ZMod 3)[X] := C (s0 : ZMod 3) + C (s1 : ZMod 3) * X + C (s2 : ZMod 3) * X ^ 2
  have hg : AdjoinRoot.mk f27 g = 0 := by simpa [g] using h
  rw [AdjoinRoot.mk_eq_zero] at hg
  have hdeg : g.degree < f27.degree := by
    rw [f27_degree]
    calc g.degree ≤ 2 := by simp only [g]; compute_degree
      _ < 3 := by decide
  have g0 : g = 0 := eq_zero_of_dvd_of_degree_lt hg hdeg
  have c0 := congrArg (fun g => coeff g 0) g0
  have c1 := congrArg (fun g => coeff g 1) g0
  have c2 := congrArg (fun g => coeff g 2) g0
  simp [g] at c0 c1 c2
  exact ⟨(CharP.cast_eq_zero_iff (ZMod 3) 3 s0).mp c0, (CharP.cast_eq_zero_iff (ZMod 3) 3 s1).mp c1,
    (CharP.cast_eq_zero_iff (ZMod 3) 3 s2).mp c2⟩

/-- The field element with base-3 digits of `a`. -/
noncomputable def φ27 (a : ℕ) : K27 :=
  ((a % 3 : ℕ) : K27) + ((a / 3 % 3 : ℕ) : K27) * α27 + ((a / 9 % 3 : ℕ) : K27) * α27 ^ 2

lemma mul_form27 (a0 a1 a2 b0 b1 b2 : ℕ) :
    ((a0 : K27) + a1 * α27 + a2 * α27 ^ 2) * ((b0 : K27) + b1 * α27 + b2 * α27 ^ 2) =
      ((a0 * b0 + 2 * (a1 * b2 + a2 * b1) : ℕ) : K27) +
      ((a0 * b1 + a1 * b0 + (a1 * b2 + a2 * b1) + 2 * (a2 * b2) : ℕ) : K27) * α27 +
      ((a0 * b2 + a1 * b1 + a2 * b0 + a2 * b2 : ℕ) : K27) * α27 ^ 2 := by
  push_cast
  linear_combination ((a1 : K27) * b2 + a2 * b1 + a2 * b2 * α27) * α27_cube

lemma φ27_mul (a b : ℕ) : φ27 a * φ27 b =
    ((mul27 a b).1 : K27) + ((mul27 a b).2.1 : K27) * α27 + ((mul27 a b).2.2 : K27) * α27 ^ 2 := by
  unfold φ27 mul27
  exact mul_form27 _ _ _ _ _ _

noncomputable instance : Fintype K27 :=
  Module.fintypeOfFintype (AdjoinRoot.powerBasis (Irreducible.ne_zero f27_irreducible)).basis

lemma K27_card : Fintype.card K27 = 27 := by
  rw [Module.card_fintype (AdjoinRoot.powerBasis (Irreducible.ne_zero f27_irreducible)).basis,
    ZMod.card, Fintype.card_fin, AdjoinRoot.powerBasis_dim, f27_natDegree]
  norm_num

/-- Coordinates on any field with 27 elements. -/
noncomputable def coord27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    Coord F 27 dot27 :=
  let e : K27 ≃+* F := FiniteField.ringEquivOfCardEq (K27_card.trans hF.symm)
  have inj : ∀ a b, a < 27 → b < 27 → e (φ27 a) = e (φ27 b) → a = b := by
    intro a b ha hb h
    have hab := e.injective h
    unfold φ27 at hab
    have h0 : ((a % 3 + 2 * (b % 3) : ℕ) : K27) +
        ((a / 3 % 3 + 2 * (b / 3 % 3) : ℕ) : K27) * α27 +
        ((a / 9 % 3 + 2 * (b / 9 % 3) : ℕ) : K27) * α27 ^ 2 = 0 := by
      push_cast
      linear_combination hab + (((b % 3 : ℕ) : K27) + ((b / 3 % 3 : ℕ) : K27) * α27 +
        ((b / 9 % 3 : ℕ) : K27) * α27 ^ 2) * K27_three
    obtain ⟨d0, d1, d2⟩ := indep27 _ _ _ h0
    have e0 : a % 3 = b % 3 := by omega
    have e1 : a / 3 % 3 = b / 3 % 3 := by omega
    have e2 : a / 9 % 3 = b / 9 % 3 := by omega
    omega
  { φ := fun a => e (φ27 a)
    one_lt := by norm_num
    map_zero := by simp [φ27]
    map_one := by simp [φ27]
    inj := inj
    surj := surj_of_inj hF _ inj
    dot_spec := by
      intro l x _ _ h
      simp only [← map_mul, ← map_add] at h
      rw [map_eq_zero_iff e e.injective] at h
      rw [mul_comm (φ27 x.1), mul_comm (φ27 x.2.1), mul_comm (φ27 x.2.2),
        φ27_mul, φ27_mul, φ27_mul] at h
      have h' : (((mul27 l.1 x.1).1 + (mul27 l.2.1 x.2.1).1 + (mul27 l.2.2 x.2.2).1 : ℕ) : K27) +
          (((mul27 l.1 x.1).2.1 + (mul27 l.2.1 x.2.1).2.1 + (mul27 l.2.2 x.2.2).2.1 : ℕ) : K27) *
            α27 +
          (((mul27 l.1 x.1).2.2 + (mul27 l.2.1 x.2.1).2.2 + (mul27 l.2.2 x.2.2).2.2 : ℕ) : K27) *
            α27 ^ 2 = 0 := by
        push_cast
        linear_combination h
      obtain ⟨d0, d1, d2⟩ := indep27 _ _ _ h'
      simp only [dot27, dotExt, Bool.and_eq_true, beq_iff_eq]
      exact ⟨⟨by omega, by omega⟩, by omega⟩ }

end GF27

end Arcs
