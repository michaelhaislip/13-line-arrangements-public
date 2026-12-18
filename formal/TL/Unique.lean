import TL.Main
import TL.UData
import TL.UMat

/-!
# Uniqueness up to projective equivalence and relabelling
-/

namespace TL
open Projectivization Matrix
open scoped LinearAlgebra.Projectivization

variable {K : Type} [Field K]

theorem census184 : census 184 = cert184.bl := by decide +kernel
theorem census192 : census 192 = cert192.bl := by decide +kernel

theorem classify_real (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (hinj : Function.Injective ℓ)
    (h24 : {p | (thru ℓ p).card = 3}.encard = 24) :
    ∃ i < 267, ∃ f g, IsPerm f g ∧ IsReal (census i) (fun n => toV (ℓ (fn (f n))).rep) := by
  obtain ⟨i, hi, f, g, hp, hC⟩ := classify census 267 NN stree all_ok (by decide) stree_root
    (toConfig hinj h24)
  refine ⟨i, hi, f, g, hp, fun a _ => toV_ne (ℓ (fn (f a))).rep_ne_zero, ?_⟩
  intro a b c ha hb hc hab hac hbc
  have fa := hp.flt a ha
  have fb := hp.flt b hb
  have fc := hp.flt c hc
  have nab : f a ≠ f b := fun e => hab (hp.inj ha hb e)
  have nac : f a ≠ f c := fun e => hac (hp.inj ha hc e)
  have nbc : f b ≠ f c := fun e => hbc (hp.inj hb hc e)
  rw [← hC a b c ha hb hc hab hac hbc]
  show _ ↔ concP ℓ (f a) (f b) (f c)
  rw [← conc_rep (fun e => fn_ne fa fb nab (hinj e))]
  simp only [concP, mem_thru]
  constructor
  · intro h; exact ⟨fa, fb, fc, nab, nac, nbc, h⟩
  · rintro ⟨-, -, -, -, -, -, h⟩; exact h

theorem layout_char {i : ℕ} (hi : i < 267) {W : ℕ → V3 K} (hw : IsReal (census i) W) :
    ∃ a ∈ allowedOf i, (a : K) = 0 := by
  obtain ⟨r, hr, hbl, hal⟩ := cert_for i hi
  rw [← hbl] at hw; rw [← hal]; exact cert_sound r hr hw

/-- in characteristic 7 the layout is 184, in characteristic 11 it is 192 -/
theorem idx_eq {i : ℕ} (hi : i < 267) {W : ℕ → V3 K} (hw : IsReal (census i) W) :
    (ringChar K = 7 → i = 184) ∧ (ringChar K = 11 → i = 192) := by
  obtain ⟨a, ha, h0⟩ := layout_char hi hw
  have h0' := (ringChar.spec K a).1 h0
  unfold allowedOf at ha
  split_ifs at ha with h1 h2
  · simp only [List.mem_singleton] at ha; subst ha
    refine ⟨fun _ => h1, fun h => ?_⟩; rw [h] at h0'; norm_num at h0'
  · simp only [List.mem_singleton] at ha; subst ha
    refine ⟨fun h => ?_, fun _ => h2⟩; rw [h] at h0'; norm_num at h0'
  · simp at ha

theorem rigid (r : Cert) (hr : checkCert r = true) (hf : r.forced = none) (q : ℕ) [CharP K q]
    (tS tT : TTree) (iS iT : Ident) (hzS : zcheck (uExpr r.plan r.factors r.border tS iS) = true)
    (hzT : zcheck (uExpr r.plan r.factors r.border tT iT) = true) (hmS : iS.m = q)
    (hmT : iT.m = q) (hrS : iS.rhs = 0) (hrT : iT.rhs = 0) (hwS : tS.noW = true)
    (hwT : tT.noW = true) (a b : K) (evS : ∀ σ τ : K, (ringAlg K σ τ 0).tree tS = σ - a)
    (evT : ∀ σ τ : K, (ringAlg K σ τ 0).tree tT = τ - b) {w : ℕ → V3 K} (hw : IsReal r.bl w) :
    ∃ r1 r2 r3 : V3 K, ∃ α β γ : K, detR r1 r2 r3 ≠ 0 ∧ α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 ∧
      ∃ c' : ℕ → K, ∀ n < 13, Gmap r1 r2 r3 α β γ (w n) = smulR (c' n) (r.plan.run (kA K a b 0) n) := by
  obtain ⟨hwf, -⟩ := Bool.and_eq_true_iff.1 (by unfold checkCert at hr; exact hr)
  obtain ⟨r1, r2, r3, α, β, γ, hd, hα, hβ, hγ, σ, τ, hV, c', hc'⟩ := plan_sound' hw r.plan hwf
  have hq : ((q : ℕ) : K) = 0 := CharP.cast_eq_zero K q
  have e1 := u_eval r hr hf hV tS hwS iS hrS (by rw [hmS]; exact hq) hzS
  have e2 := u_eval r hr hf hV tT hwT iT hrT (by rw [hmT]; exact hq) hzT
  rw [evS] at e1; rw [evT] at e2
  have : σ = a := sub_eq_zero.1 e1
  have : τ = b := sub_eq_zero.1 e2
  subst σ τ
  exact ⟨r1, r2, r3, α, β, γ, hd, hα, hβ, hγ, c', hc'⟩


