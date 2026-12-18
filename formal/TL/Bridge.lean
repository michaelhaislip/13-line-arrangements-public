import TL.SearchSound
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Data.Set.Card

/-!
# From 13 lines with 24 triple points to an abstract configuration
-/

namespace TL
open Projectivization Matrix
open scoped LinearAlgebra.Projectivization

section Geo
variable {K : Type} [Field K]

/-- Two distinct lines (as dual points) have at most one common point. -/
theorem meet_unique {p q v w : ℙ K (Fin 3 → K)} (hvw : v ≠ w) (hp1 : p.orthogonal v)
    (hp2 : p.orthogonal w) (hq1 : q.orthogonal v) (hq2 : q.orthogonal w) : p = q := by
  induction p with | h x hx =>
  induction q with | h y hy =>
  induction v with | h a ha =>
  induction w with | h b hb =>
  rw [orthogonal_mk] at hp1 hp2 hq1 hq2
  have hab : a ⨯₃ b ≠ 0 := fun h => hvw ((mk_eq_mk_iff_crossProduct_eq_zero ha hb).2 h)
  have key : ∀ z (hz : z ≠ 0), z ⬝ᵥ a = 0 → z ⬝ᵥ b = 0 → mk K z hz = mk K (a ⨯₃ b) hab := by
    intro z hz h1 h2
    rw [mk_eq_mk_iff_crossProduct_eq_zero, cross_cross_eq_smul_sub_smul', h2, dotProduct_comm, h1]
    simp
  rw [key x hx hp1 hp2, key y hy hq1 hq2]

/-- Two distinct lines have a common point. -/
theorem meet_exists {v w : ℙ K (Fin 3 → K)} (hvw : v ≠ w) :
    ∃ p : ℙ K (Fin 3 → K), p.orthogonal v ∧ p.orthogonal w := by
  classical
  exact ⟨cross v w, cross_orthogonal_left hvw, cross_orthogonal_right hvw⟩

end Geo

section Count
open Classical
variable {K : Type} [Field K] (ℓ : Fin 13 → ℙ K (Fin 3 → K))

/-- the lines through a point -/
noncomputable def thru (p : ℙ K (Fin 3 → K)) : Finset (Fin 13) := by
  classical exact Finset.univ.filter (fun i => p.orthogonal (ℓ i))

theorem mem_thru {p : ℙ K (Fin 3 → K)} {i : Fin 13} : i ∈ thru ℓ p ↔ p.orthogonal (ℓ i) := by
  classical
  unfold thru; simp

variable {ℓ}
variable (hinj : Function.Injective ℓ)
include hinj

theorem thru_unique {p q : ℙ K (Fin 3 → K)} {i j : Fin 13} (hij : i ≠ j) (hp : i ∈ thru ℓ p)
    (hp' : j ∈ thru ℓ p) (hq : i ∈ thru ℓ q) (hq' : j ∈ thru ℓ q) : p = q := by
  rw [mem_thru] at *
  exact meet_unique (fun e => hij (hinj e)) hp hp' hq hq'

theorem thru_exists {i j : Fin 13} (hij : i ≠ j) : ∃ p, i ∈ thru ℓ p ∧ j ∈ thru ℓ p := by
  simp only [mem_thru]; exact meet_exists (fun e => hij (hinj e))

omit hinj in
/-- the meet point of a 2-set of lines -/
noncomputable def F (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (s : Finset (Fin 13)) : ℙ K (Fin 3 → K) :=
  Classical.epsilon (fun p => s ⊆ thru ℓ p)

theorem F_spec {s : Finset (Fin 13)} (hs : s.card = 2) : s ⊆ thru ℓ (F ℓ s) := by
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.1 hs
  apply Classical.epsilon_spec (p := fun p => {i, j} ⊆ thru ℓ p)
  obtain ⟨p, h1, h2⟩ := thru_exists hinj hij
  exact ⟨p, by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption⟩

theorem F_eq {s : Finset (Fin 13)} (hs : s.card = 2) {p} : F ℓ s = p ↔ s ⊆ thru ℓ p := by
  constructor
  · rintro rfl; exact F_spec hinj hs
  · intro h
    obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.1 hs
    have h' := F_spec hinj hs
    exact thru_unique hinj hij (h' (by simp)) (h' (by simp)) (h (by simp)) (h (by simp))

omit hinj in
def X : Finset (Finset (Fin 13)) := Finset.powersetCard 2 Finset.univ

omit hinj in
theorem X_card : X.card = 78 := by simp [X, Finset.card_powersetCard]; rfl

theorem fiber_F (p : ℙ K (Fin 3 → K)) :
    X.filter (fun s => F ℓ s = p) = (thru ℓ p).powersetCard 2 := by
  ext s
  simp only [X, Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_univ, true_and]
  constructor
  · rintro ⟨hs, h⟩; exact ⟨(F_eq hinj hs).1 h, hs⟩
  · rintro ⟨h, hs⟩; exact ⟨hs, (F_eq hinj hs).2 h⟩

theorem mem_imF {p : ℙ K (Fin 3 → K)} : p ∈ X.image (F ℓ) ↔ 2 ≤ (thru ℓ p).card := by
  constructor
  · intro h
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.1 h
    simp only [X, Finset.mem_powersetCard] at hs
    rw [← hs.2]; exact Finset.card_le_card (F_spec hinj hs.2)
  · intro h
    obtain ⟨s, hs1, hs2⟩ := Finset.exists_subset_card_eq h
    exact Finset.mem_image.2 ⟨s, by simp [X, hs2], (F_eq hinj hs2).2 hs1⟩

theorem sum78 : ∑ p ∈ X.image (F ℓ), (thru ℓ p).card.choose 2 = 78 := by
  rw [← X_card, Finset.card_eq_sum_card_image (F ℓ) X]
  apply Finset.sum_congr rfl
  intro p _
  rw [fiber_F hinj, Finset.card_powersetCard]


variable (h24 : {p | (thru ℓ p).card = 3}.encard = 24)
include h24

theorem T_card : ((X.image (F ℓ)).filter (fun p => (thru ℓ p).card = 3)).card = 24 := by
  have e : {p | (thru ℓ p).card = 3} = ↑((X.image (F ℓ)).filter (fun p => (thru ℓ p).card = 3)) := by
    ext p
    simp only [Set.mem_ofPred_eq, Finset.coe_filter, mem_imF hinj]
    constructor
    · intro h; exact ⟨by omega, h⟩
    · intro h; exact h.2
  rw [e, Set.encard_coe_eq_coe_finsetCard] at h24
  exact_mod_cast h24

theorem rest_sum : ∑ p ∈ (X.image (F ℓ)).filter (fun p => ¬ (thru ℓ p).card = 3),
    (thru ℓ p).card.choose 2 = 6 := by
  have h := sum78 hinj
  rw [← Finset.sum_filter_add_sum_filter_not _ (fun p => (thru ℓ p).card = 3)] at h
  have e : ∑ p ∈ (X.image (F ℓ)).filter (fun p => (thru ℓ p).card = 3), (thru ℓ p).card.choose 2 =
      ∑ p ∈ (X.image (F ℓ)).filter (fun p => (thru ℓ p).card = 3), 3 := by
    apply Finset.sum_congr rfl
    intro p hp
    rw [(Finset.mem_filter.1 hp).2]; rfl
  rw [e, Finset.sum_const, T_card hinj h24, smul_eq_mul] at h
  omega

/-- No point lies on four or more of the lines. -/
theorem le3 (p : ℙ K (Fin 3 → K)) : (thru ℓ p).card ≤ 3 := by
  by_contra hc
  push Not at hc
  set R := (X.image (F ℓ)).filter (fun p => ¬ (thru ℓ p).card = 3) with hR
  have hpR : p ∈ R := by
    simp only [R, Finset.mem_filter, mem_imF hinj]; omega
  have hsum := rest_sum hinj h24
  rw [← hR, ← Finset.add_sum_erase R _ hpR] at hsum
  have h6 : 6 ≤ (thru ℓ p).card.choose 2 :=
    le_trans (by decide : 6 ≤ Nat.choose 4 2) (Nat.choose_le_choose 2 (by omega))
  have hrest : ∀ q ∈ R.erase p, (thru ℓ q).card.choose 2 = 0 := by
    intro q hq
    have := Finset.single_le_sum (f := fun q => (thru ℓ q).card.choose 2)
      (fun _ _ => Nat.zero_le _) hq
    omega
  have h3 : ∀ q ∈ X.image (F ℓ), q ≠ p → (thru ℓ q).card = 3 := by
    intro q hq hqp
    by_contra hne
    have hq' : q ∈ R.erase p := by simp [R, hq, hne, hqp]
    have h0 := hrest q hq'
    have h2 := (mem_imF hinj).1 hq
    rw [Nat.choose_eq_zero_iff] at h0
    omega
  have hp4 : (thru ℓ p).card = 4 := by
    by_contra h4
    have : 10 ≤ (thru ℓ p).card.choose 2 :=
      le_trans (by decide : 10 ≤ Nat.choose 5 2) (Nat.choose_le_choose 2 (by omega))
    omega
  obtain ⟨a, ha⟩ : (thru ℓ p).Nonempty := by rw [← Finset.card_pos]; omega
  set Y := Finset.univ \ thru ℓ p with hYdef
  have hY : Y.card = 9 := by
    rw [hYdef, Finset.card_sdiff_of_subset (Finset.subset_univ _), hp4]; rfl
  have hYm : ∀ b, b ∈ Y ↔ b ∉ thru ℓ p := by intro b; simp [Y]
  set G := fun b => F ℓ {a, b} with hGdef
  have hab : ∀ b ∈ Y, a ≠ b := fun b hb e => (hYm b).1 hb (e ▸ ha)
  have hG : ∀ b ∈ Y, {a, b} ⊆ thru ℓ (G b) := fun b hb =>
    F_spec hinj (Finset.card_pair (hab b hb))
  have hGp : ∀ b ∈ Y, G b ≠ p := by
    intro b hb e
    exact (hYm b).1 hb (e ▸ hG b hb (by simp))
  have hG3 : ∀ b ∈ Y, (thru ℓ (G b)).card = 3 := by
    intro b hb
    apply h3 _ _ (hGp b hb)
    rw [mem_imF hinj]
    have := Finset.card_le_card (hG b hb)
    rw [Finset.card_pair (hab b hb)] at this; exact this
  have hfib : ∀ q ∈ Y.image G, (Y.filter (fun b => G b = q)).card = 2 := by
    intro q hq
    obtain ⟨b0, hb0, rfl⟩ := Finset.mem_image.1 hq
    have e : Y.filter (fun b => G b = G b0) = (thru ℓ (G b0)).erase a := by
      ext c
      simp only [Finset.mem_filter, Finset.mem_erase]
      constructor
      · rintro ⟨hc, hcq⟩
        exact ⟨fun e => hab c hc e.symm, hcq ▸ hG c hc (by simp)⟩
      · rintro ⟨hca, hc⟩
        have hcY : c ∈ Y := by
          rw [hYm]; intro hcp
          exact hGp b0 hb0 (thru_unique hinj (Ne.symm hca) (hG b0 hb0 (by simp)) hc ha hcp)
        refine ⟨hcY, ?_⟩
        apply (F_eq hinj (Finset.card_pair (Ne.symm hca))).2
        intro x hx; simp at hx; rcases hx with rfl | rfl
        · exact hG b0 hb0 (by simp)
        · exact hc
    rw [e, Finset.card_erase_of_mem (hG b0 hb0 (by simp)), hG3 b0 hb0]
  have := Finset.card_eq_sum_card_image G Y
  rw [Finset.sum_congr rfl hfib, Finset.sum_const, smul_eq_mul, hY] at this
  omega

end Count

section Cfg
open Classical
variable {K : Type} [Field K]

def fn (n : ℕ) : Fin 13 := ⟨n % 13, Nat.mod_lt _ (by norm_num)⟩

theorem fn_val {n : ℕ} (h : n < 13) : (fn n).val = n := by simp [fn, Nat.mod_eq_of_lt h]

/-- concurrency of three distinct lines, with natural-number labels -/
def concP (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (a b c : ℕ) : Prop :=
  a < 13 ∧ b < 13 ∧ c < 13 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    ∃ p, fn a ∈ thru ℓ p ∧ fn b ∈ thru ℓ p ∧ fn c ∈ thru ℓ p

theorem fn_fin (u : Fin 13) : fn u.val = u := Fin.ext (fn_val u.isLt)

theorem fn_ne {a b : ℕ} (ha : a < 13) (hb : b < 13) (h : a ≠ b) : fn a ≠ fn b := by
  intro e; apply h; rw [← fn_val ha, ← fn_val hb, e]

theorem card4 {s : Finset (Fin 13)} {a b c d : Fin 13} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) :
    4 ≤ s.card := by
  have : ({a, b, c, d} : Finset (Fin 13)) ⊆ s := by
    intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  refine le_trans ?_ (Finset.card_le_card this)
  rw [Finset.card_insert_of_notMem (by simp [hab, hac, had]),
    Finset.card_insert_of_notMem (by simp [hbc, hbd]), Finset.card_pair hcd]

variable {ℓ : Fin 13 → ℙ K (Fin 3 → K)} (hinj : Function.Injective ℓ)
  (h24 : {p | (thru ℓ p).card = 3}.encard = 24)
include hinj h24

theorem R_card : ((X.image (F ℓ)).filter (fun p => ¬ (thru ℓ p).card = 3)).card = 6 := by
  have h := rest_sum hinj h24
  rw [Finset.sum_congr rfl (g := fun _ => 1)] at h
  · simpa using h
  · intro p hp
    simp only [Finset.mem_filter, mem_imF hinj] at hp
    have := le3 hinj h24 p
    have e : (thru ℓ p).card = 2 := by omega
    rw [e]; rfl

omit hinj h24 in
theorem mem_uncov {C : ℕ → ℕ → ℕ → Prop} {q : ℕ × ℕ} :
    q ∈ uncov C ↔ (q.1 < 13 ∧ q.2 < 13 ∧ q.1 < q.2) ∧ ¬ ∃ c, C q.1 q.2 c := by
  unfold uncov pairs13
  rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_product, Finset.mem_range, Finset.mem_range]
  tauto

theorem thru_pair {q : ℕ × ℕ} (hq : q ∈ uncov (concP ℓ)) :
    thru ℓ (F ℓ {fn q.1, fn q.2}) = {fn q.1, fn q.2} := by
  obtain ⟨⟨h1, h2, h12⟩, hn⟩ := mem_uncov.1 hq
  have hne := fn_ne h1 h2 (by omega)
  have hsub := F_spec hinj (Finset.card_pair hne)
  have hle := le3 hinj h24 (F ℓ {fn q.1, fn q.2})
  have h3 : ¬ (thru ℓ (F ℓ {fn q.1, fn q.2})).card = 3 := by
    intro h3
    obtain ⟨c, hc, hcn⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (s := {fn q.1, fn q.2}) (t := thru ℓ (F ℓ {fn q.1, fn q.2}))
      (by rw [h3, Finset.card_pair hne]; omega)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hcn
    apply hn
    refine ⟨c.val, h1, h2, c.isLt, by omega, fun e => hcn.1 ?_, fun e => hcn.2 ?_, _,
      hsub (by simp), hsub (by simp), ?_⟩
    · apply Fin.ext; rw [fn_val h1]; exact e.symm
    · apply Fin.ext; rw [fn_val h2]; exact e.symm
    · rw [fn_fin]; exact hc
  have hc2 := Finset.card_le_card hsub
  rw [Finset.card_pair hne] at hc2
  symm
  apply Finset.eq_of_subset_of_card_le hsub
  rw [Finset.card_pair hne]; omega

omit h24 in
theorem surj_aux {x : ℙ K (Fin 3 → K)} {u v : Fin 13} (huv : u.val < v.val)
    (hx : thru ℓ x = {u, v}) :
    (u.val, v.val) ∈ uncov (concP ℓ) ∧ F ℓ {fn u.val, fn v.val} = x := by
  have hu : u ∈ thru ℓ x := by rw [hx]; simp
  have hv : v ∈ thru ℓ x := by rw [hx]; simp
  have hne : u ≠ v := fun e => by rw [e] at huv; omega
  refine ⟨mem_uncov.2 ⟨⟨u.isLt, v.isLt, huv⟩, ?_⟩, ?_⟩
  · rintro ⟨c, -, -, hc, -, h1, h2, p, pu, pv, pc⟩
    dsimp only at pu pv pc h1 h2
    simp only [fn_fin] at pu pv
    have : p = x := thru_unique hinj hne pu pv hu hv
    rw [this, hx] at pc
    simp only [Finset.mem_insert, Finset.mem_singleton] at pc
    rcases pc with e | e
    · apply h1; rw [← e, fn_val hc]
    · apply h2; rw [← e, fn_val hc]
  · rw [fn_fin, fn_fin, F_eq hinj (Finset.card_pair hne), hx]

theorem uncov_card : (uncov (concP ℓ)).card = 6 := by
  rw [← R_card hinj h24]
  apply Finset.card_nbij (fun q => F ℓ {fn q.1, fn q.2})
  · intro q hq
    obtain ⟨⟨h1, h2, h12⟩, hn⟩ := mem_uncov.1 hq
    have hne := fn_ne h1 h2 (by omega)
    rw [Finset.mem_coe, Finset.mem_filter, mem_imF hinj, thru_pair hinj h24 hq,
      Finset.card_pair hne]
    omega
  · intro q hq q' hq' e
    dsimp only at e
    obtain ⟨⟨h1, h2, h12⟩, -⟩ := mem_uncov.1 hq
    obtain ⟨⟨h1', h2', h12'⟩, -⟩ := mem_uncov.1 hq'
    have e' := thru_pair hinj h24 hq
    rw [e, thru_pair hinj h24 hq'] at e'
    have m1 : fn q.1 ∈ ({fn q'.1, fn q'.2} : Finset (Fin 13)) := by rw [e']; simp
    have m2 : fn q.2 ∈ ({fn q'.1, fn q'.2} : Finset (Fin 13)) := by rw [e']; simp
    simp only [Finset.mem_insert, Finset.mem_singleton, Fin.ext_iff, fn_val h1, fn_val h2,
      fn_val h1', fn_val h2'] at m1 m2
    ext <;> omega
  · intro x hx
    rw [Finset.mem_coe, Finset.mem_filter, mem_imF hinj] at hx
    have := le3 hinj h24 x
    obtain ⟨u, v, huv, hx2⟩ := Finset.card_eq_two.1 (show (thru ℓ x).card = 2 by omega)
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne huv) with h | h
    · obtain ⟨h1, h2⟩ := surj_aux hinj h hx2
      exact ⟨_, h1, h2⟩
    · rw [Finset.pair_comm] at hx2
      obtain ⟨h1, h2⟩ := surj_aux hinj h hx2
      exact ⟨_, h1, h2⟩


/-- The abstract configuration of a 13-line arrangement with 24 triple points. -/
noncomputable def toConfig : Config where
  C := concP ℓ
  rng := by
    rintro a b c ⟨ha, hb, hc, h1, h2, h3, -⟩; exact ⟨ha, hb, hc, h1, h2, h3⟩
  sw1 := by
    rintro a b c ⟨ha, hb, hc, h1, h2, h3, p, q1, q2, q3⟩
    exact ⟨hb, ha, hc, Ne.symm h1, h3, h2, p, q2, q1, q3⟩
  sw2 := by
    rintro a b c ⟨ha, hb, hc, h1, h2, h3, p, q1, q2, q3⟩
    exact ⟨ha, hc, hb, h2, h1, Ne.symm h3, p, q1, q3, q2⟩
  lin := by
    rintro a b c d ⟨ha, hb, hc, h1, h2, h3, p, q1, q2, q3⟩ ⟨-, -, hd, -, h4, h5, p', r1, r2, r3⟩
    have e : p' = p := thru_unique hinj (fn_ne ha hb h1) r1 r2 q1 q2
    rw [e] at r3
    by_contra hcd
    have := card4 (fn_ne ha hb h1) (fn_ne ha hc h2) (fn_ne ha hd h4) (fn_ne hb hc h3)
      (fn_ne hb hd h5) (fn_ne hc hd hcd) q1 q2 q3 r3
    have := le3 hinj h24 p
    omega
  six := uncov_card hinj h24

end Cfg
end TL
