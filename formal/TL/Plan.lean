import TL.Poly
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Plans: symbolic sequential construction of a realization

A plan places the 13 labels one at a time, starting from a projective frame.
`run A plan` interprets a plan in any `Alg`; in a field this gives the
coordinate vectors, in `exAlg` it gives polynomial expressions.
-/

namespace TL

structure V3 (α : Type) where
  x : α
  y : α
  z : α

namespace Alg
variable {α : Type} (A : Alg α)
def one : α := A.term 1 0 0 0
def zero : α := A.term 0 0 0 0
def sub (a b : α) : α := A.add a (A.neg b)
def cross (u v : V3 α) : V3 α :=
  ⟨A.sub (A.mul u.y v.z) (A.mul u.z v.y), A.sub (A.mul u.z v.x) (A.mul u.x v.z),
   A.sub (A.mul u.x v.y) (A.mul u.y v.x)⟩
def dot (u v : V3 α) : α := A.add (A.add (A.mul u.x v.x) (A.mul u.y v.y)) (A.mul u.z v.z)
def det (u v w : V3 α) : α := A.dot u (A.cross v w)
def lin (c : α) (u v : V3 α) : V3 α := ⟨A.add (A.mul c u.x) v.x, A.add (A.mul c u.y) v.y, A.add (A.mul c u.z) v.z⟩
def varS : α := A.term 1 1 0 0
def varT : α := A.term 1 0 1 0
def varW : α := A.term 1 0 0 1
def ofList (l : List (ℤ × ℕ × ℕ × ℕ)) : α :=
  l.foldr (fun u acc => A.add (A.term u.1 u.2.1 u.2.2.1 u.2.2.2) acc) A.zero
def prod (l : List α) : α := l.foldr A.mul A.one
def sum (l : List α) : α := l.foldr A.add A.zero
end Alg

inductive Step
  | meet (q x1 y1 x2 y2 : ℕ)
  | param (q x y : ℕ) (isT : Bool)

def upd {β : Type} (f : ℕ → β) (q : ℕ) (v : β) : ℕ → β := fun n => if n = q then v else f n

def Step.apply {α : Type} (A : Alg α) (tbl : ℕ → V3 α) : Step → ℕ → V3 α
  | .meet q x1 y1 x2 y2 => upd tbl q (A.cross (A.cross (tbl x1) (tbl y1)) (A.cross (tbl x2) (tbl y2)))
  | .param q x y b => upd tbl q (A.lin (if b then A.varT else A.varS) (tbl x) (tbl y))

structure Plan where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  steps : List Step

def frameTbl {α : Type} (A : Alg α) (p : Plan) : ℕ → V3 α :=
  upd (upd (upd (upd (fun _ => ⟨A.zero, A.zero, A.zero⟩) p.a ⟨A.one, A.zero, A.zero⟩)
    p.b ⟨A.zero, A.one, A.zero⟩) p.c ⟨A.zero, A.zero, A.one⟩) p.d ⟨A.one, A.one, A.one⟩

def Plan.run {α : Type} (A : Alg α) (p : Plan) : ℕ → V3 α :=
  p.steps.foldl (Step.apply A) (frameTbl A p)

/-! ## Interpretations commute with folding expressions -/

def V3.map {α β : Type} (f : α → β) (u : V3 α) : V3 β := ⟨f u.x, f u.y, f u.z⟩

theorem Plan.run_fold {α : Type} (A : Alg α) (p : Plan) (n : ℕ) :
    (p.run exAlg n).map (Ex.fold A) = p.run A n := by
  unfold Plan.run
  suffices h : ∀ (l : List Step) (t1 : ℕ → V3 Ex) (t2 : ℕ → V3 α),
      (∀ n, (t1 n).map (Ex.fold A) = t2 n) →
      ∀ n, ((l.foldl (Step.apply exAlg) t1) n).map (Ex.fold A) = (l.foldl (Step.apply A) t2) n by
    apply h
    intro n
    simp only [frameTbl, upd]
    split_ifs <;> rfl
  intro l
  induction l with
  | nil => intro t1 t2 h n; exact h n
  | cons s l ih =>
    intro t1 t2 h
    apply ih
    intro n
    by_cases hq : n = (match s with | .meet q _ _ _ _ => q | .param q _ _ _ => q)
    · cases s with
      | meet q x1 y1 x2 y2 =>
        simp only at hq; simp only [Step.apply, upd, hq, if_true]
        rw [← h x1, ← h y1, ← h x2, ← h y2]; rfl
      | param q x y b =>
        simp only at hq; simp only [Step.apply, upd, hq, if_true]
        rw [← h x, ← h y]; cases b <;> rfl
    · cases s with
      | meet q x1 y1 x2 y2 => simp only at hq; simp only [Step.apply, upd, hq, if_false]; exact h n
      | param q x y b => simp only at hq; simp only [Step.apply, upd, hq, if_false]; exact h n

