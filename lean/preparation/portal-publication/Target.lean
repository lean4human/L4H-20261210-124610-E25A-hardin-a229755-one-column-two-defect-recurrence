import Mathlib

open scoped BigOperators

/-- First row index of a vertical bond in a one-column array. -/
def HardinA229755.lowerRow {n : ℕ} (i : Fin (n - 1)) : Fin n :=
  ⟨i.val, by omega⟩

/-- Second row index of the same bond. -/
def HardinA229755.nextRow {n : ℕ} (i : Fin (n - 1)) : Fin n :=
  ⟨i.val + 1, by omega⟩

def HardinA229755.defects {n : ℕ} (f : Fin n × Fin 1 → Fin 4) : ℕ :=
  ∑ i : Fin (n - 1), if f (HardinA229755.lowerRow i, 0) =
    f (HardinA229755.nextRow i, 0) then 1 else 0

/-- Every smaller color must already have appeared when a color is used. -/
def HardinA229755.canonical {n : ℕ} (f : Fin n × Fin 1 → Fin 4) : Prop :=
  let word : Fin (n * 1) → Fin 4 := fun i => f (finProdFinEquiv.symm i)
  ∀ i b, b < word i → ∃ j, j < i ∧ word j = b

noncomputable def HardinA229755.count (n : ℕ) : ℕ :=
  Nat.card {f : Fin n × Fin 1 → Fin 4 //
    HardinA229755.defects f = 2 ∧ HardinA229755.canonical f}

/-- The empirical recurrence for column 1 of OEIS A229755. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 10 ≤ n →
    (HardinA229755.count n : ℤ) =
      12 * HardinA229755.count (n - 1) - 57 * HardinA229755.count (n - 2) +
      136 * HardinA229755.count (n - 3) - 171 * HardinA229755.count (n - 4) +
      108 * HardinA229755.count (n - 5) - 27 * HardinA229755.count (n - 6)
