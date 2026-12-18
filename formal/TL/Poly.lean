import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Polynomial identities checked by Kronecker substitution

`Ex` is a syntax of integer polynomial expressions in three variables.
`Ex.zeroCheck` evaluates an expression at a single integer point
`(B, B^ds, B^(ds*dt))` with `B = 2^k` (fast GMP arithmetic in the kernel),
and `Ex.eval_eq_zero_of_check` proves that, when the coefficient and degree
bounds hold, a vanishing value implies that the expression vanishes identically,
i.e. evaluates to `0` in every commutative ring at every point.
-/

namespace TL

/-- Balanced trees of terms (a sparse polynomial given as data). -/
inductive TTree
  | nil
  | leaf (c : ℤ) (a b e : ℕ)
  | node (l r : TTree)

def TTree.foldTA {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add : α → α → α) : TTree → α
  | .nil => term 0 0 0 0
  | .leaf c a b e => term c a b e
  | .node l r => add (l.foldTA term add) (r.foldTA term add)

/-- An abstract algebra signature (used to interpret plans generically). -/
structure Alg (α : Type) where
  term : ℤ → ℕ → ℕ → ℕ → α
  add : α → α → α
  mul : α → α → α
  neg : α → α
  tree : TTree → α

/-- The `tree` operation is the sum of its terms. -/
def Alg.TreeOK {α : Type} (A : Alg α) : Prop := ∀ t, A.tree t = t.foldTA A.term A.add

def Alg.mk' {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) : Alg α :=
  ⟨term, add, mul, neg, TTree.foldTA term add⟩

