import TL.Bridge

namespace TL
open Projectivization Matrix
open scoped LinearAlgebra.Projectivization

section V
variable {K : Type} [Field K]

def toV (v : Fin 3 → K) : V3 K := ⟨v 0, v 1, v 2⟩

theorem toV_ne {v : Fin 3 → K} (hv : v ≠ 0) : toV v ≠ ⟨0, 0, 0⟩ := by
  intro h; apply hv
  simp only [toV, V3.mk.injEq] at h
  funext i; fin_cases i <;> simp [h.1, h.2.1, h.2.2]

theorem dot_toV (v w : Fin 3 → K) : v ⬝ᵥ w = dotR (toV v) (toV w) := by
  simp [dotProduct, Fin.sum_univ_three, toV, dotR]

theorem cross_toV (v w : Fin 3 → K) : toV (v ⨯₃ w) = crossR (toV v) (toV w) := by
  simp [cross_apply, toV, crossR]

theorem crossR_ne {v w : Fin 3 → K} (hv : v ≠ 0) (hw : w ≠ 0) (h : mk K v hv ≠ mk K w hw) :
    crossR (toV v) (toV w) ≠ ⟨0, 0, 0⟩ := by
  rw [← cross_toV]
  exact toV_ne (fun e => h ((mk_eq_mk_iff_crossProduct_eq_zero hv hw).2 e))

/-- Three lines, the first two distinct, are concurrent iff the determinant vanishes. -/
theorem conc_iff_det {a b c : Fin 3 → K} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hab : mk K a ha ≠ mk K b hb) :
    (∃ p : ℙ K (Fin 3 → K), p.orthogonal (mk K a ha) ∧ p.orthogonal (mk K b hb) ∧
      p.orthogonal (mk K c hc)) ↔ detR (toV a) (toV b) (toV c) = 0 := by
  have hm := crossR_ne ha hb hab
  have e : detR (toV a) (toV b) (toV c) = dotR (crossR (toV a) (toV b)) (toV c) := by
    simp only [detR, dotR, crossR]; ring
  constructor
  · rintro ⟨p, h1, h2, h3⟩
    induction p with | h x hx =>
    rw [orthogonal_mk, dot_toV] at h1 h2 h3
    obtain ⟨k, hk⟩ := eq_smul_of_dot_eq_zero hm h1 h2
    have hk0 : k ≠ 0 := by
      rintro rfl; apply toV_ne hx; rw [hk]; simp [smulR]
    rw [hk] at h3
    have : k * dotR (crossR (toV a) (toV b)) (toV c) = 0 := by
      rw [← h3]; simp only [smulR, dotR]; ring
    rw [e]; exact (mul_eq_zero.1 this).resolve_left hk0
  · intro h
    have hx : a ⨯₃ b ≠ 0 := fun h0 => hab ((mk_eq_mk_iff_crossProduct_eq_zero ha hb).2 h0)
    refine ⟨mk K (a ⨯₃ b) hx, ?_, ?_, ?_⟩ <;> rw [orthogonal_mk, dot_toV, cross_toV]
    · simp only [dotR, crossR]; ring
    · simp only [dotR, crossR]; ring
    · rw [← e]; exact h

end V

theorem sort3_of_mem {t : ℕ × ℕ × ℕ} (h1 : t.1 < t.2.1) (h2 : t.2.1 < t.2.2) {a b c : ℕ}
    (ha : a = t.1 ∨ a = t.2.1 ∨ a = t.2.2) (hb : b = t.1 ∨ b = t.2.1 ∨ b = t.2.2)
    (hc : c = t.1 ∨ c = t.2.1 ∨ c = t.2.2) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    sort3 a b c = t := by
  obtain ⟨t1, t2, t3⟩ := t
  simp only at h1 h2 ha hb hc ⊢
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl <;>
    first | exact absurd rfl hab | exact absurd rfl hac | exact absurd rfl hbc |
      (unfold sort3; split_ifs <;> simp only [Prod.mk.injEq] <;>
        refine ⟨?_, ?_, ?_⟩ <;> first | trivial | omega)

def pairU (bl : List (ℕ × ℕ × ℕ)) : Bool :=
  (List.range 13).all fun a => (List.range 13).all fun b => (List.range 13).all fun c =>
    (List.range 13).all fun d =>
      !(a != b && c != d && a != c && a != d && b != c && b != d && blk bl a b c && blk bl a b d)

theorem pairU_sound {bl} (h : pairU bl = true) {a b c d : ℕ} (ha : a < 13) (hb : b < 13)
    (hc : c < 13) (hd : d < 13) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) (h1 : blk bl a b c = true) (h2 : blk bl a b d = true) : c = d := by
  by_contra hcd
  simp only [pairU, List.all_eq_true, List.mem_range] at h
  have := h a ha b hb c hc d hd
  simp [hab, hcd, hac, had, hbc, hbd, h1, h2] at this

