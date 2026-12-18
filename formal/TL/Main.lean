import TL.CAll
import TL.SAll
import TL.Geo

/-!
# Main theorem

An arrangement of 13 distinct lines in the projective plane over a field `K` with exactly 24
triple points exists if and only if `K` has characteristic 7 or 11.

Lines are represented as points of the dual plane `ℙ K (Fin 3 → K)`; a point `p` lies on the
line `ℓ i` iff `p.orthogonal (ℓ i)` (vanishing dot product of representatives).
A triple point is a point lying on exactly three of the 13 lines.
-/

namespace TL
open Projectivization Matrix
open scoped LinearAlgebra.Projectivization

variable {K : Type} [Field K]

theorem ncard_eq_thru (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (p : ℙ K (Fin 3 → K)) :
    {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = (thru ℓ p).card := by
  have : {i : Fin 13 | p.orthogonal (ℓ i)} = ↑(thru ℓ p) := by ext i; simp [mem_thru]
  rw [this, Set.ncard_coe_finset]

theorem conc_rep {u v w : ℙ K (Fin 3 → K)} (huv : u ≠ v) :
    (∃ p : ℙ K (Fin 3 → K), p.orthogonal u ∧ p.orthogonal v ∧ p.orthogonal w) ↔
      detR (toV u.rep) (toV v.rep) (toV w.rep) = 0 := by
  have := conc_iff_det u.rep_ne_zero v.rep_ne_zero w.rep_ne_zero (by rwa [mk_rep, mk_rep])
  simpa only [mk_rep] using this

/-! ## Necessity -/

theorem prime_of_cast {q : ℕ} (hq : Nat.Prime q) (h : (q : K) = 0) : ringChar K = q := by
  have := (ringChar.spec K q).1 h
  rcases (Nat.dvd_prime hq).1 this with h1 | h1
  · exact absurd h1 CharP.ringChar_ne_one
  · exact h1

theorem necessity (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (hinj : Function.Injective ℓ)
    (h24 : {p | (thru ℓ p).card = 3}.encard = 24) : ringChar K = 7 ∨ ringChar K = 11 := by
  obtain ⟨i, hi, f, g, hp, hC⟩ := classify census 267 NN stree all_ok (by decide) stree_root
    (toConfig hinj h24)
  obtain ⟨r, hr, hbl, hal⟩ := cert_for i hi
  set W : ℕ → V3 K := fun n => toV (ℓ (fn (f n))).rep with hW
  have hw : IsReal r.bl W := by
    rw [hbl]
    refine ⟨fun a _ => toV_ne (ℓ (fn (f a))).rep_ne_zero, ?_⟩
    intro a b c ha hb hc hab hac hbc
    have fa := hp.flt a ha
    have fb := hp.flt b hb
    have fc := hp.flt c hc
    have nab : f a ≠ f b := fun e => hab (hp.inj ha hb e)
    have nac : f a ≠ f c := fun e => hac (hp.inj ha hc e)
    have nbc : f b ≠ f c := fun e => hbc (hp.inj hb hc e)
    rw [← hC a b c ha hb hc hab hac hbc]
    show _ ↔ concP ℓ (f a) (f b) (f c)
    simp only [hW]
    rw [← conc_rep (fun e => fn_ne fa fb nab (hinj e))]
    simp only [concP, mem_thru]
    constructor
    · intro h; exact ⟨fa, fb, fc, nab, nac, nbc, h⟩
    · rintro ⟨-, -, -, -, -, -, h⟩; exact h
  obtain ⟨a, ha, h0⟩ := cert_sound r hr hw
  rw [hal] at ha
  unfold allowedOf at ha
  split_ifs at ha
  · simp only [List.mem_singleton] at ha; subst ha
    exact Or.inl (prime_of_cast (by decide) h0)
  · simp only [List.mem_singleton] at ha; subst ha
    exact Or.inr (prime_of_cast (by decide) h0)
  · simp at ha

/-! ## Existence -/

def det3 (a b c : ℤ × ℤ × ℤ) : ℤ :=
  a.1 * (b.2.1 * c.2.2 - b.2.2 * c.2.1) - a.2.1 * (b.1 * c.2.2 - b.2.2 * c.1) +
    a.2.2 * (b.1 * c.2.1 - b.2.1 * c.1)

def realOK (q : ℤ) (pts : List (ℤ × ℤ × ℤ)) (bl : List (ℕ × ℕ × ℕ)) : Bool :=
  layoutOK bl &&
  (List.range 13).all (fun i => let v := pts.getD i (0, 0, 0)
    v.1 % q != 0 || v.2.1 % q != 0 || v.2.2 % q != 0) &&
  (List.range 13).all fun a => (List.range 13).all fun b => (List.range 13).all fun c =>
    !(a != b && a != c && b != c) ||
      ((det3 (pts.getD a (0, 0, 0)) (pts.getD b (0, 0, 0)) (pts.getD c (0, 0, 0)) % q == 0) ==
        blk bl a b c)

theorem exists_of_real (q : ℕ) [CharP K q] (pts : List (ℤ × ℤ × ℤ)) (bl : List (ℕ × ℕ × ℕ))
    (h : realOK q pts bl = true) :
    ∃ v : Fin 13 → Fin 3 → ℤ, ∃ hv : ∀ i, (fun j => (v i j : K)) ≠ 0,
      Function.Injective (fun i => mk K (fun j => (v i j : K)) (hv i)) ∧
      {p | (thru (fun i => mk K (fun j => (v i j : K)) (hv i)) p).card = 3}.encard = 24 := by
  simp only [realOK, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
  obtain ⟨⟨hbl, hnz⟩, hdet⟩ := h
  set P := fun i : ℕ => pts.getD i (0, 0, 0) with hP
  let v : Fin 13 → Fin 3 → ℤ := fun i => ![(P i).1, (P i).2.1, (P i).2.2]
  let w : Fin 13 → Fin 3 → K := fun i j => (v i j : K)
  have cast0 : ∀ n : ℤ, (n : K) = 0 ↔ n % (q : ℤ) = 0 := by
    intro n; rw [CharP.intCast_eq_zero_iff K q, Int.dvd_iff_emod_eq_zero]
  have hw0 : ∀ i, w i ≠ 0 := by
    intro i h0
    have := hnz i.val i.isLt
    have e0 := congrFun h0 0
    have e1 := congrFun h0 1
    have e2 := congrFun h0 2
    simp only [w, v, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Pi.zero_apply, Matrix.head_cons, Matrix.tail_cons] at e0 e1 e2
    rw [cast0] at e0 e1 e2
    simp only [hP] at e0 e1 e2
    simp only [bne_iff_ne, ne_eq, Bool.or_eq_true, decide_eq_true_eq] at this
    rcases this with (h | h) | h
    · exact h e0
    · exact h e1
    · exact h e2
  have hdet' : ∀ a b c : Fin 13, a ≠ b → a ≠ c → b ≠ c →
      (detR (toV (w a)) (toV (w b)) (toV (w c)) = 0 ↔ blk bl a b c = true) := by
    intro a b c hab hac hbc
    have e : detR (toV (w a)) (toV (w b)) (toV (w c)) = ((det3 (P a) (P b) (P c) : ℤ) : K) := by
      simp only [toV, w, v, detR, dotR, crossR, det3, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      push_cast; ring
    rw [e, cast0]
    have := hdet a a.isLt b b.isLt c c.isLt
    rw [show (a.val != b.val) = true by simpa using Fin.val_ne_of_ne hab,
      show (a.val != c.val) = true by simpa using Fin.val_ne_of_ne hac,
      show (b.val != c.val) = true by simpa using Fin.val_ne_of_ne hbc] at this
    simp only [Bool.and_self, Bool.not_true, Bool.false_or, beq_iff_eq] at this
    rw [← this]; simp only [beq_iff_eq, hP]
  exact ⟨v, hw0, realize_count bl hbl w hw0 hdet'⟩


/-- Lines (dual coordinates) of the characteristic-7 arrangement (layout 184). -/
def pts7 : List (ℤ × ℤ × ℤ) := [(1, 0, 0), (0, 0, 1), (1, 1, 1), (0, 1, 0), (1, 3, 2), (1, 5, 6),
  (1, 6, 5), (1, 4, 5), (1, 4, 3), (0, 1, 6), (1, 1, 2), (1, 6, 6), (1, 0, 3)]

/-- Lines (dual coordinates) of the characteristic-11 arrangement (layout 192). -/
def pts11 : List (ℤ × ℤ × ℤ) := [(1, 0, 0), (0, 0, 1), (0, 1, 0), (1, 1, 1), (1, 2, 10), (1, 8, 4),
  (1, 8, 6), (1, 9, 4), (0, 1, 7), (1, 4, 9), (1, 9, 9), (1, 4, 6), (1, 0, 1)]

theorem real7 : realOK ((7 : ℕ) : ℤ) pts7 (census 184) = true := by decide +kernel
theorem real11 : realOK ((11 : ℕ) : ℤ) pts11 (census 192) = true := by decide +kernel

theorem existence (h : ringChar K = 7 ∨ ringChar K = 11) :
    ∃ ℓ : Fin 13 → ℙ K (Fin 3 → K), Function.Injective ℓ ∧
      {p | (thru ℓ p).card = 3}.encard = 24 := by
  rcases h with h | h
  · have := ringChar.of_eq h
    obtain ⟨v, hv, h1, h2⟩ := exists_of_real (K := K) 7 pts7 (census 184) real7
    exact ⟨_, h1, h2⟩
  · have := ringChar.of_eq h
    obtain ⟨v, hv, h1, h2⟩ := exists_of_real (K := K) 11 pts11 (census 192) real11
    exact ⟨_, h1, h2⟩

/-- **Main theorem.** Over a field `K`, there are 13 distinct lines in the projective plane with
exactly 24 points lying on exactly three of them iff `K` has characteristic 7 or 11. -/
theorem main_theorem :
    (∃ ℓ : Fin 13 → ℙ K (Fin 3 → K), Function.Injective ℓ ∧
      {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = 3}.encard = 24) ↔
    (ringChar K = 7 ∨ ringChar K = 11) := by
  simp only [ncard_eq_thru]
  constructor
  · rintro ⟨ℓ, hinj, h24⟩; exact necessity ℓ hinj h24
  · exact existence

end TL
