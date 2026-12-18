import TL.Plan

/-!
# Sequential determination (soundness of plans)
-/

namespace TL

def sort3 (a b c : ℕ) : ℕ × ℕ × ℕ :=
  if a ≤ b then
    if b ≤ c then (a, b, c) else if a ≤ c then (a, c, b) else (c, a, b)
  else
    if a ≤ c then (b, a, c) else if b ≤ c then (b, c, a) else (c, b, a)

def blk (bl : List (ℕ × ℕ × ℕ)) (a b c : ℕ) : Bool := bl.contains (sort3 a b c)

def V3.zero {K : Type} [Zero K] : V3 K := ⟨0, 0, 0⟩

/-- `w` realizes the layout with blocks `bl` (labels `0..12`). -/
def IsReal {K : Type} [Field K] (bl : List (ℕ × ℕ × ℕ)) (w : ℕ → V3 K) : Prop :=
  (∀ a < 13, w a ≠ ⟨0, 0, 0⟩) ∧
  ∀ a b c, a < 13 → b < 13 → c < 13 → a ≠ b → a ≠ c → b ≠ c →
    (detR (w a) (w b) (w c) = 0 ↔ blk bl a b c = true)

def sep (bl : List (ℕ × ℕ × ℕ)) (x y : ℕ) : Bool :=
  x < 13 && y < 13 && x != y && (List.range 13).any (fun c => c != x && c != y && !blk bl x y c)

def wfSteps (bl : List (ℕ × ℕ × ℕ)) : List ℕ → Bool → Bool → List Step → Bool
  | placed, _, _, [] => (List.range 13).all (fun n => placed.contains n)
  | placed, sU, tU, .meet q x1 y1 x2 y2 :: l =>
      q < 13 && !placed.contains q && placed.contains x1 && placed.contains y1 &&
      placed.contains x2 && placed.contains y2 &&
      q != x1 && q != y1 && q != x2 && q != y2 && x2 != x1 && x2 != y1 &&
      blk bl q x1 y1 && blk bl q x2 y2 && !blk bl x2 x1 y1 &&
      sep bl x1 y1 && sep bl x2 y2 &&
      wfSteps bl (q :: placed) sU tU l
  | placed, sU, tU, .param q x y b :: l =>
      q < 13 && !placed.contains q && placed.contains x && placed.contains y &&
      q != x && q != y && blk bl q x y && sep bl x y && sep bl q x &&
      (if b then !tU else !sU) &&
      wfSteps bl (q :: placed) (if b then sU else true) (if b then true else tU) l

def wfPlan (bl : List (ℕ × ℕ × ℕ)) (p : Plan) : Bool :=
  p.a < 13 && p.b < 13 && p.c < 13 && p.d < 13 &&
  p.a != p.b && p.a != p.c && p.a != p.d && p.b != p.c && p.b != p.d && p.c != p.d &&
  !blk bl p.a p.b p.c && !blk bl p.a p.b p.d && !blk bl p.a p.c p.d && !blk bl p.b p.c p.d &&
  wfSteps bl [p.d, p.c, p.b, p.a] false false p.steps

section Field
variable {K : Type} [Field K]

lemma detR_zero_iff_perm {u v x : V3 K} :
    (detR v u x = 0 ↔ detR u v x = 0) := by rw [detR_perm1]; simp

lemma cross_ne_of_sep {bl} {w : ℕ → V3 K} (hw : IsReal bl w) {x y : ℕ} (h : sep bl x y = true) :
    crossR (w x) (w y) ≠ ⟨0, 0, 0⟩ := by
  unfold sep at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, List.any_eq_true,
    List.mem_range, Bool.not_eq_true', and_assoc] at h
  obtain ⟨hx, hy, hxy, c, hc, hcx, hcy, hb⟩ := h
  intro hcr
  obtain ⟨k, hk⟩ := eq_smul_of_cross_eq_zero (hw.1 x hx) hcr
  have : detR (w x) (w y) (w c) = 0 := by
    rw [hk]; simp [detR, dotR, crossR, smulR]; ring
  rw [hw.2 x y c hx hy hc hxy (Ne.symm hcx) (Ne.symm hcy)] at this
  simp_all

