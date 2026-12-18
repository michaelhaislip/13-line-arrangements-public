import TL.Realize

/-!
# Certificates of non-realizability and their soundness
-/

namespace TL

abbrev Term := ℤ × ℕ × ℕ × ℕ

/-! ## Generic zero test with Kronecker substitution -/

/-- Kronecker value of a term tree, relative to its least exponent (keeps numbers small). -/
def kv (k ds dt : ℕ) : TTree → Option (ℤ × ℕ)
  | .nil => none
  | .leaf c a b e => some (c, a + ds * b + ds * dt * e)
  | .node l r =>
    match kv k ds dt l, kv k ds dt r with
    | none, x => x
    | some x, none => some x
    | some (v1, b1), some (v2, b2) =>
      some (v1 * ((2 ^ (k * (b1 - min b1 b2)) : ℕ) : ℤ) + v2 * ((2 ^ (k * (b2 - min b1 b2)) : ℕ) : ℤ),
        min b1 b2)

def kronTree (k ds dt : ℕ) (t : TTree) : ℤ :=
  match kv k ds dt t with
  | none => 0
  | some (v, b) => v * ((2 ^ (k * b) : ℕ) : ℤ)

def kronAlg (k ds dt : ℕ) : Alg ℤ :=
  ⟨fun c a b e => c * ((2 ^ (k * (a + ds * b + ds * dt * e)) : ℕ) : ℤ), (· + ·), (· * ·), (- ·),
   kronTree k ds dt⟩

lemma kv_spec (k ds dt : ℕ) (t : TTree) :
    t.foldTA (kronAlg k ds dt).term (kronAlg k ds dt).add = kronTree k ds dt t := by
  induction t with
  | nil => simp [TTree.foldTA, kronTree, kv, kronAlg]
  | leaf c a b e => simp [TTree.foldTA, kronTree, kv, kronAlg]
  | node l r hl hr =>
    simp only [TTree.foldTA, hl, hr]
    simp only [kronTree, kv, kronAlg]
    rcases kv k ds dt l with _ | ⟨v1, b1⟩ <;> rcases kv k ds dt r with _ | ⟨v2, b2⟩ <;> simp
    push_cast
    rw [add_mul, mul_assoc, mul_assoc, ← pow_add, ← pow_add, ← mul_add, ← mul_add,
      Nat.sub_add_cancel (min_le_left _ _), Nat.sub_add_cancel (min_le_right _ _)]

lemma kron_treeOK (k ds dt : ℕ) : (kronAlg k ds dt).TreeOK := fun t => (kv_spec k ds dt t).symm