/-! ## Geometry over a commutative ring -/

section Ring
variable {R : Type} [CommRing R]

abbrev kA (R : Type) [CommRing R] (s t w : R) : Alg R := ringAlg R s t w

@[simp] lemma ringAlg_add (s t w : R) (a b : R) : (ringAlg R s t w).add a b = a + b := rfl
@[simp] lemma ringAlg_mul (s t w : R) (a b : R) : (ringAlg R s t w).mul a b = a * b := rfl
@[simp] lemma ringAlg_neg (s t w : R) (a : R) : (ringAlg R s t w).neg a = -a := rfl
@[simp] lemma ringAlg_term (s t w : R) (k : ℤ) (a b c : ℕ) :
    (ringAlg R s t w).term k a b c = (k : R) * s ^ a * t ^ b * w ^ c := rfl

@[simp] lemma kA_add (s t w : R) (a b : R) : (kA R s t w).add a b = a + b := rfl
@[simp] lemma kA_mul (s t w : R) (a b : R) : (kA R s t w).mul a b = a * b := rfl
@[simp] lemma kA_neg (s t w : R) (a : R) : (kA R s t w).neg a = -a := rfl
@[simp] lemma kA_term (s t w : R) (k : ℤ) (a b c : ℕ) :
    (kA R s t w).term k a b c = (k : R) * s ^ a * t ^ b * w ^ c := rfl

def crossR (u v : V3 R) : V3 R := ⟨u.y * v.z - u.z * v.y, u.z * v.x - u.x * v.z, u.x * v.y - u.y * v.x⟩
def dotR (u v : V3 R) : R := u.x * v.x + u.y * v.y + u.z * v.z
def detR (u v w : V3 R) : R := dotR u (crossR v w)
def smulR (c : R) (u : V3 R) : V3 R := ⟨c * u.x, c * u.y, c * u.z⟩

lemma kA_cross (s t w : R) (u v : V3 R) : (kA R s t w).cross u v = crossR u v := by
  simp [Alg.cross, Alg.sub, crossR, sub_eq_add_neg]
lemma kA_det (s t w : R) (u v x : V3 R) : (kA R s t w).det u v x = detR u v x := by
  simp only [Alg.det, Alg.dot, kA_cross, detR, dotR, kA_add, kA_mul]

lemma V3.ext' {u v : V3 R} (h1 : u.x = v.x) (h2 : u.y = v.y) (h3 : u.z = v.z) : u = v := by
  cases u; cases v; simp_all

@[simp] lemma detR_smul (a b c : R) (u v w : V3 R) :
    detR (smulR a u) (smulR b v) (smulR c w) = a * b * c * detR u v w := by
  simp [detR, dotR, crossR, smulR]; ring

lemma crossR_smul (a b : R) (u v : V3 R) : crossR (smulR a u) (smulR b v) = smulR (a * b) (crossR u v) := by
  apply V3.ext' <;> simp [crossR, smulR] <;> ring

lemma detR_eq_dot_cross (u v w : V3 R) : detR u v w = dotR u (crossR v w) := rfl

lemma detR_perm1 (u v w : V3 R) : detR v u w = - detR u v w := by simp [detR, dotR, crossR]; ring
lemma detR_perm2 (u v w : V3 R) : detR u w v = - detR u v w := by simp [detR, dotR, crossR]; ring
lemma detR_cyc (u v w : V3 R) : detR v w u = detR u v w := by simp [detR, dotR, crossR]; ring

end Ring

section Field
variable {K : Type} [Field K]