@[simp] lemma Alg.mk'_term {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) :
    (Alg.mk' term add mul neg).term = term := rfl
@[simp] lemma Alg.mk'_add {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) :
    (Alg.mk' term add mul neg).add = add := rfl
@[simp] lemma Alg.mk'_mul {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) :
    (Alg.mk' term add mul neg).mul = mul := rfl
@[simp] lemma Alg.mk'_neg {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) :
    (Alg.mk' term add mul neg).neg = neg := rfl

lemma Alg.mk'_treeOK {α : Type} (term : ℤ → ℕ → ℕ → ℕ → α) (add mul : α → α → α) (neg : α → α) :
    (Alg.mk' term add mul neg).TreeOK := fun _ => rfl

inductive Ex
  | term (k : ℤ) (a b c : ℕ)
  | add (p q : Ex)
  | mul (p q : Ex)
  | neg (p : Ex)

def Ex.fold {α : Type} (A : Alg α) : Ex → α
  | .term k a b c => A.term k a b c
  | .add p q => A.add (p.fold A) (q.fold A)
  | .mul p q => A.mul (p.fold A) (q.fold A)
  | .neg p => A.neg (p.fold A)

def exAlg : Alg Ex := Alg.mk' Ex.term Ex.add Ex.mul Ex.neg

lemma fold_tree {α : Type} (A : Alg α) (t : TTree) :
    (exAlg.tree t).fold A = t.foldTA A.term A.add := by
  induction t with
  | nil => rfl
  | leaf c a b e => rfl
  | node l r hl hr =>
    show A.add (Ex.fold A (exAlg.tree l)) (Ex.fold A (exAlg.tree r)) = _
    rw [hl, hr]; rfl

/-- Evaluation in a commutative ring. -/
def ringAlg (R : Type) [CommRing R] (x y z : R) : Alg R :=
  Alg.mk' (fun k a b c => (k : R) * x ^ a * y ^ b * z ^ c) (· + ·) (· * ·) (- ·)

/-- l¹-bound of the coefficients. -/
def l1Alg : Alg ℕ := Alg.mk' (fun k _ _ _ => k.natAbs) (· + ·) (· * ·) id

/-- Degree bounds in each variable. -/
def degAlg : Alg (ℕ × ℕ × ℕ) :=
  Alg.mk' (fun _ a b c => (a, b, c)) (fun p q => (max p.1 q.1, max p.2.1 q.2.1, max p.2.2 q.2.2))
   (fun p q => (p.1 + q.1, p.2.1 + q.2.1, p.2.2 + q.2.2)) id

def Ex.eval {R : Type} [CommRing R] (x y z : R) (e : Ex) : R := e.fold (ringAlg R x y z)

/-- Expanded (unnormalised) list of terms `(coeff, a, b, c)`. -/
def Ex.toList : Ex → List (ℤ × ℕ × ℕ × ℕ)
  | .term k a b c => [(k, a, b, c)]
  | .add p q => p.toList ++ q.toList
  | .mul p q => p.toList.flatMap fun u => q.toList.map fun v =>
      (u.1 * v.1, u.2.1 + v.2.1, u.2.2.1 + v.2.2.1, u.2.2.2 + v.2.2.2)
  | .neg p => p.toList.map fun u => (-u.1, u.2)

def tval {R : Type} [CommRing R] (x y z : R) (u : ℤ × ℕ × ℕ × ℕ) : R :=
  (u.1 : R) * x ^ u.2.1 * y ^ u.2.2.1 * z ^ u.2.2.2

def lsum {R : Type} [CommRing R] (x y z : R) (l : List (ℤ × ℕ × ℕ × ℕ)) : R :=
  (l.map (tval x y z)).sum

lemma lsum_append {R : Type} [CommRing R] (x y z : R) (l m) :
    lsum x y z (l ++ m) = lsum x y z l + lsum x y z m := by
  simp [lsum]

lemma lsum_mulList {R : Type} [CommRing R] (x y z : R) (l m : List (ℤ × ℕ × ℕ × ℕ)) :
    lsum x y z (l.flatMap fun u => m.map fun v =>
      (u.1 * v.1, u.2.1 + v.2.1, u.2.2.1 + v.2.2.1, u.2.2.2 + v.2.2.2)) =
    lsum x y z l * lsum x y z m := by
  induction l with
  | nil => simp [lsum]
  | cons u l ih =>
    rw [List.flatMap_cons, lsum_append, ih]
    simp only [lsum, List.map_cons, List.sum_cons, List.map_map, add_mul]
    congr 1
    rw [← List.sum_map_mul_left]
    congr 1
    apply List.map_congr_left
    intro v _
    simp only [Function.comp, tval, pow_add]; push_cast; ring

lemma Ex.eval_eq_lsum {R : Type} [CommRing R] (x y z : R) (e : Ex) :
    e.eval x y z = lsum x y z e.toList := by
  induction e with
  | term k a b c => simp [Ex.eval, Ex.fold, ringAlg, Ex.toList, lsum, tval]
  | add p q hp hq =>
    simp only [Ex.eval, Ex.fold, ringAlg, Alg.mk'_add, Alg.mk'_mul, Alg.mk'_neg, Alg.mk'_term] at *
    rw [Ex.toList, lsum_append, hp, hq]
  | mul p q hp hq =>
    simp only [Ex.eval, Ex.fold, ringAlg, Alg.mk'_add, Alg.mk'_mul, Alg.mk'_neg, Alg.mk'_term] at *
    rw [Ex.toList, lsum_mulList, hp, hq]
  | neg p hp =>
    simp only [Ex.eval, Ex.fold, ringAlg, Alg.mk'_add, Alg.mk'_mul, Alg.mk'_neg, Alg.mk'_term] at *
    rw [Ex.toList, hp]
    simp only [lsum, List.map_map]
    generalize p.toList = l
    induction l with
    | nil => simp
    | cons u l ih => simp only [List.map_cons, List.sum_cons, neg_add, ← ih]; simp [tval]

def labs (l : List (ℤ × ℕ × ℕ × ℕ)) : ℕ := (l.map fun u => u.1.natAbs).sum

lemma labs_append (l m) : labs (l ++ m) = labs l + labs m := by simp [labs]

lemma Ex.labs_toList (e : Ex) : labs e.toList = e.fold l1Alg := by
  induction e with
  | term k a b c => simp [labs, Ex.toList, Ex.fold, l1Alg]
  | add p q hp hq => rw [Ex.toList, labs_append, hp, hq]; rfl
  | mul p q hp hq =>
    rw [Ex.toList, Ex.fold, ← hp, ← hq]
    simp only [l1Alg, Alg.mk'_mul]
    generalize p.toList = l
    induction l with
    | nil => simp [labs]
    | cons u l ih =>
      rw [List.flatMap_cons, labs_append, ih]
      simp only [labs, List.map_cons, List.sum_cons, List.map_map, add_mul]
      congr 1
      rw [← List.sum_map_mul_left]
      congr 1; apply List.map_congr_left; intro v _; simp [Int.natAbs_mul]
  | neg p hp => rw [Ex.toList, Ex.fold, ← hp]; simp [labs, Function.comp_def, l1Alg, Alg.mk'_neg]

lemma Ex.deg_toList (e : Ex) : ∀ u ∈ e.toList,
    u.2.1 ≤ (e.fold degAlg).1 ∧ u.2.2.1 ≤ (e.fold degAlg).2.1 ∧ u.2.2.2 ≤ (e.fold degAlg).2.2 := by
  induction e with
  | term k a b c => intro u hu; simp [Ex.toList] at hu; subst hu; simp [Ex.fold, degAlg]
  | add p q hp hq =>
    intro u hu
    simp only [Ex.toList, List.mem_append] at hu
    simp only [Ex.fold, degAlg]
    rcases hu with hu | hu
    · obtain ⟨h1, h2, h3⟩ := hp u hu; exact ⟨le_max_of_le_left h1, le_max_of_le_left h2, le_max_of_le_left h3⟩
    · obtain ⟨h1, h2, h3⟩ := hq u hu; exact ⟨le_max_of_le_right h1, le_max_of_le_right h2, le_max_of_le_right h3⟩
  | mul p q hp hq =>
    intro u hu
    simp only [Ex.toList, List.mem_flatMap, List.mem_map] at hu
    obtain ⟨v, hv, w, hw, rfl⟩ := hu
    obtain ⟨h1, h2, h3⟩ := hp v hv
    obtain ⟨h4, h5, h6⟩ := hq w hw
    have e : (Ex.mul p q).fold degAlg = ((p.fold degAlg).1 + (q.fold degAlg).1,
      (p.fold degAlg).2.1 + (q.fold degAlg).2.1, (p.fold degAlg).2.2 + (q.fold degAlg).2.2) := rfl
    rw [e]
    dsimp only
    exact ⟨by omega, by omega, by omega⟩
  | neg p hp =>
    intro u hu
    simp only [Ex.toList, List.mem_map] at hu
    obtain ⟨v, hv, rfl⟩ := hu
    exact hp v hv

/-! ## The digit lemma -/

lemma digits_zero (B : ℤ) (hB : 0 < B) :
    ∀ (N : ℕ) (f : ℕ → ℤ), (∀ e, 2 * |f e| < B) →
      ∑ e ∈ Finset.range N, f e * B ^ e = 0 → ∀ e < N, f e = 0 := by
  intro N
  induction N with
  | zero => intro f _ _ e he; omega
  | succ N ih =>
    intro f hf hs
    rw [Finset.sum_range_succ'] at hs
    have h0 : f 0 = 0 := by
      have hdvd : B ∣ f 0 := by
        have : f 0 = -(B * ∑ e ∈ Finset.range N, f (e + 1) * B ^ e) := by
          rw [Finset.mul_sum]
          have : ∑ i ∈ Finset.range N, f (i + 1) * B ^ (i + 1) =
              ∑ i ∈ Finset.range N, B * (f (i + 1) * B ^ i) := by
            apply Finset.sum_congr rfl; intro i _; ring
          simp only [pow_zero, mul_one] at hs
          linarith
        rw [this]; exact Dvd.dvd.neg_right (dvd_mul_right _ _)
      have := hf 0
      exact Int.eq_zero_of_abs_lt_dvd hdvd (by linarith [abs_nonneg (f 0)])
    have hrest : ∑ e ∈ Finset.range N, f (e + 1) * B ^ e = 0 := by
      have : B * ∑ e ∈ Finset.range N, f (e + 1) * B ^ e = 0 := by
        rw [Finset.mul_sum]
        have : ∑ i ∈ Finset.range N, f (i + 1) * B ^ (i + 1) =
            ∑ i ∈ Finset.range N, B * (f (i + 1) * B ^ i) := by
          apply Finset.sum_congr rfl; intro i _; ring
        simp only [pow_zero, mul_one, h0, zero_add] at hs
        linarith
      rcases mul_eq_zero.mp this with h | h
      · omega
      · exact h
    intro e he
    rcases e with _ | e
    · exact h0
    · exact ih (fun e => f (e + 1)) (fun e => hf _) hrest e (by omega)

/-! ## Grouping a term list by monomial -/

def coef (l : List (ℤ × ℕ × ℕ × ℕ)) (m : ℕ × ℕ × ℕ) : ℤ :=
  ((l.filter fun u => u.2 = m).map (·.1)).sum

def box (ds dt dw : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  Finset.range ds ×ˢ Finset.range dt ×ˢ Finset.range dw

lemma lsum_eq_box {R : Type} [CommRing R] (x y z : R) (ds dt dw : ℕ)
    (l : List (ℤ × ℕ × ℕ × ℕ)) (hl : ∀ u ∈ l, u.2.1 < ds ∧ u.2.2.1 < dt ∧ u.2.2.2 < dw) :
    lsum x y z l = ∑ m ∈ box ds dt dw, (coef l m : R) * x ^ m.1 * y ^ m.2.1 * z ^ m.2.2 := by
  induction l with
  | nil => simp [lsum, coef]
  | cons u l ih =>
    have hu := hl u (by simp)
    rw [show lsum x y z (u :: l) = tval x y z u + lsum x y z l by simp [lsum],
      ih (fun v hv => hl v (by simp [hv]))]
    have : ∀ m, (coef (u :: l) m : R) = (if u.2 = m then (u.1 : R) else 0) + coef l m := by
      intro m; simp only [coef, List.filter_cons]; split_ifs with h <;> simp_all
    simp only [this, add_mul, Finset.sum_add_distrib]
    congr 1
    simp only [ite_mul, zero_mul]
    rw [Finset.sum_ite_eq]
    rw [if_pos (by simp [box]; omega)]
    simp [tval]

lemma abs_coef_le (l : List (ℤ × ℕ × ℕ × ℕ)) (m) : |coef l m| ≤ labs l := by
  induction l with
  | nil => simp [coef, labs]
  | cons u l ih =>
    simp only [coef, List.filter_cons] at *
    have h2 : (labs (u :: l) : ℤ) = |u.1| + labs l := by simp [labs]
    rw [h2]
    split_ifs
    · simp only [List.map_cons, List.sum_cons]
      exact (abs_add_le _ _).trans (by linarith)
    · linarith [abs_nonneg u.1]

theorem lsum_zero_of_kron (ds dt dw k : ℕ) (l : List (ℤ × ℕ × ℕ × ℕ))
    (hl : ∀ u ∈ l, u.2.1 < ds ∧ u.2.2.1 < dt ∧ u.2.2.2 < dw)
    (hb : 2 * labs l < 2 ^ k)
    (hz : lsum (2 ^ k : ℤ) (2 ^ (k * ds)) (2 ^ (k * (ds * dt))) l = 0)
    {R : Type} [CommRing R] (x y z : R) : lsum x y z l = 0 := by
  have hpos : 0 < ds ∧ 0 < dt ∧ 0 < dw ∨ l = [] := by
    rcases l with _ | ⟨u, l⟩
    · right; rfl
    · left; have := hl u (by simp); omega
  rcases hpos with ⟨hds, hdt, hdw⟩ | rfl
  swap; · simp [lsum]
  rw [lsum_eq_box x y z ds dt dw l hl]
  rw [lsum_eq_box _ _ _ ds dt dw l hl] at hz
  set B : ℤ := 2 ^ k
  -- reindex the box by a single exponent
  let idx : ℕ × ℕ × ℕ → ℕ := fun m => m.1 + ds * m.2.1 + ds * dt * m.2.2
  let dec : ℕ → ℕ × ℕ × ℕ := fun e => (e % ds, e / ds % dt, e / ds / dt)
  have hdec : ∀ m ∈ box ds dt dw, dec (idx m) = m := by
    intro m hm
    simp only [box, Finset.mem_product, Finset.mem_range] at hm
    obtain ⟨a, b, c⟩ := m
    simp only [dec, idx, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rw [show a + ds * b + ds * dt * c = a + ds * (b + dt * c) by ring]
      rw [Nat.add_mul_mod_self_left]; exact Nat.mod_eq_of_lt hm.1
    · rw [show a + ds * b + ds * dt * c = a + ds * (b + dt * c) by ring,
        Nat.add_mul_div_left _ _ hds, Nat.div_eq_of_lt hm.1, zero_add,
        Nat.add_mul_mod_self_left]; exact Nat.mod_eq_of_lt hm.2.1
    · rw [show a + ds * b + ds * dt * c = a + ds * (b + dt * c) by ring,
        Nat.add_mul_div_left _ _ hds, Nat.div_eq_of_lt hm.1, zero_add,
        Nat.add_mul_div_left _ _ hdt, Nat.div_eq_of_lt hm.2.1, zero_add]
  have hpow : ∀ m : ℕ × ℕ × ℕ, B ^ m.1 * (2 ^ (k * ds)) ^ m.2.1 * (2 ^ (k * (ds * dt))) ^ m.2.2
      = B ^ idx m := by
    intro m; simp only [B, idx, ← pow_mul, ← pow_add]; ring_nf
  have hz' : ∑ e ∈ Finset.range (ds * dt * dw),
      (if dec e ∈ box ds dt dw then coef l (dec e) else 0) * B ^ e = 0 := by
    rw [← Finset.sum_filter_add_sum_filter_not (Finset.range (ds * dt * dw))
      (fun e => dec e ∈ box ds dt dw)]
    have h2 : ∑ e ∈ (Finset.range (ds * dt * dw)).filter (fun e => dec e ∉ box ds dt dw),
        (if dec e ∈ box ds dt dw then coef l (dec e) else 0) * B ^ e = 0 :=
      Finset.sum_eq_zero (fun e he => by rw [Finset.mem_filter] at he; simp [he.2])
    rw [h2, add_zero, ← hz]
    refine Finset.sum_nbij' dec idx ?_ ?_ ?_ ?_ ?_
    · intro e he; rw [Finset.mem_filter] at he; exact he.2
    · intro m hm
      rw [Finset.mem_filter, Finset.mem_range]
      refine ⟨?_, by rw [hdec m hm]; exact hm⟩
      simp only [box, Finset.mem_product, Finset.mem_range] at hm
      simp only [idx]
      obtain ⟨h1, h2, h3⟩ := hm
      have : m.2.1 + dt * m.2.2 < dt * dw := by nlinarith
      nlinarith
    · intro e he
      simp only [idx, dec]
      have h1 := Nat.mod_add_div e ds
      have h2 := Nat.mod_add_div (e / ds) dt
      rw [mul_assoc, show e % ds + ds * (e / ds % dt) + ds * (dt * (e / ds / dt)) =
        e % ds + ds * (e / ds % dt + dt * (e / ds / dt)) by ring, h2, h1]
    · intro m hm; exact hdec m hm
    · intro e he
      rw [Finset.mem_filter] at he
      rw [if_pos he.2, mul_assoc, mul_assoc, ← mul_assoc (B ^ _), hpow (dec e)]
      congr 2
      simp only [idx, dec]
      have h1 := Nat.mod_add_div e ds
      have h2 := Nat.mod_add_div (e / ds) dt
      rw [mul_assoc, show e % ds + ds * (e / ds % dt) + ds * (dt * (e / ds / dt)) =
        e % ds + ds * (e / ds % dt + dt * (e / ds / dt)) by ring, h2, h1]
  have hf := digits_zero B (by positivity) (ds * dt * dw)
    (fun e => if dec e ∈ box ds dt dw then coef l (dec e) else 0)
    (by
      intro e; split_ifs
      · have := abs_coef_le l (dec e); push_cast at hb ⊢; simp only [B]; linarith
      · simp only [abs_zero, mul_zero]; positivity) hz'
  apply Finset.sum_eq_zero
  intro m hm
  have := hf (idx m) (by
    simp only [box, Finset.mem_product, Finset.mem_range] at hm
    simp only [idx]; obtain ⟨h1, h2, h3⟩ := hm
    have : m.2.1 + dt * m.2.2 < dt * dw := by nlinarith
    nlinarith)
  simp only [hdec m hm, if_pos hm] at this
  simp [this]

/-- Kronecker zero test. -/
def Ex.kron (k ds dt : ℕ) (e : Ex) : ℤ :=
  e.fold (ringAlg ℤ (2 ^ k) (2 ^ (k * ds)) (2 ^ (k * (ds * dt))))

theorem Ex.eval_eq_zero (e : Ex) (k ds dt dw : ℕ)
    (hb : 2 * e.fold l1Alg < 2 ^ k)
    (hd : (e.fold degAlg).1 < ds ∧ (e.fold degAlg).2.1 < dt ∧ (e.fold degAlg).2.2 < dw)
    (hz : e.kron k ds dt = 0) {R : Type} [CommRing R] (x y z : R) : e.eval x y z = 0 := by
  rw [Ex.eval_eq_lsum]
  apply lsum_zero_of_kron ds dt dw k
  · intro u hu; have := e.deg_toList u hu; omega
  · rw [e.labs_toList]; exact hb
  · rw [← Ex.eval_eq_lsum]; exact hz

end TL
