import TL.Realize
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod

/-!
# Completeness of the combinatorial classification

A `Config` is an abstract partial triple system on `0..12` with exactly six uncovered pairs
(what 13 lines with 24 triple points and no 4-fold points give). A kernel-checked search tree
shows that every `Config` is isomorphic to one of the census layouts.
-/

namespace TL
open Classical

def pairs13 : Finset (ℕ × ℕ) :=
  ((Finset.range 13) ×ˢ (Finset.range 13)).filter (fun p => p.1 < p.2)

noncomputable def uncov (C : ℕ → ℕ → ℕ → Prop) : Finset (ℕ × ℕ) :=
  pairs13.filter (fun p => ¬ ∃ c, C p.1 p.2 c)

structure Config where
  C : ℕ → ℕ → ℕ → Prop
  rng : ∀ a b c, C a b c → a < 13 ∧ b < 13 ∧ c < 13 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c
  sw1 : ∀ a b c, C a b c → C b a c
  sw2 : ∀ a b c, C a b c → C a c b
  lin : ∀ a b c d, C a b c → C a b d → c = d
  six : (uncov C).card = 6

structure IsPerm (f g : ℕ → ℕ) : Prop where
  flt : ∀ a < 13, f a < 13
  glt : ∀ a < 13, g a < 13
  gf : ∀ a < 13, g (f a) = a
  fg : ∀ a < 13, f (g a) = a

theorem IsPerm.inj {f g} (h : IsPerm f g) {a b : ℕ} (ha : a < 13) (hb : b < 13)
    (e : f a = f b) : a = b := by
  rw [← h.gf a ha, ← h.gf b hb, e]

