import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-! A sign mask specifies the unique forbidden pattern of a width-three clause.
The scope of each clause is fixed before signs are drawn. -/
namespace SignedClauses

abbrev Assignment (n : ℕ) := Fin n → Bool
abbrev Triple := Bool × Bool × Bool
abbrev Masks (m : ℕ) := Fin m → Triple
abbrev Pattern (n m : ℕ) := Assignment n → Masks m

def compatible {m : ℕ} (v : Masks m) : Finset (Masks m) :=
  Fintype.piFinset fun j => Finset.univ.erase (v j)

theorem mem_compatible {m : ℕ} (w v : Masks m) :
    w ∈ compatible v ↔ ∀ j, w j ≠ v j := by simp [compatible, Fintype.mem_piFinset]

theorem compatible_card {m : ℕ} (v : Masks m) : (compatible v).card = 7 ^ m := by
  simp [compatible, Finset.card_erase_of_mem]

def satWords {n m : ℕ} (pattern : Pattern n m) : Finset (Masks m) :=
  Finset.univ.biUnion fun a => compatible (pattern a)

theorem mem_satWords {n m : ℕ} (w : Masks m) (pattern : Pattern n m) :
    w ∈ satWords pattern ↔ ∃ a, ∀ j, w j ≠ pattern a j := by
  simp [satWords, mem_compatible]

theorem count_sat {n m : ℕ} (pattern : Pattern n m) :
    (satWords pattern).card ≤ 2 ^ n * 7 ^ m := by
  simpa [satWords] using Finset.card_biUnion_le_card_mul
    (Finset.univ : Finset (Assignment n)) (fun a => compatible (pattern a)) (7 ^ m)
    (fun a _ => (compatible_card (pattern a)).le)

/-- On eight variables, 42 scopes already have an unsatisfiable signing. -/
theorem unsat_signing_42 (pattern : Pattern 8 42) :
    ∃ w : Masks 42, ¬ ∃ a, ∀ j, w j ≠ pattern a j := by
  by_contra! h
  have hall : satWords pattern = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro w
    exact (mem_satWords w pattern).2 (h w)
  have hb := count_sat pattern
  rw [hall] at hb
  have hcard : (Finset.univ : Finset (Masks 42)).card = 8 ^ 42 := by simp [Masks, Triple]
  rw [hcard] at hb
  exact (by decide : ¬ ((8 : ℕ) ^ 42 ≤ 2 ^ 8 * 7 ^ 42)) hb

/-- A largest one of the eight response classes removes at least one eighth
of the surviving assignments, rounded up. -/
private theorem choose_mask {α : Type*} (s : Finset α) (f : α → Triple) :
    ∃ b, (s.filter (fun a => f a ≠ b)).card ≤ 7*s.card / 8 := by
  by_cases empty : s.card = 0
  · refine ⟨(false,false,false), ?_⟩
    simp [Finset.card_eq_zero.mp empty]
  have enough : (Finset.univ : Finset Triple).card * ((s.card-1)/8) < s.card := by
    have eight : (Finset.univ : Finset Triple).card = 8 := by decide
    rw [eight]
    omega
  obtain ⟨b, _, many⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (fun a (_ : a ∈ s) => Finset.mem_univ (f a)) enough
  have partition := s.card_filter_add_card_filter_not (fun a => f a = b)
  refine ⟨b, ?_⟩
  change (s.filter fun a => ¬f a = b).card ≤ 7*s.card / 8
  omega

/-- Number of initial assignments the greedy bound guarantees to cover in k rounds. -/
private def capacity : ℕ → ℕ
  | 0 => 0
  | k+1 => (8 * capacity k + 7) / 7

