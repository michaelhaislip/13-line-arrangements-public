import TL.Search

namespace TL
open Classical

theorem permOK_sound {π : List ℕ} (h : permOK π = true) : IsPerm (pf π) (pinv π) := by
  simp only [permOK, List.all_eq_true, List.mem_range, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h
  exact ⟨fun a ha => (h a ha).1.1.1, fun a ha => (h a ha).1.1.2, fun a ha => (h a ha).1.2,
    fun a ha => (h a ha).2⟩

theorem contains_iff {α} [BEq α] [LawfulBEq α] {l : List α} {a : α} : l.contains a = true ↔ a ∈ l := by
  simp

namespace Config
variable (K : Config) (f : ℕ → ℕ)

theorem p1 : ∀ a b c, K.C (f a) (f b) (f c) → K.C (f b) (f a) (f c) := fun _ _ _ h => K.sw1 _ _ _ h
theorem p2 : ∀ a b c, K.C (f a) (f b) (f c) → K.C (f a) (f c) (f b) := fun _ _ _ h => K.sw2 _ _ _ h

theorem s3iff (a b c : ℕ) : K.C (f (sort3 a b c).1) (f (sort3 a b c).2.1) (f (sort3 a b c).2.2) ↔
    K.C (f a) (f b) (f c) :=
  sort3_iff (P := fun x y z => K.C (f x) (f y) (f z)) (K.p1 f) (K.p2 f) a b c

end Config

theorem sortP_cases (a b : ℕ) : sortP a b = (a, b) ∨ sortP a b = (b, a) := by
  unfold sortP; split_ifs <;> simp

theorem nC_sortP (K : Config) {f : ℕ → ℕ} {a b : ℕ}
    (h : ∀ c, ¬ K.C (f (sortP a b).1) (f (sortP a b).2) c) : ∀ c, ¬ K.C (f a) (f b) c := by
  intro c hc
  rcases sortP_cases a b with e | e <;> rw [e] at h
  · exact h c hc
  · exact h c (K.sw1 _ _ _ hc)

theorem covS_iff {S : List (ℕ × ℕ × ℕ)} {a b : ℕ} :
    covS S a b = true ↔ ∃ t ∈ S, mem3 a t = true ∧ mem3 b t = true := by
  simp [covS, List.any_eq_true]

theorem covS_comm {S : List (ℕ × ℕ × ℕ)} {a b : ℕ} : covS S a b = covS S b a := by
  unfold covS; congr 1; funext t; rw [Bool.and_comm]

theorem mem3_iff {a : ℕ} {t : ℕ × ℕ × ℕ} : mem3 a t = true ↔ a = t.1 ∨ a = t.2.1 ∨ a = t.2.2 := by
  simp [mem3, or_assoc]

theorem third {P : ℕ → ℕ → ℕ → Prop} (h1 : ∀ a b c, P a b c → P b a c)
    (h2 : ∀ a b c, P a b c → P a c b) {t : ℕ × ℕ × ℕ} {a b : ℕ}
    (ht : P t.1 t.2.1 t.2.2) (ha : mem3 a t = true) (hb : mem3 b t = true) (hab : a ≠ b) :
    ∃ d, mem3 d t = true ∧ P a b d := by
  obtain ⟨t1, t2, t3⟩ := t
  have hp := perm_all h1 h2 ht
  simp only [mem3_iff] at ha hb ⊢
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    first
    | exact absurd rfl hab
    | exact ⟨t1, Or.inl rfl, by tauto⟩
    | exact ⟨t2, Or.inr (Or.inl rfl), by tauto⟩
    | exact ⟨t3, Or.inr (Or.inr rfl), by tauto⟩

def In13 (S : List (ℕ × ℕ × ℕ)) : Prop := ∀ t ∈ S, t.1 < 13 ∧ t.2.1 < 13 ∧ t.2.2 < 13

theorem mem3_lt {S : List (ℕ × ℕ × ℕ)} (hS : In13 S) {t} (ht : t ∈ S) {d} (hd : mem3 d t = true) :
    d < 13 := by
  have := hS t ht; rw [mem3_iff] at hd; omega

/-- if `a,b` share a block and `a b e` are concurrent then the block contains `e`. -/
theorem cov_lin {K : Config} {f g : ℕ → ℕ} (hp : IsPerm f g) {S L} (hE : Emb K f S L) (hS : In13 S)
    {a b e : ℕ} (hc : covS S a b = true) (hab : a ≠ b) (he : e < 13) (hC : K.C (f a) (f b) (f e)) :
    ∃ t ∈ S, mem3 a t = true ∧ mem3 b t = true ∧ mem3 e t = true := by
  obtain ⟨t, ht, ha, hb⟩ := covS_iff.1 hc
  obtain ⟨d, hd, hC'⟩ := third (P := fun x y z => K.C (f x) (f y) (f z)) (K.p1 f) (K.p2 f)
    (hE.1 t ht) ha hb hab
  have : d = e := hp.inj (mem3_lt hS ht hd) he (K.lin _ _ _ _ hC' hC)
  exact ⟨t, ht, ha, hb, this ▸ hd⟩

theorem covS_of {S : List (ℕ × ℕ × ℕ)} {t} (ht : t ∈ S) {a b} (ha : mem3 a t = true)
    (hb : mem3 b t = true) : covS S a b = true := covS_iff.2 ⟨t, ht, ha, hb⟩

theorem validS_iff {S : List (ℕ × ℕ × ℕ)} :
    validS S = true ↔ ∀ t ∈ S, t.1 < t.2.1 ∧ t.2.1 < t.2.2 ∧ t.2.2 < 13 := by
  simp [validS, List.all_eq_true, and_assoc]

theorem validS_in13 {S : List (ℕ × ℕ × ℕ)} (h : validS S = true) : In13 S := by
  intro t ht; have := validS_iff.1 h t ht; omega

theorem und_false {S L} {a b : ℕ} (h : und S L a b = false) (hab : a ≠ b) (ha : a < 13) (hb : b < 13) :
    covS S a b = true ∨ sortP a b ∈ L := by
  simp only [und, Bool.and_eq_false_iff, decide_eq_false_iff_not,
    Bool.not_eq_false', contains_iff] at h
  rcases h with (((h | h) | h) | h) | h
  · simp [hab] at h
  · exact absurd ha h
  · exact absurd hb h
  · exact Or.inl h
  · exact Or.inr h

/-! ### leaf -/

theorem leaf_iff {K : Config} {f g : ℕ → ℕ} (hp : IsPerm f g) {S L} (hE : Emb K f S L)
    (hS : validS S = true) (hD : allDec S L = true) {a b c : ℕ} (ha : a < 13) (hb : b < 13)
    (hc : c < 13) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    K.C (f a) (f b) (f c) ↔ sort3 a b c ∈ S := by
  constructor
  · intro hC
    have hu : und S L a b = false := by
      simp only [allDec, List.all_eq_true, List.mem_range, Bool.not_eq_true'] at hD
      exact hD a ha b hb
    rcases und_false hu hab ha hb with hcov | hL
    · obtain ⟨t, ht, h1, h2, h3⟩ := cov_lin hp hE (validS_in13 hS) hcov hab hc hC
      have hv := validS_iff.1 hS t ht
      obtain ⟨t1, t2, t3⟩ := t
      simp only [mem3_iff] at h1 h2 h3 hv
      have : sort3 a b c = (t1, t2, t3) := by
        rcases h1 with rfl | rfl | rfl <;> rcases h2 with rfl | rfl | rfl <;>
          rcases h3 with rfl | rfl | rfl <;>
          first | exact absurd rfl hab | exact absurd rfl hac | exact absurd rfl hbc |
            (unfold sort3; split_ifs <;> simp only [Prod.mk.injEq] <;>
              refine ⟨?_, ?_, ?_⟩ <;> first | trivial | omega)
      rw [this]; exact ht
    · exact absurd hC (nC_sortP K (hE.2 _ hL) _)
  · intro h
    exact (K.s3iff f a b c).1 (hE.1 _ h)

theorem leaf_good {census : ℕ → List (ℕ × ℕ × ℕ)} {ncen : ℕ} {n : Node} {i : ℕ} {σ : List ℕ}
    (hi : i < ncen) (hS : validS n.S = true) (h : leafOK (census i) n σ = true) :
    Good census ncen n.S n.L := by
  intro K f g hp hE
  simp only [leafOK, Bool.and_eq_true, List.all_eq_true, contains_iff] at h
  obtain ⟨⟨⟨hσ, hD⟩, h1⟩, h2⟩ := h
  have hs := permOK_sound hσ
  refine ⟨i, hi, fun a => f (pf σ a), fun a => pinv σ (g a), hp.comp hs, ?_⟩
  intro a b c ha hb hc hab hac hbc
  have ne : ∀ x y, x < 13 → y < 13 → x ≠ y → pf σ x ≠ pf σ y := fun x y hx hy hxy e =>
    hxy (hs.inj hx hy e)
  rw [leaf_iff hp hE hS hD (hs.flt a ha) (hs.flt b hb) (hs.flt c hc) (ne _ _ ha hb hab)
    (ne _ _ ha hc hac) (ne _ _ hb hc hbc)]
  simp only [blk, contains_iff]
  constructor
  · intro hm
    have := h2 _ hm
    simp only [s3, sort3_map (pinv σ)] at this
    rwa [hs.gf a ha, hs.gf b hb, hs.gf c hc] at this
  · intro hm
    have := h1 _ hm
    simp only [s3, sort3_map (pf σ)] at this
    exact this

/-! ### links -/

theorem link_emb {K : Config} {f : ℕ → ℕ} {tg : Node} {S' L'} {π : List ℕ}
    (hl : linkOK tg S' L' π = true) (hE : Emb K f S' L') :
    Emb K (fun a => f (pf π a)) tg.S tg.L := by
  simp only [linkOK, Bool.and_eq_true, List.all_eq_true, contains_iff] at hl
  constructor
  · intro B hB
    have := hE.1 _ (hl.1 B hB)
    simp only [s3] at this
    exact (K.s3iff f _ _ _).1 this
  · intro p hp
    exact nC_sortP K (f := f) (hE.2 _ (hl.2 p hp))

/-! ### pairs -/

theorem sortP_lt {a b : ℕ} (h : a ≠ b) : (sortP a b).1 < (sortP a b).2 := by
  unfold sortP; split_ifs <;> simp <;> omega

theorem sortP_of_lt {a b : ℕ} (h : a < b) : sortP a b = (a, b) := by
  unfold sortP; simp; omega

theorem sortP_comm (a b : ℕ) : sortP a b = sortP b a := by
  unfold sortP; split_ifs <;> simp <;> omega

def hP (f : ℕ → ℕ) (p : ℕ × ℕ) : ℕ × ℕ := sortP (f p.1) (f p.2)

theorem hP_sortP {f : ℕ → ℕ} {a b : ℕ} : hP f (sortP a b) = sortP (f a) (f b) := by
  rcases sortP_cases a b with e | e <;> rw [hP, e]
  exact sortP_comm _ _

theorem hP_mem {K : Config} {f g} (hp : IsPerm f g) {S L} (hE : Emb K f S L)
    {p : ℕ × ℕ} (hpL : p ∈ L) (hv : p.1 < p.2 ∧ p.2 < 13) : hP f p ∈ uncov K.C := by
  have hne : f p.1 ≠ f p.2 := fun e => by have := hp.inj (by omega) hv.2 e; omega
  simp only [uncov, pairs13, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  refine ⟨⟨⟨?_, ?_⟩, sortP_lt hne⟩, ?_⟩
  · rcases sortP_cases (f p.1) (f p.2) with e | e <;> simp only [hP, e] <;>
      exact hp.flt _ (by omega)
  · rcases sortP_cases (f p.1) (f p.2) with e | e <;> simp only [hP, e] <;>
      exact hp.flt _ (by omega)
  · rintro ⟨c, hc⟩
    rcases sortP_cases (f p.1) (f p.2) with e | e <;> simp only [hP, e] at hc
    · exact hE.2 p hpL c hc
    · exact hE.2 p hpL c (K.sw1 _ _ _ hc)

theorem hP_inj {f g} (hp : IsPerm f g) {p q : ℕ × ℕ} (hpv : p.1 < p.2 ∧ p.2 < 13)
    (hqv : q.1 < q.2 ∧ q.2 < 13) (h : hP f p = hP f q) : p = q := by
  have i1 := hp.inj (a := p.1) (b := q.1) (by omega) (by omega)
  have i2 := hp.inj (a := p.2) (b := q.2) (by omega) (by omega)
  have i3 := hp.inj (a := p.1) (b := q.2) (by omega) (by omega)
  have i4 := hp.inj (a := p.2) (b := q.1) (by omega) (by omega)
  have i5 := hp.inj (a := p.1) (b := p.2) (by omega) (by omega)
  simp only [hP, sortP] at h
  obtain ⟨p1, p2⟩ := p; obtain ⟨q1, q2⟩ := q
  simp only at *
  split_ifs at h <;> simp only [Prod.mk.injEq] at h <;> ext <;> simp only <;> omega

theorem mem_allP {p : ℕ × ℕ} (h1 : p.1 < p.2) (h2 : p.2 < 13) : p ∈ allP := by
  obtain ⟨a, b⟩ := p
  simp only at h1 h2
  simp only [allP, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_filter,
    decide_eq_true_eq]
  exact ⟨a, by omega, b, ⟨by omega, h1⟩, rfl⟩

def ValidL (L : List (ℕ × ℕ)) : Prop := ∀ p ∈ L, p.1 < p.2 ∧ p.2 < 13

/-- leave phase: some child embeds. -/
theorem leave_step {K : Config} {f g} (hp : IsPerm f g) {S L} (hE : Emb K f S L) (hL : ValidL L)
    (hlen : L.length < 6) : ∃ p ∈ allP, L.contains p = false ∧ Emb K f S (L ++ [p]) := by
  have hsub : (L.map (hP f)).toFinset ⊆ uncov K.C := by
    intro u hu
    simp only [List.mem_toFinset, List.mem_map] at hu
    obtain ⟨p, hpL, rfl⟩ := hu
    exact hP_mem hp hE hpL (hL p hpL)
  have hcard : (L.map (hP f)).toFinset.card < (uncov K.C).card := by
    rw [K.six]
    calc _ ≤ (L.map (hP f)).length := List.toFinset_card_le _
      _ < 6 := by simpa using hlen
  obtain ⟨u, huU, hu⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  simp only [uncov, pairs13, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at huU
  obtain ⟨⟨⟨hu1, hu2⟩, hu12⟩, hunc⟩ := huU
  have hg1 := hp.glt _ hu1
  have hg2 := hp.glt _ hu2
  have hne : g u.1 ≠ g u.2 := fun e => by
    have := congrArg f e; rw [hp.fg _ hu1, hp.fg _ hu2] at this; omega
  have hpu : hP f (sortP (g u.1) (g u.2)) = u := by
    rw [hP_sortP, hp.fg _ hu1, hp.fg _ hu2, sortP_of_lt hu12]
  refine ⟨sortP (g u.1) (g u.2), ?_, ?_, ?_⟩
  · apply mem_allP (sortP_lt hne)
    rcases sortP_cases (g u.1) (g u.2) with e | e <;> rw [e] <;> assumption
  · rw [Bool.eq_false_iff]
    intro hc
    apply hu
    simp only [List.mem_toFinset, List.mem_map]
    exact ⟨_, contains_iff.1 hc, hpu⟩
  · refine ⟨hE.1, ?_⟩
    intro q hq
    simp only [List.mem_append, List.mem_singleton] at hq
    rcases hq with hq | rfl
    · exact hE.2 q hq
    · intro c hc
      rcases sortP_cases (g u.1) (g u.2) with e | e <;> rw [e] at hc <;> simp only at hc <;>
        rw [hp.fg _ hu1, hp.fg _ hu2] at hc
      · exact hunc ⟨c, hc⟩
      · exact hunc ⟨c, K.sw1 _ _ _ hc⟩

theorem nodupB_iff {L : List (ℕ × ℕ)} (h : nodupB L = true) : L.Nodup := by
  induction L with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    simp only [nodupB, Bool.and_eq_true, Bool.not_eq_true'] at h
    refine List.nodup_cons.2 ⟨fun hm => ?_, ih h.2⟩
    have := h.1; rw [Bool.eq_false_iff] at this; exact this (contains_iff.2 hm)

/-- block phase: every uncovered pair is in the leave. -/
theorem closedL {K : Config} {f g} (hp : IsPerm f g) {S L} (hE : Emb K f S L) (hL : ValidL L)
    (hnd : L.Nodup) (hlen : 6 ≤ L.length) {a b : ℕ} (ha : a < 13) (hb : b < 13) (hab : a ≠ b)
    (hn : ∀ c, ¬ K.C (f a) (f b) c) : sortP a b ∈ L := by
  have hsub : (L.map (hP f)).toFinset ⊆ uncov K.C := by
    intro u hu
    simp only [List.mem_toFinset, List.mem_map] at hu
    obtain ⟨p, hpL, rfl⟩ := hu
    exact hP_mem hp hE hpL (hL p hpL)
  have hcard : (uncov K.C).card ≤ (L.map (hP f)).toFinset.card := by
    rw [K.six, List.toFinset_card_of_nodup]
    · simpa using hlen
    · exact List.Nodup.map_on (fun p hp' q hq e => hP_inj hp (hL p hp') (hL q hq) e) hnd
  have heq := Finset.eq_of_subset_of_card_le hsub hcard
  have hne : f a ≠ f b := fun e => hab (hp.inj ha hb e)
  have hu : sortP (f a) (f b) ∈ uncov K.C := by
    simp only [uncov, pairs13, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    refine ⟨⟨⟨?_, ?_⟩, sortP_lt hne⟩, ?_⟩
    · rcases sortP_cases (f a) (f b) with e | e <;> rw [e] <;> first | exact hp.flt _ ha | exact hp.flt _ hb
    · rcases sortP_cases (f a) (f b) with e | e <;> rw [e] <;> first | exact hp.flt _ ha | exact hp.flt _ hb
    · rintro ⟨c, hc⟩
      rcases sortP_cases (f a) (f b) with e | e <;> rw [e] at hc
      · exact hn c hc
      · exact hn c (K.sw1 _ _ _ hc)
  rw [← heq] at hu
  simp only [List.mem_toFinset, List.mem_map] at hu
  obtain ⟨p, hpL, hpe⟩ := hu
  have hv : (sortP a b).1 < (sortP a b).2 ∧ (sortP a b).2 < 13 := by
    refine ⟨sortP_lt hab, ?_⟩
    rcases sortP_cases a b with e | e <;> rw [e] <;> assumption
  rw [← hP_sortP] at hpe
  rw [← hP_inj hp (hL p hpL) hv hpe]
  exact hpL

/-! ### row expansion -/

theorem rowexp_step {K : Config} {f g} (hp : IsPerm f g) {L} (hL : ValidL L) (hnd : L.Nodup)
    (hlen : 6 ≤ L.length) (v : ℕ) :
    ∀ n S, Emb K f S L → In13 S → (rowexp n S L v).2 = true →
      ∃ S' ∈ (rowexp n S L v).1, Emb K f S' L := by
  intro n
  induction n with
  | zero => intro S _ _ h; simp [rowexp] at h
  | succ n ih =>
    intro S hE hS h
    cases hx : (List.range 13).find? (fun x => und S L v x) with
    | none => simp only [rowexp, hx] at h ⊢; exact ⟨S, List.mem_singleton_self _, hE⟩
    | some x =>
      simp only [rowexp, hx, List.all_map, List.all_eq_true, List.mem_filter, Function.comp] at h ⊢
      have hux := List.find?_some hx
      simp only [und, Bool.and_eq_true, bne_iff_ne, ne_eq, decide_eq_true_eq, Bool.not_eq_true',
        Bool.eq_false_iff, contains_iff] at hux
      obtain ⟨⟨⟨⟨hvx, hv⟩, hx13⟩, hcovx⟩, hLx⟩ := hux
      -- (v,x) is covered in the configuration
      have hw : ∃ w, K.C (f v) (f x) w := by
        by_contra hn
        push Not at hn
        exact hLx (closedL hp hE hL hnd hlen hv hx13 hvx hn)
      obtain ⟨w, hw⟩ := hw
      have hr := K.rng _ _ _ hw
      set c := g w with hcdef
      have hfc : f c = w := hp.fg _ hr.2.2.1
      have hc13 : c < 13 := hp.glt _ hr.2.2.1
      rw [← hfc] at hw
      have hcv : c ≠ v := fun e => by rw [e] at hfc; exact hr.2.2.2.2.1 hfc
      have hcx : c ≠ x := fun e => by rw [e] at hfc; exact hr.2.2.2.2.2 hfc
      have hvc : K.C (f v) (f c) (f x) := K.sw2 _ _ _ hw
      have hxc : K.C (f x) (f c) (f v) := K.sw2 _ _ _ (K.sw1 _ _ _ hw)
      have hund1 : und S L v c = true := by
        simp only [und, Bool.and_eq_true, bne_iff_ne, ne_eq, decide_eq_true_eq, Bool.not_eq_true',
          Bool.eq_false_iff, contains_iff]
        refine ⟨⟨⟨⟨fun e => hcv e.symm, hv⟩, hc13⟩, fun hc => ?_⟩, fun hm => ?_⟩
        · obtain ⟨t, ht, h1, _, h3⟩ := cov_lin hp hE hS hc (fun e => hcv e.symm) hx13 hvc
          exact hcovx (covS_of ht h1 h3)
        · exact nC_sortP K (hE.2 _ hm) _ hvc
      have hund2 : und S L x c = true := by
        simp only [und, Bool.and_eq_true, bne_iff_ne, ne_eq, decide_eq_true_eq, Bool.not_eq_true',
          Bool.eq_false_iff, contains_iff]
        refine ⟨⟨⟨⟨fun e => hcx e.symm, hx13⟩, hc13⟩, fun hc => ?_⟩, fun hm => ?_⟩
        · obtain ⟨t, ht, h1, _, h3⟩ := cov_lin hp hE hS hc (fun e => hcx e.symm) hv hxc
          exact hcovx (covS_of ht h3 h1)
        · exact nC_sortP K (hE.2 _ hm) _ hxc
      have hcm : c ∈ List.range 13 := List.mem_range.2 hc13
      have hok := h c ⟨hcm, by simp [hcv, hcx, hund1, hund2]⟩
      have hE' : Emb K f (S ++ [sort3 v x c]) L := by
        refine ⟨?_, hE.2⟩
        intro t ht
        simp only [List.mem_append, List.mem_singleton] at ht
        rcases ht with ht | rfl
        · exact hE.1 t ht
        · exact (K.s3iff f v x c).2 hw
      have hS' : In13 (S ++ [sort3 v x c]) := by
        intro t ht
        simp only [List.mem_append, List.mem_singleton] at ht
        rcases ht with ht | rfl
        · exact hS t ht
        · rcases sort3_cases v x c with e | e | e | e | e | e <;> rw [e] <;> simp <;> omega
      obtain ⟨S', hS'm, hE''⟩ := ih _ hE' hS' hok
      refine ⟨S', ?_, hE''⟩
      simp only [List.mem_flatMap, List.mem_map, List.mem_filter]
      exact ⟨_, ⟨c, ⟨hcm, by simp [hcv, hcx, hund1, hund2]⟩, rfl⟩, hS'm⟩

theorem validL_sound {L : List (ℕ × ℕ)} (h : validL L = true) : ValidL L ∧ L.Nodup := by
  simp only [validL, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, nodupB_iff h.2⟩

theorem children_step {K : Config} {f g} (hp : IsPerm f g) {S L} (hE : Emb K f S L)
    (hS : validS S = true) (hL : validL L = true) (hok : (children S L).2 = true) :
    ∃ x ∈ (children S L).1, Emb K f x.1 x.2 := by
  obtain ⟨hL1, hnd⟩ := validL_sound hL
  unfold children at hok ⊢
  split_ifs at hok ⊢ with hlen
  · obtain ⟨p, hpA, hpL, hE'⟩ := leave_step hp hE hL1 hlen
    exact ⟨(S, L ++ [p]), List.mem_map.2 ⟨p, List.mem_filter.2 ⟨hpA, by rw [hpL]; rfl⟩, rfl⟩, hE'⟩
  · obtain ⟨S', hS', hE'⟩ := rowexp_step hp hL1 hnd (by omega) (pickV S L) 13 S hE
      (validS_in13 hS) hok
    exact ⟨(S', L), List.mem_map.2 ⟨S', hS', rfl⟩, hE'⟩

theorem mem_zip_left {α β : Type} : ∀ {l1 : List α} {l2 : List β} {x : α}, x ∈ l1 →
    l1.length = l2.length → ∃ y, (x, y) ∈ l1.zip l2
  | [], _, _, h, _ => by simp at h
  | _ :: _, [], _, _, hl => by simp at hl
  | a :: l1, b :: l2, x, h, hl => by
    rcases List.mem_cons.1 h with rfl | h
    · exact ⟨b, by simp⟩
    · obtain ⟨y, hy⟩ := mem_zip_left h (by simpa using hl)
      exact ⟨y, by simp [hy]⟩

theorem search_good (census : ℕ → List (ℕ × ℕ × ℕ)) (ncen N : ℕ) (T : BT)
    (hall : ∀ j < N, nodeOK census ncen N T j = true) :
    ∀ j < N, Good census ncen (T.get j).S (T.get j).L := by
  suffices H : ∀ m, ∀ j, N - j = m → j < N → Good census ncen (T.get j).S (T.get j).L from
    fun j hj => H _ j rfl hj
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro j hm hj
    have hn := hall j hj
    unfold nodeOK at hn
    generalize hT : T.get j = n at hn ⊢
    obtain ⟨S, L, c⟩ := n
    simp only [Bool.and_eq_true] at hn
    obtain ⟨⟨hS, hL⟩, hc⟩ := hn
    cases c with
    | leaf i σ =>
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact leaf_good hc.1 hS hc.2
    | inner links =>
      simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true, decide_eq_true_eq] at hc
      obtain ⟨⟨hok, hlen⟩, hz⟩ := hc
      intro K f g hp hE
      obtain ⟨x, hx, hEx⟩ := children_step hp hE hS hL hok
      obtain ⟨y, hxy⟩ := mem_zip_left hx hlen
      obtain ⟨⟨⟨hjt, htN⟩, hπ⟩, hlk⟩ := hz _ hxy
      simp only at hjt htN hπ hlk
      exact ih (N - y.1) (by omega) y.1 rfl htN K _ _ (hp.comp (permOK_sound hπ))
        (link_emb hlk hEx)

/-- Completeness of the classification, given a checked search tree whose root is empty. -/
theorem classify (census : ℕ → List (ℕ × ℕ × ℕ)) (ncen N : ℕ) (T : BT)
    (hall : ∀ j < N, nodeOK census ncen N T j = true) (h0 : 0 < N)
    (hroot : (T.get 0).S = [] ∧ (T.get 0).L = []) (K : Config) : Concl census ncen K := by
  have := search_good census ncen N T hall 0 h0
  rw [hroot.1, hroot.2] at this
  exact this K _ _ IsPerm.id ⟨by simp, by simp⟩

end TL
