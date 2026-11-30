import Mathlib.Tactic

namespace ParityCycle

/-- There are 2k + 2 equations on a cycle. Each row contains its two endpoint
variables and one additional shared variable z. Only the wraparound row is odd. -/
def row (k : ℕ) (x : ℕ → Bool) (z : Bool) (i : ℕ) : Prop :=
  if i = 2*k + 1 then x 0 = !(xor (x i) z) else x (i + 1) = xor (x i) z

theorem inconsistent (k : ℕ) : ¬ ∃ x z, ∀ i < 2*k + 2, row k x z i := by
  rintro ⟨x, z, h⟩
  have step (i : ℕ) (hi : i < 2*k + 1) : x (i+1) = xor (x i) z := by
    simpa [row, Nat.ne_of_lt hi] using h i (by omega)
  have evenIndex (j : ℕ) (hj : j ≤ k) : x (2*j) = x 0 := by
    induction j with
    | zero => simp
    | succ j ih =>
      have first := step (2*j) (by omega)
      have second := step (2*j+1) (by omega)
      rw [first] at second
      rw [show 2*(j+1) = 2*j+1+1 by omega, second, ih (by omega)]
      cases x 0 <;> cases z <;> decide
  have last := step (2*k) (by omega)
  rw [evenIndex k le_rfl] at last
  have wrap : x 0 = !(xor (x (2*k+1)) z) := by
    simpa [row] using h (2*k+1) (by omega)
  rw [last] at wrap
  have impossible : ∀ a b : Bool, a ≠ !(xor (xor a b) b) := by decide
  exact impossible _ _ wrap

/-- Omitting any one row admits an assignment. The shared variable can be false. -/
theorem omit_row (k j : ℕ) (hj : j < 2*k + 2) :
    ∃ x, ∀ i < 2*k + 2, i ≠ j → row k x false i := by
  refine ⟨fun t => decide (j < t), ?_⟩
  intro i hi hij
  by_cases hlast : i = 2*k + 1
  · have hjlt : j < i := by omega
    simp [row, hlast, hlast ▸ hjlt]
  · have stable : (j < i + 1) ↔ (j < i) := by omega
    simp [row, hlast, stable]

/-- The four wrong-parity triples are the forbidden masks of the four CNF clauses. -/
def clauses (b a c z : Bool) : Prop :=
  ∀ u v w : Bool, xor (xor u v) w ≠ b → (a, c, z) ≠ (u, v, w)

theorem clauses_iff (b a c z : Bool) : clauses b a c z ↔ xor (xor a c) z = b := by
  unfold clauses
  cases b <;> cases a <;> cases c <;> cases z <;> decide

def nextVertex (k i : ℕ) := if i = 2*k + 1 then 0 else i+1

theorem row_as_clauses (k i : ℕ) (x : ℕ → Bool) (z : Bool) :
    row k x z i ↔
      clauses (decide (i = 2*k + 1)) (x i) (x (nextVertex k i)) z := by
  rw [clauses_iff]
  by_cases h : i = 2*k+1
  · simp only [row, nextVertex, h, ite_true, decide_true]
    cases x 0 <;> cases x (2*k+1) <;> cases z <;> decide
  · simp only [row, nextVertex, h, ite_false, decide_false]
    cases x i <;> cases x (i+1) <;> cases z <;> decide

/-- Flipping all vertices by c and every odd vertex by z preserves each
row parity when the shared variable is changed from false to z. -/
private def recolor (z odd c value : Bool) := xor (xor value (z && odd)) c

private theorem recolor_parity : ∀ a b z odd c : Bool,
    xor (xor (recolor z odd c a) (recolor z (!odd) c b)) z = xor a b := by decide

private def oddVertex (i : ℕ) : Bool := decide (i % 2 = 1)

private theorem next_odd (k i : ℕ) :
    oddVertex (nextVertex k i) = !(oddVertex i) := by
  unfold nextVertex oddVertex
  split_ifs with h
  · subst i
    simp
  · by_cases ho : i % 2 = 1
    · have hn : (i+1) % 2 ≠ 1 := by omega
      simp [ho, hn]
    · have hn : (i+1) % 2 = 1 := by omega
      simp [ho, hn]

/-- Deleting any individual clause yields a satisfying assignment for all the
other clauses. Here (a,b,z) is the single forbidden tuple of the deleted clause. -/
theorem omit_clause (k j : ℕ) (hj : j < 2*k+2) (a b z : Bool)
    (wrong : xor (xor a b) z ≠ decide (j = 2*k+1)) :
    ∃ x : ℕ → Bool, x j = a ∧ x (nextVertex k j) = b ∧
      ∀ i < 2*k+2, i ≠ j → row k x z i := by
  obtain ⟨w, rest⟩ := omit_row k j hj
  let c := xor (xor (w j) (z && oddVertex j)) a
  let x := fun t => recolor z (oddVertex t) c (w t)
  have at_j : x j = a := by
    have ident : ∀ a h : Bool, xor h (xor h a) = a := by decide
    exact ident _ _
  have other (i : ℕ) (hi : i < 2*k+2) (hne : i ≠ j) : row k x z i := by
    have p := (clauses_iff ..).mp ((row_as_clauses ..).mp (rest i hi hne))
    apply (row_as_clauses ..).mpr
    apply (clauses_iff ..).mpr
    dsimp only [x]
    rw [next_odd, recolor_parity]
    simpa using p
  have bad : ¬ row k x z j := by
    intro full
    apply inconsistent k
    refine ⟨x, z, fun i hi => ?_⟩
    by_cases e : i = j
    · simpa [e] using full
    · exact other i hi e
  have p : xor (xor a (x (nextVertex k j))) z ≠ decide (j = 2*k+1) := by
    rw [← at_j]
    exact fun eq => bad ((row_as_clauses ..).mpr ((clauses_iff ..).mpr eq))
  have unique : ∀ u v a z s : Bool,
      xor (xor a u) z ≠ s → xor (xor a v) z ≠ s → u = v := by decide
  exact ⟨x, at_j, unique _ _ _ _ _ p wrong, other⟩

/-- In the CNF, clause (i,u,v,t) forbids that tuple at row i. An assignment
can falsify any chosen clause while satisfying every other clause. -/
theorem single_clause_deletion (k j : ℕ) (hj : j < 2*k+2) (a b z : Bool)
    (wrong : xor (xor a b) z ≠ decide (j = 2*k+1)) :
    ∃ x : ℕ → Bool, ∀ i < 2*k+2, ∀ u v t : Bool,
      xor (xor u v) t ≠ decide (i = 2*k+1) →
      ((x i, x (nextVertex k i), z) = (u,v,t) ↔ (i,u,v,t) = (j,a,b,z)) := by
  obtain ⟨x, ha, hb, other⟩ := omit_clause k j hj a b z wrong
  refine ⟨x, ?_⟩
  intro i hi u v t invalid
  by_cases e : i = j
  · subst i
    simp [ha, hb, eq_comm]
  · have allowed := (row_as_clauses k i x z).mp (other i hi e)
    exact iff_of_false (allowed u v t invalid) (fun h => e (congrArg Prod.fst h))

#print axioms inconsistent
#print axioms omit_row
#print axioms row_as_clauses
#print axioms omit_clause
#print axioms single_clause_deletion

end ParityCycle