/-- Invariant of the sequential construction. -/
def Inv (w : ℕ → V3 K) (T : K → K → K → ℕ → V3 K) (placed : List ℕ) (sU tU : Bool) : Prop :=
  ∃ σ0 τ0 : K, ∃ c : ℕ → K, ∀ q ∈ placed, c q ≠ 0 ∧
    ∀ σ τ ω : K, (sU = true → σ = σ0) → (tU = true → τ = τ0) → w q = smulR (c q) (T σ τ ω q)

lemma smulR_ne {c : K} {u : V3 K} (h : smulR c u ≠ ⟨0, 0, 0⟩) : u ≠ ⟨0, 0, 0⟩ := by
  intro hu; apply h; rw [hu]; simp [smulR]

lemma inv_step {bl} {w : ℕ → V3 K} (hw : IsReal bl w) :
    ∀ (l : List Step) (T : K → K → K → ℕ → V3 K) (placed : List ℕ) (sU tU : Bool),
      (∀ q ∈ placed, q < 13) → Inv w T placed sU tU → wfSteps bl placed sU tU l = true →
      (∀ n < 13, n ∈ placed ∨ n ∈ (l.map fun s => match s with
          | .meet q _ _ _ _ => q | .param q _ _ _ => q)) ∧
      ∃ σ0 τ0 : K, ∃ c : ℕ → K, ∀ q < 13, c q ≠ 0 ∧ ∀ σ τ ω : K, (σ = σ0) → (τ = τ0) →
        w q = smulR (c q) (l.foldl (Step.apply (kA K σ τ ω)) (T σ τ ω) q) := by
  intro l
  induction l with
  | nil =>
    intro T placed sU tU hpl hinv hwf
    simp only [wfSteps, List.all_eq_true, List.mem_range, List.contains_iff_mem] at hwf
    refine ⟨fun n hn => Or.inl (by simpa using hwf n hn), ?_⟩
    obtain ⟨σ0, τ0, c, h⟩ := hinv
    refine ⟨σ0, τ0, c, fun q hq => ?_⟩
    have hq' : q ∈ placed := by simpa using hwf q hq
    obtain ⟨h1, h2⟩ := h q hq'
    exact ⟨h1, fun σ τ ω hσ hτ => by simpa using h2 σ τ ω (fun _ => hσ) (fun _ => hτ)⟩
  | cons s l ih =>
    intro T placed sU tU hpl hinv hwf
    cases s with
    | meet q x1 y1 x2 y2 =>
      simp only [wfSteps, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true',
        List.contains_iff_mem, bne_iff_ne, ne_eq, and_assoc] at hwf
      obtain ⟨hq13, hqp, hx1, hy1, hx2, hy2, hqx1, hqy1, hqx2, hqy2,
        hx21, hx2y1, hb1, hb2, hnb, hs1, hs2, hrest⟩ := hwf
      have hqp' : q ∉ placed := by simpa using hqp
      obtain ⟨σ0, τ0, c, hc⟩ := hinv
      -- geometric facts
      have l1ne := cross_ne_of_sep hw hs1
      have l2ne := cross_ne_of_sep hw hs2
      have hs1' := hs1; have hs2' := hs2
      simp only [sep, Bool.and_eq_true, decide_eq_true_eq] at hs1' hs2'
      have hx1l := hs1'.1.1.1; have hy1l := hs1'.1.1.2
      have hx2l := hs2'.1.1.1; have hy2l := hs2'.1.1.2
      have hx1y1 : x1 ≠ y1 := by simpa using hs1'.1.2
      have hx2y2 : x2 ≠ y2 := by simpa using hs2'.1.2
      have hd1 : dotR (w q) (crossR (w x1) (w y1)) = 0 :=
        (hw.2 q x1 y1 hq13 hx1l hy1l hqx1 hqy1 hx1y1).2 hb1
      have hd2 : dotR (w q) (crossR (w x2) (w y2)) = 0 :=
        (hw.2 q x2 y2 hq13 hx2l hy2l hqx2 hqy2 hx2y2).2 hb2
      have hm : crossR (crossR (w x1) (w y1)) (crossR (w x2) (w y2)) ≠ ⟨0, 0, 0⟩ := by
        intro h0
        obtain ⟨k, hk⟩ := eq_smul_of_cross_eq_zero l1ne h0
        have e1 : dotR (w x2) (crossR (w x2) (w y2)) = 0 := by simp [dotR, crossR]; ring
        rw [hk] at e1
        have e2 : k * dotR (w x2) (crossR (w x1) (w y1)) = 0 := by
          rw [← e1]; simp [dotR, smulR]; ring
        rcases mul_eq_zero.mp e2 with hk0 | hd
        · apply l2ne; rw [hk, hk0]; simp [smulR]
        · have := (hw.2 x2 x1 y1 hx2l hx1l hy1l hx21 hx2y1 hx1y1).1 hd
          simp_all
      obtain ⟨κ, hκ⟩ := eq_smul_of_dot_eq_zero hm hd1 hd2
      have hκ0 : κ ≠ 0 := by
        intro h0; apply hw.1 q hq13; rw [hκ, h0]; simp [smulR]
      have hpl' : ∀ r ∈ q :: placed, r < 13 := by
        intro r hr; simp at hr; rcases hr with rfl | hr; exact hq13; exact hpl r hr
      have key := ih (fun σ τ ω => Step.apply (kA K σ τ ω) (T σ τ ω) (.meet q x1 y1 x2 y2))
        (q :: placed) sU tU hpl' ?_ hrest
      · obtain ⟨hcov, rest⟩ := key
        refine ⟨fun n hn => ?_, by simpa using rest⟩
        rcases hcov n hn with h | h
        · simp at h; rcases h with rfl | h
          · right; simp
          · left; exact h
        · right; simp at h ⊢; right; exact h
      · refine ⟨σ0, τ0, upd c q (κ * (c x1 * c y1) * (c x2 * c y2)), fun r hr => ?_⟩
        simp only [List.mem_cons] at hr
        rcases hr with rfl | hr
        · obtain ⟨c1, e1⟩ := hc x1 hx1; obtain ⟨c2, e2⟩ := hc y1 hy1
          obtain ⟨c3, e3⟩ := hc x2 hx2; obtain ⟨c4, e4⟩ := hc y2 hy2
          refine ⟨by simp [upd]; exact ⟨⟨hκ0, c1, c2⟩, c3, c4⟩, fun σ τ ω hσ hτ => ?_⟩
          simp only [Step.apply, upd, if_pos rfl, kA_cross]
          rw [hκ, e1 σ τ ω hσ hτ, e2 σ τ ω hσ hτ, e3 σ τ ω hσ hτ, e4 σ τ ω hσ hτ, crossR_smul, crossR_smul,
            crossR_smul]
          apply V3.ext' <;> simp [smulR] <;> ring
        · have hrq : r ≠ q := fun h => hqp' (h ▸ hr)
          obtain ⟨c1, e1⟩ := hc r hr
          refine ⟨by simp [upd, hrq, c1], fun σ τ ω hσ hτ => ?_⟩
          simp only [Step.apply, upd, if_neg hrq]
          simpa [upd, hrq] using e1 σ τ ω hσ hτ
    | param q x y b =>
      simp only [wfSteps, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true',
        List.contains_iff_mem, bne_iff_ne, ne_eq, and_assoc] at hwf
      obtain ⟨hq13, hqp, hx, hy, hqx, hqy, hb, hsxy, hsqx, hfresh, hrest⟩ := hwf
      have hqp' : q ∉ placed := by simpa using hqp
      obtain ⟨σ0, τ0, c, hc⟩ := hinv
      have lne := cross_ne_of_sep hw hsxy
      have hs' := hsxy
      simp only [sep, Bool.and_eq_true, decide_eq_true_eq] at hs'
      have hxl := hs'.1.1.1; have hyl := hs'.1.1.2
      have hxy : x ≠ y := by simpa using hs'.1.2
      have hd : detR (w q) (w x) (w y) = 0 := (hw.2 q x y hq13 hxl hyl hqx hqy hxy).2 hb
      obtain ⟨l, m, hlm⟩ := lin_of_det_eq_zero lne hd
      have hm0 : m ≠ 0 := by
        intro h0
        apply cross_ne_of_sep hw hsqx
        rw [hlm, h0]; apply V3.ext' <;> simp [crossR] <;> ring
      obtain ⟨cx, ex⟩ := hc x hx
      obtain ⟨cy, ey⟩ := hc y hy
      have hpl' : ∀ r ∈ q :: placed, r < 13 := by
        intro r hr; simp at hr; rcases hr with rfl | hr; exact hq13; exact hpl r hr
      -- the new parameter value
      set u0 := l * c x / (m * c y) with hu0
      have key := ih (fun σ τ ω => Step.apply (kA K σ τ ω) (T σ τ ω) (.param q x y b))
        (q :: placed) (if b then sU else true) (if b then true else tU) hpl' ?_ hrest
      · obtain ⟨hcov, rest⟩ := key
        refine ⟨fun n hn => ?_, by simpa using rest⟩
        rcases hcov n hn with h | h
        · simp at h; rcases h with rfl | h
          · right; simp
          · left; exact h
        · right; simp at h ⊢; right; exact h
      · cases b with
        | true =>
          simp only [Bool.not_eq_true', if_true] at hfresh ⊢
          refine ⟨σ0, u0, upd c q (m * c y), fun r hr => ?_⟩
          simp only [List.mem_cons] at hr
          rcases hr with rfl | hr
          · refine ⟨by simp [upd]; exact ⟨hm0, cy⟩, fun σ τ ω hσ hτ => ?_⟩
            have hτ' := hτ rfl
            simp only [Step.apply, upd, if_pos rfl, if_true]
            rw [hlm, ex σ τ ω hσ (fun h => by simp_all), ey σ τ ω hσ (fun h => by simp_all), hτ', hu0]
            apply V3.ext' <;> simp [Alg.lin, smulR, Alg.varT] <;> field_simp <;> ring
          · have hrq : r ≠ q := fun h => hqp' (h ▸ hr)
            obtain ⟨c1, e1⟩ := hc r hr
            refine ⟨by simp [upd, hrq, c1], fun σ τ ω hσ hτ => ?_⟩
            simp only [Step.apply, upd, if_neg hrq]
            simpa [upd, hrq] using e1 σ τ ω hσ (fun h => by simp_all)
        | false =>
          simp only [Bool.false_eq_true, if_false] at hfresh ⊢
          refine ⟨u0, τ0, upd c q (m * c y), fun r hr => ?_⟩
          simp only [List.mem_cons] at hr
          rcases hr with rfl | hr
          · refine ⟨by simp [upd]; exact ⟨hm0, cy⟩, fun σ τ ω hσ hτ => ?_⟩
            have hσ' := hσ rfl
            simp only [Step.apply, upd, if_pos rfl]
            rw [hlm, ex σ τ ω (fun h => by simp_all) hτ, ey σ τ ω (fun h => by simp_all) hτ, hσ', hu0]
            apply V3.ext' <;> simp [Alg.lin, smulR, Alg.varS] <;> field_simp <;> ring
          · have hrq : r ≠ q := fun h => hqp' (h ▸ hr)
            obtain ⟨c1, e1⟩ := hc r hr
            refine ⟨by simp [upd, hrq, c1], fun σ τ ω hσ hτ => ?_⟩
            simp only [Step.apply, upd, if_neg hrq]
            simpa [upd, hrq] using e1 σ τ ω (fun h => by simp_all) hτ

end Field
end TL

namespace TL
section Frame
variable {K : Type} [Field K]

def Gmap (r1 r2 r3 : V3 K) (α β γ : K) (u : V3 K) : V3 K :=
  ⟨dotR u r1 / α, dotR u r2 / β, dotR u r3 / γ⟩

lemma det_Gmap (r1 r2 r3 : V3 K) (α β γ : K) (u v x : V3 K) :
    detR (Gmap r1 r2 r3 α β γ u) (Gmap r1 r2 r3 α β γ v) (Gmap r1 r2 r3 α β γ x) =
      detR u v x * detR r1 r2 r3 * (α⁻¹ * β⁻¹ * γ⁻¹) := by
  simp only [Gmap, div_eq_mul_inv, detR, dotR, crossR]
  ring

lemma det_cross3 (a b c : V3 K) :
    detR (crossR b c) (crossR c a) (crossR a b) = detR a b c ^ 2 := by
  simp only [detR, dotR, crossR]; ring

lemma eq_zero_of_dots {r1 r2 r3 u : V3 K} (hd : detR r1 r2 r3 ≠ 0)
    (h1 : dotR u r1 = 0) (h2 : dotR u r2 = 0) (h3 : dotR u r3 = 0) : u = ⟨0, 0, 0⟩ := by
  have hm : crossR r1 r2 ≠ ⟨0, 0, 0⟩ := by
    intro h; apply hd
    have e : detR r1 r2 r3 = dotR r3 (crossR r1 r2) := by simp only [detR, dotR, crossR]; ring
    rw [e, h]; simp [dotR]
  obtain ⟨k, hk⟩ := eq_smul_of_dot_eq_zero hm h1 h2
  have : k * detR r1 r2 r3 = 0 := by
    rw [← h3, hk]; simp only [detR, dotR, crossR, smulR]; ring
  rcases mul_eq_zero.mp this with h | h
  · rw [hk, h]; simp [smulR]
  · exact absurd h hd

theorem frame_normalize {bl} {w : ℕ → V3 K} (hw : IsReal bl w) (p : Plan)
    (hwf : wfPlan bl p = true) :
    ∃ w' : ℕ → V3 K, IsReal bl w' ∧
      ∃ c : ℕ → K, c p.a ≠ 0 ∧ c p.b ≠ 0 ∧ c p.c ≠ 0 ∧ c p.d ≠ 0 ∧
        w' p.a = ⟨c p.a, 0, 0⟩ ∧ w' p.b = ⟨0, c p.b, 0⟩ ∧ w' p.c = ⟨0, 0, c p.c⟩ ∧
        w' p.d = ⟨c p.d, c p.d, c p.d⟩ := by
  simp only [wfPlan, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq,
    Bool.not_eq_true', and_assoc] at hwf
  obtain ⟨ha, hb, hc, hd, hab, hac, had, hbc, hbd, hcd, n1, n2, n3, n4, -⟩ := hwf
  have nz : ∀ x y z, x < 13 → y < 13 → z < 13 → x ≠ y → x ≠ z → y ≠ z → blk bl x y z = false →
      detR (w x) (w y) (w z) ≠ 0 := by
    intro x y z hx hy hz hxy hxz hyz hb h
    rw [hw.2 x y z hx hy hz hxy hxz hyz] at h; simp_all
  have hΔ := nz _ _ _ ha hb hc hab hac hbc n1
  have hγ' := nz _ _ _ ha hb hd hab had hbd n2
  have hβ' := nz _ _ _ ha hc hd hac had hcd n3
  have hα' := nz _ _ _ hb hc hd hbc hbd hcd n4
  set r1 := crossR (w p.b) (w p.c)
  set r2 := crossR (w p.c) (w p.a)
  set r3 := crossR (w p.a) (w p.b)
  set α := dotR (w p.d) r1
  set β := dotR (w p.d) r2
  set γ := dotR (w p.d) r3
  set Δ := detR (w p.a) (w p.b) (w p.c)
  have eα : α = detR (w p.b) (w p.c) (w p.d) := by
    simp only [α, r1, detR, dotR, crossR]; ring
  have eβ : β = - detR (w p.a) (w p.c) (w p.d) := by
    simp only [β, r2, detR, dotR, crossR]; ring
  have eγ : γ = detR (w p.a) (w p.b) (w p.d) := by
    simp only [γ, r3, detR, dotR, crossR]; ring
  have hα : α ≠ 0 := by rw [eα]; exact hα'
  have hβ : β ≠ 0 := by rw [eβ]; exact neg_ne_zero.mpr hβ'
  have hγ : γ ≠ 0 := by rw [eγ]; exact hγ'
  have hdr : detR r1 r2 r3 ≠ 0 := by
    simp only [r1, r2, r3]; rw [det_cross3]; exact pow_ne_zero 2 hΔ
  let G := Gmap r1 r2 r3 α β γ
  refine ⟨fun n => G (w n), ⟨fun n hn => ?_, fun x y z hx hy hz hxy hxz hyz => ?_⟩, ?_⟩
  · intro h0
    apply hw.1 n hn
    simp only [G, Gmap, V3.mk.injEq, div_eq_zero_iff] at h0
    obtain ⟨h1, h2, h3⟩ := h0
    exact eq_zero_of_dots hdr (h1.resolve_right hα) (h2.resolve_right hβ) (h3.resolve_right hγ)
  · show detR (G (w x)) (G (w y)) (G (w z)) = 0 ↔ _
    rw [det_Gmap, ← hw.2 x y z hx hy hz hxy hxz hyz]
    constructor
    · intro h
      rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact h
        · exact absurd h hdr
      · simp [hα, hβ, hγ] at h
    · intro h; rw [h]; simp
  · refine ⟨fun n => if n = p.a then Δ / α else if n = p.b then Δ / β else if n = p.c then Δ / γ
      else 1, ?_⟩
    simp only [if_pos rfl, if_neg (Ne.symm hab), if_neg (Ne.symm hac), if_neg (Ne.symm hbc),
      if_neg (Ne.symm had), if_neg (Ne.symm hbd), if_neg (Ne.symm hcd)]
    refine ⟨div_ne_zero hΔ hα, div_ne_zero hΔ hβ, div_ne_zero hΔ hγ, one_ne_zero, ?_, ?_, ?_, ?_⟩
    all_goals apply V3.ext' <;> simp only [G, Gmap] <;>
      first
        | exact div_self (by assumption)
        | (rw [div_eq_zero_iff]; left; simp only [r1, r2, r3, dotR, crossR] <;> ring)
        | (congr 1 <;> (try simp only [Δ, r1, r2, r3, detR, dotR, crossR]) <;> ring)

end Frame
end TL

namespace TL
section Sound
variable {K : Type} [Field K]

theorem plan_sound {bl} {w : ℕ → V3 K} (hw : IsReal bl w) (p : Plan) (hwf : wfPlan bl p = true) :
    ∃ σ τ : K, ∀ ω : K, ∀ a b c, a < 13 → b < 13 → c < 13 → a ≠ b → a ≠ c → b ≠ c →
      (detR (p.run (kA K σ τ ω) a) (p.run (kA K σ τ ω) b) (p.run (kA K σ τ ω) c) = 0 ↔
        blk bl a b c = true) := by
  obtain ⟨w', hw', c, ca, cb, cc, cd, ea, eb, ec, ed⟩ := frame_normalize hw p hwf
  have hwf' := hwf
  simp only [wfPlan, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq,
    Bool.not_eq_true', and_assoc] at hwf'
  obtain ⟨ha, hb, hc, hd, hab, hac, had, hbc, hbd, hcd, -, -, -, -, hsteps⟩ := hwf'
  have hinv : Inv w' (fun σ τ ω => frameTbl (kA K σ τ ω) p) [p.d, p.c, p.b, p.a] false false := by
    refine ⟨0, 0, c, fun q hq => ?_⟩
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl | rfl
    · refine ⟨cd, fun σ τ ω _ _ => ?_⟩
      simp only [frameTbl, upd, if_pos rfl, ed]
      apply V3.ext' <;> simp [smulR, Alg.one]
    · refine ⟨cc, fun σ τ ω _ _ => ?_⟩
      simp only [frameTbl, upd, if_pos rfl, if_neg hcd, ec]
      apply V3.ext' <;> simp [smulR, Alg.one, Alg.zero]
    · refine ⟨cb, fun σ τ ω _ _ => ?_⟩
      simp only [frameTbl, upd, if_pos rfl, if_neg hbd, if_neg hbc, eb]
      apply V3.ext' <;> simp [smulR, Alg.one, Alg.zero]
    · refine ⟨ca, fun σ τ ω _ _ => ?_⟩
      simp only [frameTbl, upd, if_pos rfl, if_neg had, if_neg hab, if_neg hac, ea]
      apply V3.ext' <;> simp [smulR, Alg.one, Alg.zero]
  obtain ⟨-, σ0, τ0, c', hc'⟩ := inv_step hw' p.steps _ _ false false
    (by intro q hq; simp at hq; omega) hinv hsteps
  refine ⟨σ0, τ0, fun ω a b cc ha hb hc hab hac hbc => ?_⟩
  have e : ∀ q < 13, w' q = smulR (c' q) (p.run (kA K σ0 τ0 ω) q) :=
    fun q hq => (hc' q hq).2 σ0 τ0 ω rfl rfl
  rw [← hw'.2 a b cc ha hb hc hab hac hbc, e a ha, e b hb, e cc hc, detR_smul]
  constructor
  · intro h; rw [h]; simp
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · simp [(hc' a ha).1, (hc' b hb).1, (hc' cc hc).1] at h
    · exact h

end Sound
end TL