section Asm
variable (R : ℕ → V3 K)

theorem fromV_smul (c : K) (u : V3 K) : fromV (smulR c u) = c • fromV u := by
  funext i; fin_cases i <;> simp [fromV, smulR]

theorem mulVec_eq_of_gmap {r1 r2 r3 : V3 K} {α β γ c : K} {v : Fin 3 → K} {u : V3 K}
    (h : Gmap r1 r2 r3 α β γ (toV v) = smulR c u) : gm r1 r2 r3 α β γ *ᵥ v = c • fromV u := by
  rw [← fromV_toV (gm r1 r2 r3 α β γ *ᵥ v), gm_mulVec, h, fromV_smul]

/-- Two arrangements whose frame-normalized lines are proportional to the same vectors are
projectively equivalent up to relabelling. -/
theorem assemble (ℓ ℓ' : Fin 13 → ℙ K (Fin 3 → K)) (f g f' g' : ℕ → ℕ) (hp : IsPerm f g)
    (hp' : IsPerm f' g') (r1 r2 r3 : V3 K) (α β γ : K) (hd : detR r1 r2 r3 ≠ 0) (hα : α ≠ 0)
    (hβ : β ≠ 0) (hγ : γ ≠ 0) (c : ℕ → K)
    (hc : ∀ n < 13, Gmap r1 r2 r3 α β γ (toV (ℓ (fn (f n))).rep) = smulR (c n) (R n))
    (s1 s2 s3 : V3 K) (α' β' γ' : K) (hd' : detR s1 s2 s3 ≠ 0) (hα' : α' ≠ 0)
    (hβ' : β' ≠ 0) (hγ' : γ' ≠ 0) (c' : ℕ → K)
    (hc' : ∀ n < 13, Gmap s1 s2 s3 α' β' γ' (toV (ℓ' (fn (f' n))).rep) = smulR (c' n) (R n)) :
    ∃ σ : Equiv.Perm (Fin 13), ∃ G : LinearMap.GeneralLinearGroup K (Fin 3 → K),
      ∀ i, ℓ' (σ i) = G • ℓ i := by
  have h1 : (gm r1 r2 r3 α β γ).det ≠ 0 := gm_det hd hα hβ hγ
  have h2 : (gm s1 s2 s3 α' β' γ').det ≠ 0 := gm_det hd' hα' hβ' hγ'
  refine ⟨⟨fun j => fn (f' (g j.val)), fun j => fn (f (g' j.val)), fun j => ?_, fun j => ?_⟩,
    glOf (gm r1 r2 r3 α β γ) (gm s1 s2 s3 α' β' γ') h1 h2, fun i => ?_⟩
  · simp only
    rw [fn_val (hp'.flt _ (hp.glt _ j.isLt)), hp'.gf _ (hp.glt _ j.isLt), hp.fg _ j.isLt, fn_fin]
  · simp only
    rw [fn_val (hp.flt _ (hp'.glt _ j.isLt)), hp.gf _ (hp'.glt _ j.isLt), hp'.fg _ j.isLt, fn_fin]
  · simp only [Equiv.coe_fn_mk]
    set n := g i.val with hn
    have hn13 : n < 13 := hp.glt _ i.isLt
    have hi : fn (f n) = i := by rw [hn, hp.fg _ i.isLt, fn_fin]
    rw [← hi]
    have hv := mulVec_eq_of_gmap (hc n hn13)
    have hv' := mulVec_eq_of_gmap (hc' n hn13)
    set v := (ℓ (fn (f n))).rep
    set v' := (ℓ' (fn (f' n))).rep
    have hc2 : c' n ≠ 0 := by
      intro h0
      rw [h0, zero_smul] at hv'
      apply (ℓ' (fn (f' n))).rep_ne_zero
      show v' = 0
      rw [← inv_mulVec_cancel (gm s1 s2 s3 α' β' γ') h2 v', hv', mulVec_zero]
    have key : glOf (gm r1 r2 r3 α β γ) (gm s1 s2 s3 α' β' γ') h1 h2 • v = (c n / c' n) • v' := by
      rw [glOf_smul, hv, mulVec_smul, ← inv_mulVec_cancel (gm s1 s2 s3 α' β' γ') h2 v', hv', mulVec_smul,
        smul_smul, div_mul_cancel₀ _ hc2]
    have hc1 : c n ≠ 0 := by
      intro h0
      rw [h0, zero_div, zero_smul] at key
      exact (smul_ne_zero_iff_ne _).2 (ℓ (fn (f n))).rep_ne_zero key
    conv_rhs => rw [← (ℓ (fn (f n))).mk_rep]
    rw [smul_mk]
    conv_lhs => rw [← (ℓ' (fn (f' n))).mk_rep]
    rw [mk_eq_mk_iff']
    refine ⟨c' n / c n, ?_⟩
    rw [key, smul_smul, div_mul_div_cancel₀ hc1, div_self hc2, one_smul]


theorem uniq_case (q : ℕ) [CharP K q] (r : Cert) (hr : checkCert r = true) (hf : r.forced = none)
    (tS tT : TTree) (iS iT : Ident) (hzS : zcheck (uExpr r.plan r.factors r.border tS iS) = true)
    (hzT : zcheck (uExpr r.plan r.factors r.border tT iT) = true) (hmS : iS.m = q)
    (hmT : iT.m = q) (hrS : iS.rhs = 0) (hrT : iT.rhs = 0) (hwS : tS.noW = true)
    (hwT : tT.noW = true) (a b : K) (evS : ∀ σ τ : K, (ringAlg K σ τ 0).tree tS = σ - a)
    (evT : ∀ σ τ : K, (ringAlg K σ τ 0).tree tT = τ - b)
    (ℓ ℓ' : Fin 13 → ℙ K (Fin 3 → K)) (f g f' g' : ℕ → ℕ) (hp : IsPerm f g) (hp' : IsPerm f' g')
    (hw : IsReal r.bl (fun n => toV (ℓ (fn (f n))).rep))
    (hw' : IsReal r.bl (fun n => toV (ℓ' (fn (f' n))).rep)) :
    ∃ σ : Equiv.Perm (Fin 13), ∃ G : LinearMap.GeneralLinearGroup K (Fin 3 → K),
      ∀ i, ℓ' (σ i) = G • ℓ i := by
  obtain ⟨r1, r2, r3, α, β, γ, hd, hα, hβ, hγ, c, hc⟩ :=
    rigid r hr hf q tS tT iS iT hzS hzT hmS hmT hrS hrT hwS hwT a b evS evT hw
  obtain ⟨s1, s2, s3, α', β', γ', hd', hα', hβ', hγ', c', hc'⟩ :=
    rigid r hr hf q tS tT iS iT hzS hzT hmS hmT hrS hrT hwS hwT a b evS evT hw'
  exact assemble _ ℓ ℓ' f g f' g' hp hp' r1 r2 r3 α β γ hd hα hβ hγ c hc s1 s2 s3 α' β' γ' hd'
    hα' hβ' hγ' c' hc'

/-- **Uniqueness.** In characteristic 7 or 11, any two arrangements of 13 distinct lines with
exactly 24 triple points are projectively equivalent up to relabelling the lines: there are a
permutation `σ` of the labels and a linear automorphism `G` of `K³` (acting on the dual
coordinates of the lines) with `ℓ' (σ i) = G • ℓ i` for every `i`. -/
theorem uniqueness (hK : ringChar K = 7 ∨ ringChar K = 11) (ℓ ℓ' : Fin 13 → ℙ K (Fin 3 → K))
    (hinj : Function.Injective ℓ)
    (h24 : {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = 3}.encard = 24)
    (hinj' : Function.Injective ℓ')
    (h24' : {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ' i)}.ncard = 3}.encard = 24) :
    ∃ σ : Equiv.Perm (Fin 13), ∃ G : LinearMap.GeneralLinearGroup K (Fin 3 → K),
      ∀ i, ℓ' (σ i) = G • ℓ i := by
  simp only [ncard_eq_thru] at h24 h24'
  obtain ⟨i, hi, f, g, hp, hw⟩ := classify_real ℓ hinj h24
  obtain ⟨i', hi', f', g', hp', hw'⟩ := classify_real ℓ' hinj' h24'
  rcases hK with h | h
  · have e := (idx_eq hi hw).1 h
    have e' := (idx_eq hi' hw').1 h
    subst e e'
    have := ringChar.of_eq h
    rw [census184] at hw hw'
    exact uniq_case 7 cert184 cert184_ok cert184_none t184S t184T u184S u184T uz184S uz184T rfl rfl
      rfl rfl rfl rfl 1 (-2) (fun σ τ => by simp [t184S, ringAlg, Alg.mk', TTree.foldTA]; ring)
      (fun σ τ => by simp [t184T, ringAlg, Alg.mk', TTree.foldTA]; ring) ℓ ℓ' f g f' g' hp hp' hw hw'
  · have e := (idx_eq hi hw).2 h
    have e' := (idx_eq hi' hw').2 h
    subst e e'
    have := ringChar.of_eq h
    rw [census192] at hw hw'
    exact uniq_case 11 cert192 cert192_ok cert192_none t192S t192T u192S u192T uz192S uz192T rfl
      rfl rfl rfl rfl rfl (-3) (-4) (fun σ τ => by simp [t192S, ringAlg, Alg.mk', TTree.foldTA]; ring)
      (fun σ τ => by simp [t192T, ringAlg, Alg.mk', TTree.foldTA]; ring) ℓ ℓ' f g f' g' hp hp' hw hw'

end Asm

/-- Structure of every such arrangement (any field): no point lies on four or more of the lines,
and exactly six points lie on exactly two of them. -/
theorem structure_facts (ℓ : Fin 13 → ℙ K (Fin 3 → K)) (hinj : Function.Injective ℓ)
    (h24 : {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = 3}.encard = 24) :
    (∀ p : ℙ K (Fin 3 → K), {i : Fin 13 | p.orthogonal (ℓ i)}.ncard ≤ 3) ∧
      {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = 2}.encard = 6 := by
  classical
  simp only [ncard_eq_thru] at h24 ⊢
  refine ⟨le3 hinj h24, ?_⟩
  have e : {p | (thru ℓ p).card = 2} =
      ↑((X.image (F ℓ)).filter (fun p => ¬ (thru ℓ p).card = 3)) := by
    ext p
    simp only [Set.mem_ofPred_eq, Finset.coe_filter, mem_imF hinj]
    have := le3 hinj h24 p
    constructor
    · intro h; exact ⟨by omega, by omega⟩
    · intro h; omega
  rw [e, Set.encard_coe_eq_coe_finsetCard, R_card hinj h24]; rfl

/-- In characteristic 7 or 11 every such arrangement is projectively equivalent, up to
relabelling, to one whose lines have integer (hence prime-field) coordinates. -/
theorem prime_field_model (hK : ringChar K = 7 ∨ ringChar K = 11) (ℓ : Fin 13 → ℙ K (Fin 3 → K))
    (hinj : Function.Injective ℓ)
    (h24 : {p : ℙ K (Fin 3 → K) | {i : Fin 13 | p.orthogonal (ℓ i)}.ncard = 3}.encard = 24) :
    ∃ v : Fin 13 → Fin 3 → ℤ, ∃ hv : ∀ i, (fun j => (v i j : K)) ≠ 0,
      ∃ σ : Equiv.Perm (Fin 13), ∃ G : LinearMap.GeneralLinearGroup K (Fin 3 → K),
        ∀ i, ℓ (σ i) = G • mk K (fun j => (v i j : K)) (hv i) := by
  have hex : ∃ v : Fin 13 → Fin 3 → ℤ, ∃ hv : ∀ i, (fun j => (v i j : K)) ≠ 0,
      Function.Injective (fun i => mk K (fun j => (v i j : K)) (hv i)) ∧
      {p | (thru (fun i => mk K (fun j => (v i j : K)) (hv i)) p).card = 3}.encard = 24 := by
    rcases hK with h | h
    · have := ringChar.of_eq h; exact exists_of_real (K := K) 7 pts7 (census 184) real7
    · have := ringChar.of_eq h; exact exists_of_real (K := K) 11 pts11 (census 192) real11
  obtain ⟨v, hv, h1, h2⟩ := hex
  refine ⟨v, hv, uniqueness hK _ ℓ h1 ?_ hinj h24⟩
  simp only [ncard_eq_thru]; exact h2

end TL