private theorem cover_by_masks {α : Type*} (k : ℕ) (s : Finset α)
    (p : α → Masks k) (fits : s.card ≤ capacity k) :
    ∃ w : Masks k, ∀ a ∈ s, ∃ j, w j = p a j := by
  induction k generalizing s with
  | zero =>
    have empty : s = ∅ := Finset.card_eq_zero.mp (by simpa [capacity] using fits)
    subst s
    exact ⟨Fin.elim0, by simp⟩
  | succ k ih =>
    obtain ⟨b, hs⟩ := choose_mask s (fun a => p a 0)
    let remaining := s.filter fun a => p a 0 ≠ b
    have fits' : remaining.card ≤ capacity k := by
      change (s.filter fun a => p a 0 ≠ b).card ≤ capacity k
      simp only [capacity] at fits
      omega
    obtain ⟨w, hw⟩ := ih remaining (fun a j => p a j.succ) fits'
    refine ⟨Fin.cons b w, ?_⟩
    intro a ha
    by_cases eq : p a 0 = b
    · exact ⟨0, by simpa using eq.symm⟩
    · obtain ⟨j, hj⟩ := hw a (Finset.mem_filter.mpr ⟨ha, eq⟩)
      exact ⟨j.succ, by simpa using hj⟩

/-- For any 31 prescribed three-bit observations on eight Boolean variables,
one forbidden mask per observation suffices to rule out every assignment. -/
theorem unsat_signing_31 (p : Pattern 8 31) :
    ∃ w : Masks 31, ¬ ∃ a, ∀ j, w j ≠ p a j := by
  have fits : (Finset.univ : Finset (Assignment 8)).card ≤ capacity 31 := by
    simp only [Finset.card_univ, Assignment, Fintype.card_fun, Fintype.card_bool,
      Fintype.card_fin]
    decide
  obtain ⟨w, covers⟩ := cover_by_masks 31 Finset.univ p fits
  refine ⟨w, ?_⟩
  rintro ⟨a, avoids⟩
  obtain ⟨j, hits⟩ := covers a (Finset.mem_univ _)
  exact avoids j hits

/-- Three private values are enough to satisfy an edge gadget whatever its two roots are. -/
structure EdgeMasks where
  bridge : Triple
  internal : Triple
  attachment : Triple

def privateValues (s : EdgeMasks) : Triple :=
  (!s.bridge.2.2, !s.internal.2.1, !s.attachment.2.2)

def edgeOK (u v : Bool) (s : EdgeMasks) (x : Triple) : Prop :=
  (u, v, x.1) ≠ s.bridge ∧ x ≠ s.internal ∧ (u, x.2.1, x.2.2) ≠ s.attachment

theorem edge_extends (u v : Bool) (s : EdgeMasks) : edgeOK u v s (privateValues s) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := congrArg (fun t : Triple => t.2.2) h
    simp [privateValues] at this
  · have := congrArg (fun t : Triple => t.2.1) h
    simp [privateValues] at this
  · have := congrArg (fun t : Triple => t.2.2) h
    simp [privateValues] at this

structure Scope (n : ℕ) where
  x : Fin n
  y : Fin n
  z : Fin n

def readScope {n : ℕ} (s : Scope n) (a : Assignment n) : Triple :=
  (a s.x, a s.y, a s.z)

def localOK {n m : ℕ} (scopes : Fin m → Scope n) (w : Masks m) (a : Assignment n) : Prop :=
  ∀ j, w j ≠ readScope (scopes j) a

/-- Executable block test. The global control below specializes it to ten variables per block. -/
def blockPass {n m : ℕ} (scopes : Fin m → Scope n) (w : Masks m) : Bool :=
  decide (∃ a : Assignment n, ∀ j, w j ≠ readScope (scopes j) a)

def fullSat {b e : ℕ} (scopes : Fin b → Fin 90 → Scope 10) (edges : Fin e → Fin b × Fin b)
    (w : Fin b → Masks 90) (s : Fin e → EdgeMasks) : Prop :=
  ∃ (a : Fin b → Assignment 10) (x : Fin e → Triple),
    (∀ i, localOK (scopes i) (w i) (a i)) ∧
    ∀ k, edgeOK (a (edges k).1 0) (a (edges k).2 0) (s k) (x k)