lemma kronAlg_eq (k ds dt : ℕ) (e : Ex) :
    e.fold (kronAlg k ds dt) = e.kron k ds dt := by
  induction e with
  | term c a b d =>
    simp only [Ex.fold, kronAlg, Ex.kron, ringAlg, Alg.mk'_term]
    push_cast
    have e : ((2:ℤ) ^ k) ^ a * ((2:ℤ) ^ (k * ds)) ^ b * ((2:ℤ) ^ (k * (ds * dt))) ^ d =
        2 ^ (k * (a + ds * b + ds * dt * d)) := by
      rw [← pow_mul, ← pow_mul, ← pow_mul, ← pow_add, ← pow_add]; ring_nf
    rw [← e]; ring
  | add p q hp hq => simp only [Ex.fold, Ex.kron] at *; rw [hp, hq]; rfl
  | mul p q hp hq => simp only [Ex.fold, Ex.kron] at *; rw [hp, hq]; rfl
  | neg p hp => simp only [Ex.fold, Ex.kron] at *; rw [hp]; rfl

/-- A "natural" expression builder: one recipe interpreted in every algebra. -/
def Natural (f : (α : Type) → Alg α → α) : Prop :=
  ∀ (α : Type) (A : Alg α), A.TreeOK → f α A = (f Ex exAlg).fold A

def zcheck (f : (α : Type) → Alg α → α) : Bool :=
  let l := f ℕ l1Alg
  let d := f _ degAlg
  let k := Nat.log2 (2 * l) + 1
  decide (2 * l < 2 ^ k) && (f ℤ (kronAlg k (d.1 + 1) (d.2.1 + 1)) == 0)

theorem zcheck_sound {f : (α : Type) → Alg α → α} (hf : Natural f) (h : zcheck f = true)
    {R : Type} [CommRing R] (x y z : R) : f R (ringAlg R x y z) = 0 := by
  simp only [zcheck, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  obtain ⟨h1, h2⟩ := h
  set E := f Ex exAlg
  have hd : f _ degAlg = E.fold degAlg := hf _ _ (Alg.mk'_treeOK _ _ _ _)
  have hl : f ℕ l1Alg = E.fold l1Alg := hf _ _ (Alg.mk'_treeOK _ _ _ _)
  rw [hd, hl, hf _ _ (kron_treeOK _ _ _), kronAlg_eq] at h2
  rw [hl] at h1
  rw [hf R (ringAlg R x y z) (fun _ => rfl)]
  exact Ex.eval_eq_zero E _ ((E.fold degAlg).1 + 1) ((E.fold degAlg).2.1 + 1)
    ((E.fold degAlg).2.2 + 1) h1 ⟨by omega, by omega, by omega⟩ h2 x y z

/-! ## Builders -/

def TTree.noW : TTree → Bool
  | .nil => true
  | .leaf _ _ _ e => e == 0
  | .node l r => l.noW && r.noW

namespace Alg
variable {α : Type} (A : Alg α)
def tdet (V : ℕ → V3 α) (T : ℕ × ℕ × ℕ) : α := A.det (V T.1) (V T.2.1) (V T.2.2)
end Alg

structure Factor where
  phi : TTree
  tri : ℕ × ℕ × ℕ
  cof : TTree

structure Ident where
  m : ℕ
  rhs : ℤ
  cofs : List TTree
  c : TTree
  q : TTree

structure Cert where
  bl : List (ℕ × ℕ × ℕ)
  plan : Plan
  forced : Option (ℕ × ℕ × ℕ)
  factors : List Factor
  border : List (ℕ × ℕ × ℕ)
  ident0 : Ident
  idents : List Ident
  allowed : List ℕ

def factorExpr (p : Plan) (fc : Factor) (α : Type) (A : Alg α) : α :=
  A.sub (A.tdet (p.run A) fc.tri) (A.mul (A.tree fc.phi) (A.tree fc.cof))

def Mexpr (fs : List Factor) (α : Type) (A : Alg α) : α := A.prod (fs.map fun f => A.tree f.phi)

def identExpr (p : Plan) (fs : List Factor) (border : List (ℕ × ℕ × ℕ)) (id : Ident)
    (α : Type) (A : Alg α) : α :=
  A.add (A.sum (List.zipWith (fun c B => A.mul (A.tree c) (A.tdet (p.run A) B)) id.cofs border))
    (A.add (A.mul (A.tree id.c) (A.sub A.one (A.mul A.varW (Mexpr fs α A))))
      (A.neg (A.add (A.term id.rhs 0 0 0) (A.mul (A.term id.m 0 0 0) (A.tree id.q)))))

def forcedExpr (p : Plan) (T : ℕ × ℕ × ℕ) (α : Type) (A : Alg α) : α := A.tdet (p.run A) T

/-! ## Naturality of the builders -/

section Nat
variable {α : Type} (A : Alg α)

lemma V3map_fold_cross (u v : V3 Ex) :
    (exAlg.cross u v).map (Ex.fold A) = A.cross (u.map (Ex.fold A)) (v.map (Ex.fold A)) := rfl

lemma fold_det (u v x : V3 Ex) :
    (exAlg.det u v x).fold A = A.det (u.map (Ex.fold A)) (v.map (Ex.fold A)) (x.map (Ex.fold A)) := rfl

lemma fold_tdet (p : Plan) (T : ℕ × ℕ × ℕ) :
    (exAlg.tdet (p.run exAlg) T).fold A = A.tdet (p.run A) T := by
  simp only [Alg.tdet, fold_det, Plan.run_fold]

lemma fold_treeA (hA : A.TreeOK) (t : TTree) : (exAlg.tree t).fold A = A.tree t := by
  rw [fold_tree, hA]

lemma fold_prod (l : List Ex) : (exAlg.prod l).fold A = A.prod (l.map (Ex.fold A)) := by
  induction l with
  | nil => rfl
  | cons u l ih => simp only [Alg.prod, List.foldr, List.map] at *; rw [← ih]; rfl

lemma fold_sum (l : List Ex) : (exAlg.sum l).fold A = A.sum (l.map (Ex.fold A)) := by
  induction l with
  | nil => rfl
  | cons u l ih => simp only [Alg.sum, List.foldr, List.map] at *; rw [← ih]; rfl

end Nat

lemma natural_factor (p : Plan) (fc : Factor) : Natural (factorExpr p fc) := by
  intro α A hA
  simp only [factorExpr, Alg.sub]
  show _ = A.add ((exAlg.tdet (p.run exAlg) fc.tri).fold A)
    (A.neg (A.mul ((exAlg.tree fc.phi).fold A) ((exAlg.tree fc.cof).fold A)))
  rw [fold_tdet, fold_treeA A hA, fold_treeA A hA]

lemma natural_forced (p : Plan) (T) : Natural (forcedExpr p T) := by
  intro α A _; simp only [forcedExpr]; rw [fold_tdet]

lemma fold_M (fs : List Factor) {α : Type} (A : Alg α) (hA : A.TreeOK) :
    (Mexpr fs Ex exAlg).fold A = Mexpr fs α A := by
  simp only [Mexpr, fold_prod, List.map_map]
  congr 1; apply List.map_congr_left; intro f _; exact fold_treeA A hA f.phi

lemma natural_ident (p : Plan) (fs) (border) (id : Ident) : Natural (identExpr p fs border id) := by
  intro α A hA
  simp only [identExpr]
  show _ = A.add ((exAlg.sum _).fold A) (A.add (A.mul ((exAlg.tree id.c).fold A)
    (A.add (A.term 1 0 0 0) (A.neg (A.mul (A.term 1 0 0 1) ((Mexpr fs Ex exAlg).fold A)))))
    (A.neg (A.add (A.term id.rhs 0 0 0) (A.mul (A.term id.m 0 0 0) ((exAlg.tree id.q).fold A)))))
  rw [fold_sum, fold_treeA A hA, fold_treeA A hA, fold_M fs A hA]
  congr 2
  rw [List.map_zipWith]
  congr 1; funext c B
  show _ = A.mul ((exAlg.tree c).fold A) ((exAlg.tdet (p.run exAlg) B).fold A)
  rw [fold_treeA A hA, fold_tdet]

/-! ## The checker -/

def isTriple (bl : List (ℕ × ℕ × ℕ)) (T : ℕ × ℕ × ℕ) (b : Bool) : Bool :=
  T.1 < 13 && T.2.1 < 13 && T.2.2 < 13 && T.1 != T.2.1 && T.1 != T.2.2 && T.2.1 != T.2.2 &&
  blk bl T.1 T.2.1 T.2.2 == b

def checkCert (r : Cert) : Bool :=
  wfPlan r.bl r.plan &&
  match r.forced with
  | some T => isTriple r.bl T false && zcheck (forcedExpr r.plan T)
  | none =>
    r.factors.all (fun fc => isTriple r.bl fc.tri false && fc.phi.noW &&
      zcheck (factorExpr r.plan fc)) &&
    r.border.all (fun B => isTriple r.bl B true) &&
    r.ident0.m == 0 && decide (0 < r.ident0.rhs) && zcheck (identExpr r.plan r.factors r.border r.ident0) &&
    r.idents.all (fun id => id.rhs == 1 && zcheck (identExpr r.plan r.factors r.border id)) &&
    (((r.idents.map (·.m)).prod * r.allowed.prod) ^ (Nat.log2 r.ident0.rhs.toNat + 1) %
      r.ident0.rhs.toNat == 0)


section Sound
variable {K : Type} [Field K]

lemma tree_w_indep (t : TTree) (hl : t.noW = true) (σ τ ω : K) :
    (ringAlg K σ τ ω).tree t = (ringAlg K σ τ 0).tree t := by
  induction t with
  | nil => simp [ringAlg, Alg.mk', TTree.foldTA]
  | leaf c a b e =>
    simp only [TTree.noW, beq_iff_eq] at hl
    simp [ringAlg, Alg.mk', TTree.foldTA, hl]
  | node l r hl' hr' =>
    simp only [TTree.noW, Bool.and_eq_true] at hl
    have e1 := hl' hl.1; have e2 := hr' hl.2
    simp only [ringAlg, Alg.mk', TTree.foldTA] at e1 e2 ⊢
    rw [e1, e2]

lemma prod_ne_zero_aux (l : List (K)) (h : ∀ x ∈ l, x ≠ 0) (σ τ ω : K) :
    (ringAlg K σ τ ω).prod l ≠ 0 := by
  induction l with
  | nil => simp [Alg.prod, Alg.one]
  | cons u l ih =>
    simp only [Alg.prod, List.foldr, ringAlg_mul] at ih ⊢
    exact mul_ne_zero (h u (by simp)) (ih (fun x hx => h x (by simp [hx])))

lemma sum_zero_aux (f : TTree → K)
    (g : ℕ × ℕ × ℕ → K) (σ τ ω : K) :
    ∀ (cs : List TTree) (bs : List (ℕ × ℕ × ℕ)), (∀ B ∈ bs, g B = 0) →
      (ringAlg K σ τ ω).sum (List.zipWith (fun c B => (ringAlg K σ τ ω).mul (f c) (g B)) cs bs) = 0 := by
  intro cs
  induction cs with
  | nil => intro bs _; simp [Alg.sum, Alg.zero]
  | cons c cs ih =>
    intro bs hb
    cases bs with
    | nil => simp [Alg.sum, Alg.zero]
    | cons B bs =>
      simp only [List.zipWith_cons_cons, Alg.sum, List.foldr, ringAlg_add, ringAlg_mul] at ih ⊢
      rw [hb B (by simp), ih bs (fun B' h => hb B' (by simp [h]))]; simp

theorem cert_sound (r : Cert) (h : checkCert r = true) {w : ℕ → V3 K} (hw : IsReal r.bl w) :
    ∃ a ∈ r.allowed, (a : K) = 0 := by
  unfold checkCert at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hwf, hrest⟩ := h
  obtain ⟨σ, τ, hV⟩ := plan_sound hw r.plan hwf
  have tdet_iff : ∀ ω T b, isTriple r.bl T b = true →
      ((ringAlg K σ τ ω).tdet (r.plan.run (ringAlg K σ τ ω)) T = 0 ↔ b = true) := by
    intro ω T b hT
    simp only [isTriple, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, beq_iff_eq,
      and_assoc] at hT
    obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hT
    simp only [Alg.tdet, kA_det]
    rw [hV ω _ _ _ h1 h2 h3 h4 h5 h6, h7]
  cases hfo : r.forced with
  | some T =>
    rw [hfo] at hrest
    simp only [Bool.and_eq_true] at hrest
    obtain ⟨hT, hz⟩ := hrest
    have := zcheck_sound (natural_forced r.plan T) hz σ τ 0
    have := (tdet_iff 0 T false hT).1 this
    simp at this
  | none =>
    rw [hfo] at hrest
    simp only [Bool.and_eq_true, List.all_eq_true, beq_iff_eq, decide_eq_true_eq] at hrest
    obtain ⟨⟨⟨⟨⟨⟨hfac, hbord⟩, hm0⟩, hpos⟩, hz0⟩, hids⟩, hdiv⟩ := hrest
    -- the factors are nonzero
    have hphi : ∀ fc ∈ r.factors, (ringAlg K σ τ 0).tree fc.phi ≠ 0 := by
      intro fc hfc
      obtain ⟨⟨hT, -⟩, hz⟩ := (by simpa only [Bool.and_eq_true] using hfac fc hfc :
        (isTriple r.bl fc.tri false = true ∧ _) ∧ zcheck (factorExpr r.plan fc) = true)
      have e := zcheck_sound (natural_factor r.plan fc) hz σ τ 0
      simp only [factorExpr, Alg.sub] at e
      intro h0
      change (ringAlg K σ τ 0).add _ ((ringAlg K σ τ 0).neg ((ringAlg K σ τ 0).mul _ _)) = 0 at e
      rw [h0] at e
      simp only [ringAlg_add, ringAlg_neg, ringAlg_mul, zero_mul, neg_zero, add_zero] at e
      have := (tdet_iff 0 fc.tri false hT).1 e
      simp at this
    have hM : Mexpr r.factors K (ringAlg K σ τ 0) ≠ 0 := by
      simp only [Mexpr]
      apply prod_ne_zero_aux
      intro x hx
      simp only [List.mem_map] at hx
      obtain ⟨fc, hfc, rfl⟩ := hx
      exact hphi fc hfc
    set μ := (Mexpr r.factors K (ringAlg K σ τ 0))⁻¹
    have hMμ : Mexpr r.factors K (ringAlg K σ τ μ) = Mexpr r.factors K (ringAlg K σ τ 0) := by
      simp only [Mexpr, Alg.prod, Alg.one, ringAlg_mul, ringAlg_term, pow_zero, mul_one]
      congr 1
      apply List.map_congr_left
      intro fc hfc
      exact tree_w_indep _ (hfac fc hfc).1.2 σ τ μ
    -- evaluating an identity
    have hident : ∀ id : Ident, zcheck (identExpr r.plan r.factors r.border id) = true →
        (id.rhs : K) + (id.m : K) * (ringAlg K σ τ μ).tree id.q = 0 := by
      intro id hz
      have e := zcheck_sound (natural_ident r.plan r.factors r.border id) hz σ τ μ
      simp only [identExpr] at e
      change (ringAlg K σ τ μ).add _ _ = 0 at e
      have hs : (ringAlg K σ τ μ).sum (List.zipWith (fun c B => (ringAlg K σ τ μ).mul
          ((ringAlg K σ τ μ).tree c) ((ringAlg K σ τ μ).tdet (Plan.run (ringAlg K σ τ μ) r.plan) B))
          id.cofs r.border) = 0 :=
        sum_zero_aux (fun c => (ringAlg K σ τ μ).tree c)
          (fun B => (ringAlg K σ τ μ).tdet (Plan.run (ringAlg K σ τ μ) r.plan) B) σ τ μ id.cofs r.border
          (fun B hB => (tdet_iff μ B true (hbord B hB)).2 rfl)
      rw [hs] at e
      · simp only [Alg.sub, ringAlg_add, ringAlg_mul, ringAlg_neg, Alg.one, Alg.varW, ringAlg_term, hMμ] at e
        simp only [Int.cast_one, pow_zero, mul_one, one_mul, pow_one, zero_add, Int.cast_natCast] at e
        have : μ * Mexpr r.factors K (ringAlg K σ τ 0) = 1 := inv_mul_cancel₀ hM
        rw [this] at e
        simp only [neg_add, add_eq_zero_iff_eq_neg] at e
        linear_combination (-1 : K) * e
    have h0 := hident r.ident0 hz0
    rw [hm0] at h0
    simp only [Nat.cast_zero, zero_mul, add_zero] at h0
    have hD : ((r.ident0.rhs.toNat : ℕ) : K) = 0 := by
      have : ((r.ident0.rhs.toNat : ℕ) : ℤ) = r.ident0.rhs := Int.toNat_of_nonneg hpos.le
      calc ((r.ident0.rhs.toNat : ℕ) : K) = (((r.ident0.rhs.toNat : ℕ) : ℤ) : K) :=
            (Int.cast_natCast _).symm
        _ = (r.ident0.rhs : K) := by rw [this]
        _ = 0 := h0
    obtain ⟨k, hk⟩ := Nat.dvd_of_mod_eq_zero hdiv
    have hP : ((((r.idents.map (·.m)).prod * r.allowed.prod) ^ (Nat.log2 r.ident0.rhs.toNat + 1)
        : ℕ) : K) = 0 := by
      rw [hk]; push_cast; rw [hD, zero_mul]
    push_cast at hP
    have hP' := pow_eq_zero_iff (n := Nat.log2 r.ident0.rhs.toNat + 1) (by omega) |>.1 hP
    rcases mul_eq_zero.mp hP' with h1 | h2
    · exfalso
      rw [List.prod_eq_zero_iff] at h1
      simp only [List.map_map, List.mem_map, Function.comp] at h1
      obtain ⟨id, hid, hm⟩ := h1
      obtain ⟨h1, hz⟩ := (by simpa only [Bool.and_eq_true, beq_iff_eq] using hids id hid :
        id.rhs = 1 ∧ zcheck (identExpr r.plan r.factors r.border id) = true)
      have := hident id hz
      rw [h1, hm] at this
      simp at this
    · rw [List.prod_eq_zero_iff] at h2
      simp only [List.mem_map] at h2
      obtain ⟨a, ha, h⟩ := h2
      exact ⟨a, ha, h⟩

end Sound
end TL
