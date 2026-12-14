import Mathlib

open Filter Asymptotics
open scoped Nat Topology

/-- A cell of a square crossword grid, indexed by row and column. -/
abbrev LewisWon24Cell (n : ℕ) := Fin n × Fin n

/-- Both cells lie in the same maximal horizontal run of white cells. -/
def lewisWon24SameAcross {n : ℕ} (W : Finset (LewisWon24Cell n))
    (c d : LewisWon24Cell n) : Prop :=
  c.1 = d.1 ∧ ∀ j : Fin n, min c.2 d.2 ≤ j → j ≤ max c.2 d.2 → (c.1, j) ∈ W

/-- Both cells lie in the same maximal vertical run of white cells. -/
def lewisWon24SameDown {n : ℕ} (W : Finset (LewisWon24Cell n))
    (c d : LewisWon24Cell n) : Prop :=
  c.2 = d.2 ∧ ∀ i : Fin n, min c.1 d.1 ≤ i → i ≤ max c.1 d.1 → (i, c.2) ∈ W

/-- A set of white cells meeting each maximal white run exactly once. -/
def lewisWon24IsRookPlacement {n : ℕ} (W R : Finset (LewisWon24Cell n)) : Prop :=
  R ⊆ W ∧
  (∀ c ∈ R, ∀ d ∈ R, c ≠ d → ¬ lewisWon24SameAcross W c d ∧ ¬ lewisWon24SameDown W c d) ∧
  ∀ c ∈ W, (∃ d ∈ R, lewisWon24SameAcross W c d) ∧ (∃ d ∈ R, lewisWon24SameDown W c d)

open Classical in
/-- The number of complete non-attacking rook placements on the grid with white cells `W`. -/
noncomputable def lewisWon24RookCount {n : ℕ} (W : Finset (LewisWon24Cell n)) : ℕ :=
  (W.powerset.filter (fun R => lewisWon24IsRookPlacement W R)).card

/-- The black cells are the complement of the white cells. -/
noncomputable def lewisWon24BlackCount {n : ℕ} (W : Finset (LewisWon24Cell n)) : ℕ :=
  Wᶜ.card

/-- The conjectured upper bound as a real number. -/
noncomputable def lewisWon24Bound (n k : ℕ) : ℝ :=
  ((n : ℝ) / 2) ^ (4 * k) * (n - 3 * k)!

/-- Lewis–Won Conjecture 2.4, eventual uniform upper bound and asymptotic attainment. -/
def wishpool_target_prop : Prop :=
  (∀ K : ℕ → ℕ, (fun n => (K n : ℝ)) =o[atTop] (fun n => (n : ℝ)) →
    ∀ᶠ n in atTop, ∀ W : Finset (LewisWon24Cell n), lewisWon24BlackCount W = K n →
      (lewisWon24RookCount W : ℝ) ≤ lewisWon24Bound n (K n)) ∧
  (∃ (K : ℕ → ℕ) (G : (n : ℕ) → Finset (LewisWon24Cell n)),
    (fun n => (K n : ℝ)) =o[atTop] (fun n => (n : ℝ)) ∧
    (∀ n, lewisWon24BlackCount (G n) = K n) ∧
    Tendsto (fun n => (lewisWon24RookCount (G n) : ℝ) / lewisWon24Bound n (K n)) atTop (𝓝 1))