-- try `linear_combination ±h` for the hypotheses `h1 h2 h3`
set_option hygiene false in
macro "lc6" : tactic => `(tactic| first
  | ring1 | linear_combination h1 | linear_combination -h1 | linear_combination h2
  | linear_combination -h2 | linear_combination h3 | linear_combination -h3)

lemma eq_smul_of_cross_eq_zero {u v : V3 K} (hu : u ≠ ⟨0, 0, 0⟩) (h : crossR u v = ⟨0, 0, 0⟩) :
    ∃ c : K, v = smulR c u := by
  simp only [crossR, V3.mk.injEq] at h
  obtain ⟨h1, h2, h3⟩ := h
  obtain ⟨x, y, z⟩ := u
  obtain ⟨a, b, c⟩ := v
  simp only at *
  by_cases hx : x ≠ 0
  · refine ⟨a / x, V3.ext' ?_ ?_ ?_⟩ <;> simp [smulR] <;> field_simp <;> lc6
  by_cases hy : y ≠ 0
  · refine ⟨b / y, V3.ext' ?_ ?_ ?_⟩ <;> simp [smulR] <;> field_simp <;>
      simp only [not_not] at hx <;> subst hx <;> lc6
  by_cases hz : z ≠ 0
  · refine ⟨c / z, V3.ext' ?_ ?_ ?_⟩ <;> simp [smulR] <;> field_simp <;>
      simp only [not_not] at hx hy <;> subst hx hy <;> lc6
  simp only [not_not] at hx hy hz
  exact absurd (by rw [hx, hy, hz]) hu

/-- Triple-product expansion (BAC-CAB). -/
lemma crossR_crossR (p a b : V3 K) :
    crossR p (crossR a b) = ⟨dotR p b * a.x - dotR p a * b.x, dotR p b * a.y - dotR p a * b.y,
      dotR p b * a.z - dotR p a * b.z⟩ := by
  apply V3.ext' <;> simp [crossR, dotR] <;> ring

lemma crossR_crossR' (p a b : V3 K) :
    crossR (crossR a b) p = ⟨dotR p a * b.x - dotR p b * a.x, dotR p a * b.y - dotR p b * a.y,
      dotR p a * b.z - dotR p b * a.z⟩ := by
  apply V3.ext' <;> simp [crossR, dotR] <;> ring

lemma eq_smul_of_dot_eq_zero {p l1 l2 : V3 K} (hm : crossR l1 l2 ≠ ⟨0, 0, 0⟩)
    (h1 : dotR p l1 = 0) (h2 : dotR p l2 = 0) : ∃ c : K, p = smulR c (crossR l1 l2) := by
  apply eq_smul_of_cross_eq_zero hm
  rw [crossR_crossR', h1, h2]; simp

lemma div_lin_aux {d A B q x y : K} (hd : d ≠ 0) (h : q * d = A * x + B * y) :
    q = A / d * x + B / d * y := by
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hd]; exact h

lemma lin_of_det_eq_zero {q x y : V3 K} (hxy : crossR x y ≠ ⟨0, 0, 0⟩) (h : detR q x y = 0) :
    ∃ l m : K, q = ⟨l * x.x + m * y.x, l * x.y + m * y.y, l * x.z + m * y.z⟩ := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨y1, y2, y3⟩ := y
  obtain ⟨q1, q2, q3⟩ := q
  simp only [detR, dotR, crossR, ne_eq, V3.mk.injEq, not_and_or] at h hxy ⊢
  rcases hxy with h1 | h1 | h1
  · exact ⟨(q2 * y3 - q3 * y2) / (x2 * y3 - x3 * y2), (x2 * q3 - x3 * q2) / (x2 * y3 - x3 * y2), div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h)⟩
  · exact ⟨(q3 * y1 - q1 * y3) / (x3 * y1 - x1 * y3), (x3 * q1 - x1 * q3) / (x3 * y1 - x1 * y3), div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h)⟩
  · exact ⟨(q1 * y2 - q2 * y1) / (x1 * y2 - x2 * y1), (x1 * q2 - x2 * q1) / (x1 * y2 - x2 * y1), div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h),
      div_lin_aux h1 (by first | ring1 | linear_combination h | linear_combination -h)⟩

end Field
end TL