theorem blockPass_iff {n m : ℕ} (scopes : Fin m → Scope n) (w : Masks m) :
    blockPass scopes w = true ↔ ∃ a, localOK scopes w a := by
  simp only [blockPass, localOK, decide_eq_true_eq]

theorem fullSat_iff {b e : ℕ} (scopes : Fin b → Fin 90 → Scope 10) (edges : Fin e → Fin b × Fin b)
    (w : Fin b → Masks 90) (s : Fin e → EdgeMasks) :
    fullSat scopes edges w s ↔ ∀ i, blockPass (scopes i) (w i) = true := by
  constructor
  · rintro ⟨a, _, ha, _⟩ i
    exact (blockPass_iff _ _).2 ⟨a i, ha i⟩
  · intro passes
    have good (i : Fin b) : ∃ a, localOK (scopes i) (w i) a := (blockPass_iff _ _).1 (passes i)
    choose a ha using good
    exact ⟨a, fun k => privateValues (s k), ha, fun k => edge_extends _ _ _⟩

theorem unsat_iff_bad_block {b e : ℕ} (scopes : Fin b → Fin 90 → Scope 10)
    (edges : Fin e → Fin b × Fin b) (w : Fin b → Masks 90) (s : Fin e → EdgeMasks) :
    ¬ fullSat scopes edges w s ↔ ∃ i, blockPass (scopes i) (w i) = false := by
  simp [fullSat_iff]

/-- For 6n clauses the first-moment upper bound is strictly below the sign space for n>0. -/
theorem density_six {n : ℕ} (hn : 0 < n) : 2 ^ n * 7 ^ (6*n) < 8 ^ (6*n) := by
  rw [pow_mul, pow_mul, ← mul_pow]
  apply Nat.pow_lt_pow_left (by decide) hn.ne'

/-- A distinct representative variable per clause gives a satisfying assignment for every sign mask. -/
theorem matched_clauses_sat {I V : Type*} (scope : I → Fin 3 → V) (pick : I → Fin 3)
    (hinj : Function.Injective (fun i => scope i (pick i))) (forbidden : I → Fin 3 → Bool) :
    ∃ a : V → Bool, ∀ i, ∃ j, a (scope i j) ≠ forbidden i j := by
  classical
  let value := fun i => !(forbidden i (pick i))
  refine ⟨Function.extend (fun i => scope i (pick i)) value (fun _ => false), fun i => ?_⟩
  refine ⟨pick i, ?_⟩
  rw [hinj.extend_apply]
  simp [value]

/-- Knowing the signs on a set forces UNSAT exactly when those clauses already form a contradiction. -/
theorem sign_transcript_iff {n m : ℕ} (p : Pattern n m) (w : Masks m) (seen : Finset (Fin m)) :
    (∀ v : Masks m, (∀ i ∈ seen, v i = w i) → ¬ ∃ a, ∀ i, v i ≠ p a i) ↔
      ¬ ∃ a, ∀ i ∈ seen, w i ≠ p a i := by
  constructor
  · intro forced
    rintro ⟨a, good⟩
    let v : Masks m := fun i => if i ∈ seen then w i else (!(p a i).1, (p a i).2)
    apply forced v (fun i hi => by simp [v, hi])
    refine ⟨a, fun i => ?_⟩
    by_cases hi : i ∈ seen
    · simpa [v, hi] using good i hi
    · intro h
      have bad := congrArg Prod.fst h
      simp [v, hi] at bad
  · intro failed v agree
    rintro ⟨a, good⟩
    exact failed ⟨a, fun i hi => agree i hi ▸ good i⟩

#print axioms sign_transcript_iff

#print axioms matched_clauses_sat

#print axioms unsat_signing_42
#print axioms unsat_signing_31
#print axioms count_sat
#print axioms edge_extends
#print axioms fullSat_iff
#print axioms unsat_iff_bad_block
#print axioms density_six

end SignedClauses