theorem IsPerm.comp {f g f' g'} (h : IsPerm f g) (h' : IsPerm f' g') :
    IsPerm (fun a => f (f' a)) (fun a => g' (g a)) :=
  ⟨fun a ha => h.flt _ (h'.flt a ha), fun a ha => h'.glt _ (h.glt a ha),
   fun a ha => by rw [h.gf _ (h'.flt a ha), h'.gf a ha],
   fun a ha => by rw [h'.fg _ (h.glt a ha), h.fg a ha]⟩

theorem IsPerm.id : IsPerm (fun a => a) (fun a => a) :=
  ⟨fun _ h => h, fun _ h => h, fun _ _ => rfl, fun _ _ => rfl⟩

/-! ### permutation closure -/

section closure
variable {P : ℕ → ℕ → ℕ → Prop} (h1 : ∀ a b c, P a b c → P b a c) (h2 : ∀ a b c, P a b c → P a c b)
include h1 h2

theorem perm_all {a b c : ℕ} (h : P a b c) :
    P b a c ∧ P a c b ∧ P b c a ∧ P c a b ∧ P c b a :=
  ⟨h1 _ _ _ h, h2 _ _ _ h, h2 _ _ _ (h1 _ _ _ h), h1 _ _ _ (h2 _ _ _ h),
    h1 _ _ _ (h2 _ _ _ (h1 _ _ _ h))⟩

theorem sort3_iff (a b c : ℕ) :
    P (sort3 a b c).1 (sort3 a b c).2.1 (sort3 a b c).2.2 ↔ P a b c := by
  unfold sort3
  split_ifs <;> simp only <;> constructor <;> intro h <;>
    have := perm_all h1 h2 h <;> tauto

end closure

theorem sort3_s12 (a b c : ℕ) : sort3 b a c = sort3 a b c := by
  unfold sort3; split_ifs <;> simp only [Prod.mk.injEq] <;> refine ⟨?_, ?_, ?_⟩ <;> first | trivial | omega
theorem sort3_s23 (a b c : ℕ) : sort3 a c b = sort3 a b c := by
  unfold sort3; split_ifs <;> simp only [Prod.mk.injEq] <;> refine ⟨?_, ?_, ?_⟩ <;> first | trivial | omega

theorem sort3_cases (a b c : ℕ) : sort3 a b c = (a, b, c) ∨ sort3 a b c = (a, c, b) ∨
    sort3 a b c = (b, a, c) ∨ sort3 a b c = (b, c, a) ∨ sort3 a b c = (c, a, b) ∨
    sort3 a b c = (c, b, a) := by
  unfold sort3; split_ifs <;> simp

theorem sort3_map (g : ℕ → ℕ) (a b c : ℕ) :
    sort3 (g (sort3 a b c).1) (g (sort3 a b c).2.1) (g (sort3 a b c).2.2) = sort3 (g a) (g b) (g c) := by
  have e1 := sort3_s12 (g a) (g b) (g c)
  have e2 := sort3_s23 (g a) (g b) (g c)
  have e3 := sort3_s12 (g a) (g c) (g b)
  have e4 := sort3_s23 (g b) (g a) (g c)
  have e5 := sort3_s12 (g b) (g c) (g a)
  rcases sort3_cases a b c with h | h | h | h | h | h <;> rw [h] <;> simp only <;> grind

theorem sort3_sorted {a b c : ℕ} (h1 : a < b) (h2 : b < c) : sort3 a b c = (a, b, c) := by
  unfold sort3; split_ifs <;> simp only [Prod.mk.injEq] <;> refine ⟨?_, ?_, ?_⟩ <;> first | trivial | omega

/-! ### search primitives -/

def mem3 (a : ℕ) (t : ℕ × ℕ × ℕ) : Bool := a == t.1 || a == t.2.1 || a == t.2.2
def covS (S : List (ℕ × ℕ × ℕ)) (a b : ℕ) : Bool := S.any (fun t => mem3 a t && mem3 b t)
def sortP (a b : ℕ) : ℕ × ℕ := if a ≤ b then (a, b) else (b, a)
def und (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) (a b : ℕ) : Bool :=
  a != b && decide (a < 13) && decide (b < 13) && !covS S a b && !L.contains (sortP a b)

def rowexp : ℕ → List (ℕ × ℕ × ℕ) → List (ℕ × ℕ) → ℕ → List (List (ℕ × ℕ × ℕ)) × Bool
  | 0, _, _, _ => ([], false)
  | n + 1, S, L, v =>
    match (List.range 13).find? (fun x => und S L v x) with
    | none => ([S], true)
    | some x =>
      let rs := ((List.range 13).filter (fun c => c != v && c != x && und S L v c && und S L x c)).map
        (fun c => rowexp n (S ++ [sort3 v x c]) L v)
      (rs.flatMap Prod.fst, rs.all Prod.snd)

def cntU (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) (a : ℕ) : ℕ :=
  ((List.range 13).filter (und S L a)).length

def pickV (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) : ℕ :=
  match (List.range 13).find? (fun a => cntU S L a % 2 == 1) with
  | some a => a
  | none => ((List.range 13).find? (fun a => (List.range 13).any (und S L a))).getD 0

def allP : List (ℕ × ℕ) :=
  (List.range 13).flatMap (fun a => ((List.range 13).filter (fun b => decide (a < b))).map (fun b => (a, b)))

def children (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) :
    List (List (ℕ × ℕ × ℕ) × List (ℕ × ℕ)) × Bool :=
  if L.length < 6 then ((allP.filter (fun p => !L.contains p)).map (fun p => (S, L ++ [p])), true)
  else
    let r := rowexp 13 S L (pickV S L)
    (r.1.map (fun S' => (S', L)), r.2)

inductive NC where
  | leaf (i : ℕ) (σ : List ℕ)
  | inner (links : List (ℕ × List ℕ))

structure Node where
  S : List (ℕ × ℕ × ℕ)
  L : List (ℕ × ℕ)
  c : NC

inductive BT where
  | nil
  | node (v : Node) (l r : BT)

def BT.get : BT → ℕ → Node
  | .nil, _ => ⟨[], [], .leaf 0 []⟩
  | .node v l r, j =>
    if j = 0 then v else if (j - 1) % 2 = 0 then l.get ((j - 1) / 2) else r.get ((j - 1) / 2)

def pf (π : List ℕ) (a : ℕ) : ℕ := π.getD a 0
def pinv (π : List ℕ) (a : ℕ) : ℕ := ((List.range 13).find? (fun b => pf π b == a)).getD 0
def permOK (π : List ℕ) : Bool :=
  (List.range 13).all (fun a => decide (pf π a < 13) && decide (pinv π a < 13) &&
    pinv π (pf π a) == a && pf π (pinv π a) == a)

def s3 (f : ℕ → ℕ) (t : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := sort3 (f t.1) (f t.2.1) (f t.2.2)

def validS (S : List (ℕ × ℕ × ℕ)) : Bool :=
  S.all (fun t => decide (t.1 < t.2.1) && decide (t.2.1 < t.2.2) && decide (t.2.2 < 13))

def nodupB : List (ℕ × ℕ) → Bool
  | [] => true
  | x :: xs => !xs.contains x && nodupB xs

def validL (L : List (ℕ × ℕ)) : Bool :=
  L.all (fun p => decide (p.1 < p.2) && decide (p.2 < 13)) && nodupB L

def allDec (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) : Bool :=
  (List.range 13).all (fun a => (List.range 13).all (fun b => !und S L a b))

def linkOK (tg : Node) (S' : List (ℕ × ℕ × ℕ)) (L' : List (ℕ × ℕ)) (π : List ℕ) : Bool :=
  tg.S.all (fun B => S'.contains (s3 (pf π) B)) &&
  tg.L.all (fun p => L'.contains (sortP (pf π p.1) (pf π p.2)))

def leafOK (bl : List (ℕ × ℕ × ℕ)) (n : Node) (σ : List ℕ) : Bool :=
  permOK σ && allDec n.S n.L && bl.all (fun B => n.S.contains (s3 (pf σ) B)) &&
  n.S.all (fun t => bl.contains (s3 (pinv σ) t))

def nodeOK (census : ℕ → List (ℕ × ℕ × ℕ)) (ncen N : ℕ) (T : BT) (j : ℕ) : Bool :=
  let n := T.get j
  validS n.S && validL n.L &&
  match n.c with
  | .leaf i σ => decide (i < ncen) && leafOK (census i) n σ
  | .inner links =>
    let ch := children n.S n.L
    ch.2 && ch.1.length == links.length &&
    (ch.1.zip links).all (fun x => decide (j < x.2.1) && decide (x.2.1 < N) && permOK x.2.2 &&
      linkOK (T.get x.2.1) x.1.1 x.1.2 x.2.2)

/-! ### semantics -/

def Emb (K : Config) (f : ℕ → ℕ) (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) : Prop :=
  (∀ t ∈ S, K.C (f t.1) (f t.2.1) (f t.2.2)) ∧ (∀ p ∈ L, ∀ c, ¬ K.C (f p.1) (f p.2) c)

def Concl (census : ℕ → List (ℕ × ℕ × ℕ)) (ncen : ℕ) (K : Config) : Prop :=
  ∃ i < ncen, ∃ f g, IsPerm f g ∧ ∀ a b c, a < 13 → b < 13 → c < 13 → a ≠ b → a ≠ c → b ≠ c →
    (K.C (f a) (f b) (f c) ↔ blk (census i) a b c = true)

def Good (census : ℕ → List (ℕ × ℕ × ℕ)) (ncen : ℕ) (S : List (ℕ × ℕ × ℕ)) (L : List (ℕ × ℕ)) :
    Prop := ∀ (K : Config) f g, IsPerm f g → Emb K f S L → Concl census ncen K

end TL
