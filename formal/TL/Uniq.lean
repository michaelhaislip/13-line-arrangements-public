import TL.Cert

namespace TL
section U
variable {K : Type} [Field K]

theorem frame_normalize' {bl} {w : ℕ → V3 K} (hw : IsReal bl w) (p : Plan)
    (hwf : wfPlan bl p = true) :
    ∃ r1 r2 r3 : V3 K, ∃ α β γ : K, detR r1 r2 r3 ≠ 0 ∧ α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 ∧
      IsReal bl (fun n => Gmap r1 r2 r3 α β γ (w n)) ∧
      ∃ c : ℕ → K, c p.a ≠ 0 ∧ c p.b ≠ 0 ∧ c p.c ≠ 0 ∧ c p.d ≠ 0 ∧
        Gmap r1 r2 r3 α β γ (w p.a) = ⟨c p.a, 0, 0⟩ ∧ Gmap r1 r2 r3 α β γ (w p.b) = ⟨0, c p.b, 0⟩ ∧
        Gmap r1 r2 r3 α β γ (w p.c) = ⟨0, 0, c p.c⟩ ∧
        Gmap r1 r2 r3 α β γ (w p.d) = ⟨c p.d, c p.d, c p.d⟩ := by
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
  refine ⟨r1, r2, r3, α, β, γ, hdr, hα, hβ, hγ, ⟨fun n hn => ?_, fun x y z hx hy hz hxy hxz hyz => ?_⟩, ?_⟩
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


theorem plan_sound' {bl} {w : ℕ → V3 K} (hw : IsReal bl w) (p : Plan) (hwf : wfPlan bl p = true) :
    ∃ r1 r2 r3 : V3 K, ∃ α β γ : K, detR r1 r2 r3 ≠ 0 ∧ α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 ∧
    ∃ σ τ : K, (∀ ω : K, ∀ a b c, a < 13 → b < 13 → c < 13 → a ≠ b → a ≠ c → b ≠ c →
      (detR (p.run (kA K σ τ ω) a) (p.run (kA K σ τ ω) b) (p.run (kA K σ τ ω) c) = 0 ↔
        blk bl a b c = true)) ∧ ∃ c' : ℕ → K, ∀ q < 13,
          Gmap r1 r2 r3 α β γ (w q) = smulR (c' q) (p.run (kA K σ τ 0) q) := by
  obtain ⟨r1, r2, r3, α, β, γ, hdr, hα, hβ, hγ, hw', c, ca, cb, cc, cd, ea, eb, ec, ed⟩ :=
    frame_normalize' hw p hwf
  set w' := fun n => Gmap r1 r2 r3 α β γ (w n) with hw'def
  replace ea : w' p.a = ⟨c p.a, 0, 0⟩ := ea
  replace eb : w' p.b = ⟨0, c p.b, 0⟩ := eb
  replace ec : w' p.c = ⟨0, 0, c p.c⟩ := ec
  replace ed : w' p.d = ⟨c p.d, c p.d, c p.d⟩ := ed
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
  refine ⟨r1, r2, r3, α, β, γ, hdr, hα, hβ, hγ, σ0, τ0, fun ω a b cc ha hb hc hab hac hbc => ?_,
    c', fun q hq => (hc' q hq).2 σ0 τ0 0 rfl rfl⟩
  have e : ∀ q < 13, w' q = smulR (c' q) (p.run (kA K σ0 τ0 ω) q) :=
    fun q hq => (hc' q hq).2 σ0 τ0 ω rfl rfl
  rw [← hw'.2 a b cc ha hb hc hab hac hbc, e a ha, e b hb, e cc hc, detR_smul]
  constructor
  · intro h; rw [h]; simp
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · simp [(hc' a ha).1, (hc' b hb).1, (hc' cc hc).1] at h
    · exact h


def uExpr (p : Plan) (fs : List Factor) (border : List (ℕ × ℕ × ℕ)) (tgt : TTree) (id : Ident)
    (α : Type) (A : Alg α) : α :=
  A.sub (identExpr p fs border id α A) (A.tree tgt)

lemma natural_u (p : Plan) (fs) (border) (tgt : TTree) (id : Ident) :
    Natural (uExpr p fs border tgt id) := by
  intro α A hA
  simp only [uExpr, Alg.sub]
  rw [natural_ident p fs border id α A hA, ← fold_treeA A hA tgt]
  rfl

theorem u_eval (r : Cert) (h : checkCert r = true) (hf : r.forced = none) {σ τ : K}
    (hV : ∀ ω : K, ∀ a b c, a < 13 → b < 13 → c < 13 → a ≠ b → a ≠ c → b ≠ c →
      (detR (r.plan.run (kA K σ τ ω) a) (r.plan.run (kA K σ τ ω) b) (r.plan.run (kA K σ τ ω) c) = 0 ↔
        blk r.bl a b c = true))
    (tgt : TTree) (htw : tgt.noW = true) (id : Ident) (hrhs : id.rhs = 0) (hm : (id.m : K) = 0)
    (hz : zcheck (uExpr r.plan r.factors r.border tgt id) = true) :
    (ringAlg K σ τ 0).tree tgt = 0 := by
  unfold checkCert at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hwf, hrest⟩ := h
  have tdet_iff : ∀ ω T b, isTriple r.bl T b = true →
      ((ringAlg K σ τ ω).tdet (r.plan.run (ringAlg K σ τ ω)) T = 0 ↔ b = true) := by
    intro ω T b hT
    simp only [isTriple, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, beq_iff_eq,
      and_assoc] at hT
    obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hT
    simp only [Alg.tdet, kA_det]
    rw [hV ω _ _ _ h1 h2 h3 h4 h5 h6, h7]
  rw [hf] at hrest
  · 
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
    · have e := zcheck_sound (natural_u r.plan r.factors r.border tgt id) hz σ τ μ
      simp only [uExpr, identExpr, Alg.sub] at e
      change (ringAlg K σ τ μ).add ((ringAlg K σ τ μ).add _ _) _ = 0 at e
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
        rw [tree_w_indep tgt htw σ τ μ, hrhs, hm] at e
        simp only [Int.cast_zero, zero_mul, zero_add, neg_zero] at e
        first | linear_combination e | linear_combination -e

end U
end TL