def layoutOK (bl : List (ℕ × ℕ × ℕ)) : Bool :=
  bl.length == 24 && validS bl && decide bl.Nodup && pairU bl

section Real
open Classical
variable {K : Type} [Field K]

theorem realize_count (bl : List (ℕ × ℕ × ℕ)) (hbl : layoutOK bl = true)
    (w : Fin 13 → Fin 3 → K) (hw0 : ∀ i, w i ≠ 0)
    (hdet : ∀ a b c : Fin 13, a ≠ b → a ≠ c → b ≠ c →
      (detR (toV (w a)) (toV (w b)) (toV (w c)) = 0 ↔ blk bl a b c = true)) :
    Function.Injective (fun i => mk K (w i) (hw0 i)) ∧
      {p | (thru (fun i => mk K (w i) (hw0 i)) p).card = 3}.encard = 24 := by
  simp only [layoutOK, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hbl
  obtain ⟨⟨⟨hlen, hS⟩, hnd⟩, hpu⟩ := hbl
  set ℓ := fun i => mk K (w i) (hw0 i) with hℓ
  have hS' := validS_iff.1 hS
  -- injectivity
  have hinj : Function.Injective ℓ := by
    intro a b e
    by_contra hab
    have hz : ∀ c, detR (toV (w a)) (toV (w b)) (toV (w c)) = 0 := by
      intro c
      have h0 := (mk_eq_mk_iff_crossProduct_eq_zero (hw0 a) (hw0 b)).1 e
      have : crossR (toV (w a)) (toV (w b)) = ⟨0, 0, 0⟩ := by rw [← cross_toV, h0]; rfl
      have e2 : detR (toV (w a)) (toV (w b)) (toV (w c)) =
          dotR (crossR (toV (w a)) (toV (w b))) (toV (w c)) := by
        simp only [detR, dotR, crossR]; ring
      rw [e2, this]; simp [dotR]
    have hcard : 1 < (Finset.univ \ {a, b}).card := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_pair hab]; simp
    obtain ⟨c, hc, d, hd, hcd⟩ := Finset.one_lt_card.1 hcard
    simp only [Finset.mem_sdiff, Finset.mem_univ, Finset.mem_insert, Finset.mem_singleton,
      not_or, true_and] at hc hd
    have h1 := (hdet a b c hab (Ne.symm hc.1) (Ne.symm hc.2)).1 (hz c)
    have h2 := (hdet a b d hab (Ne.symm hd.1) (Ne.symm hd.2)).1 (hz d)
    apply hcd; apply Fin.ext
    exact pairU_sound hpu a.isLt b.isLt c.isLt d.isLt (Fin.val_ne_of_ne hab)
      (Fin.val_ne_of_ne (Ne.symm hc.1)) (Fin.val_ne_of_ne (Ne.symm hd.1))
      (Fin.val_ne_of_ne (Ne.symm hc.2)) (Fin.val_ne_of_ne (Ne.symm hd.2)) h1 h2
  refine ⟨hinj, ?_⟩
  -- concurrency in terms of the layout
  have conc : ∀ x y z : Fin 13, x ≠ y → x ≠ z → y ≠ z →
      ((∃ p, x ∈ thru ℓ p ∧ y ∈ thru ℓ p ∧ z ∈ thru ℓ p) ↔ blk bl x y z = true) := by
    intro x y z hxy hxz hyz
    rw [← hdet x y z hxy hxz hyz, ← conc_iff_det (hw0 x) (hw0 y) (hw0 z)
      (fun e => hxy (hinj e))]
    simp only [mem_thru, hℓ]
  set pt := fun B : ℕ × ℕ × ℕ => F ℓ {fn B.1, fn B.2.1} with hpt
  have thru_pt : ∀ B ∈ bl, thru ℓ (pt B) = {fn B.1, fn B.2.1, fn B.2.2} := by
    intro B hB
    obtain ⟨h1, h2, h3⟩ := hS' B hB
    have n12 := fn_ne (by omega) (by omega) (show B.1 ≠ B.2.1 by omega)
    have n13 := fn_ne (by omega) (by omega) (show B.1 ≠ B.2.2 by omega)
    have n23 := fn_ne (by omega) (by omega) (show B.2.1 ≠ B.2.2 by omega)
    have hsub := F_spec hinj (Finset.card_pair n12)
    have hb : blk bl (fn B.1) (fn B.2.1) (fn B.2.2) = true := by
      rw [fn_val (by omega), fn_val (by omega), fn_val h3, blk, sort3_sorted h1 h2]
      exact contains_iff.2 hB
    obtain ⟨p, p1, p2, p3⟩ := (conc _ _ _ n12 n13 n23).2 hb
    have e : p = pt B := thru_unique hinj n12 p1 p2 (hsub (by simp)) (hsub (by simp))
    ext d
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro hd
      by_contra hn
      simp only [not_or] at hn
      have hb2 := (conc _ _ _ n12 (Ne.symm hn.1) (Ne.symm hn.2.1)).1
        ⟨pt B, hsub (by simp), hsub (by simp), hd⟩
      rw [fn_val (by omega), fn_val (by omega)] at hb hb2
      rw [fn_val h3] at hb
      have := pairU_sound hpu (by omega) (by omega) h3 d.isLt (by omega) (by omega)
        (fun e => hn.1 (by rw [← fn_fin d, ← e])) (by omega)
        (fun e => hn.2.1 (by rw [← fn_fin d, ← e])) hb hb2
      exact hn.2.2 (by rw [← fn_fin d, ← this])
    · rintro (rfl | rfl | rfl)
      · exact hsub (by simp)
      · exact hsub (by simp)
      · rw [← e]; exact p3
  have vals : ∀ B ∈ bl, ∀ x : Fin 13, x ∈ thru ℓ (pt B) → (x.val = B.1 ∨ x.val = B.2.1 ∨ x.val = B.2.2) := by
    intro B hB x hx
    obtain ⟨h1, h2, h3⟩ := hS' B hB
    rw [thru_pt B hB] at hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl
    · left; exact fn_val (by omega)
    · right; left; exact fn_val (by omega)
    · right; right; exact fn_val h3
  have hTP : {p | (thru ℓ p).card = 3} = pt '' {B | B ∈ bl} := by
    ext p
    simp only [Set.mem_ofPred_eq, Set.mem_image]
    constructor
    · intro h3
      obtain ⟨x, y, z, hxy, hxz, hyz, hx⟩ := Finset.card_eq_three.1 h3
      have hb := (conc x y z hxy hxz hyz).1 ⟨p, by rw [hx]; simp, by rw [hx]; simp, by rw [hx]; simp⟩
      refine ⟨sort3 x y z, contains_iff.1 hb, ?_⟩
      have hm : ∀ n, n = x.val ∨ n = y.val ∨ n = z.val → fn n ∈ thru ℓ p := by
        rintro n (rfl | rfl | rfl) <;> rw [fn_fin, hx] <;> simp
      have hxy' := Fin.val_ne_of_ne hxy
      have hxz' := Fin.val_ne_of_ne hxz
      have hyz' := Fin.val_ne_of_ne hyz
      have hB := hS' _ (contains_iff.1 hb)
      have h12 : fn (sort3 x y z).1 ≠ fn (sort3 x y z).2.1 :=
        fn_ne (by omega) (by omega) (by omega)
      show F ℓ _ = p
      rw [F_eq hinj (Finset.card_pair h12)]
      intro n hn
      simp only [Finset.mem_insert, Finset.mem_singleton] at hn
      rcases hn with rfl | rfl <;> apply hm <;>
        rcases sort3_cases x.val y.val z.val with e | e | e | e | e | e <;> rw [e] <;> simp
    · rintro ⟨B, hB, rfl⟩
      have := hS' B hB
      rw [thru_pt B hB, Finset.card_insert_of_notMem, Finset.card_pair]
      · exact fn_ne (by omega) (by omega) (by omega)
      · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨fn_ne (by omega) (by omega) (by omega), fn_ne (by omega) (by omega) (by omega)⟩
  have hinjOn : Set.InjOn pt {B | B ∈ bl} := by
    intro B hB B' hB' e
    simp only [Set.mem_ofPred_eq] at hB hB'
    have hv := hS' B hB
    have hv' := hS' B' hB'
    have m : ∀ x : Fin 13, x ∈ thru ℓ (pt B') → (x.val = B.1 ∨ x.val = B.2.1 ∨ x.val = B.2.2) := by
      intro x hx; rw [← e] at hx; exact vals B hB x hx
    have hB'm : ∀ n, n = B'.1 ∨ n = B'.2.1 ∨ n = B'.2.2 → fn n ∈ thru ℓ (pt B') := by
      intro n hn; rw [thru_pt B' hB']; rcases hn with rfl | rfl | rfl <;> simp
    have k : ∀ n, n = B'.1 ∨ n = B'.2.1 ∨ n = B'.2.2 → n = B.1 ∨ n = B.2.1 ∨ n = B.2.2 := by
      intro n hn
      have := m _ (hB'm n hn)
      rwa [fn_val (by omega)] at this
    have := sort3_of_mem hv.1 hv.2.1 (k _ (Or.inl rfl)) (k _ (Or.inr (Or.inl rfl)))
      (k _ (Or.inr (Or.inr rfl))) (by omega) (by omega) (by omega)
    rw [sort3_sorted hv'.1 hv'.2.1] at this
    exact this.symm
  rw [hTP, hinjOn.encard_image]
  have : {B | B ∈ bl} = (↑bl.toFinset : Set (ℕ × ℕ × ℕ)) := by ext B; simp
  rw [this, Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup hnd, hlen]
  rfl

end Real
end TL
