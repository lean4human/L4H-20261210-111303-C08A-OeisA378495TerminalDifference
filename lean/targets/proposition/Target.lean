import Mathlib

open Equiv

/-- The permutations of the labels in Fin n with no fixed point. -/
noncomputable def a378495Derangements (n : ℕ) : Finset (Perm (Fin n)) := by
  classical
  exact Finset.univ.filter (fun p => p ∈ derangements (Fin n))

/-- The count of derangements with no cycle of length k. -/
noncomputable def a378495NoCycleCount (n k : ℕ) : ℕ := by
  classical
  exact
    ((a378495Derangements n).filter
      fun p => ∀ c ∈ p.cycleFactorsFinset, c.support.card ≠ k).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    (a378495NoCycleCount n (n - 2) : ℚ) - (a378495NoCycleCount n n : ℚ) =
      ((n - 3).factorial : ℚ) * ((n - 4 : ℕ) : ℚ) * ((n - 1 : ℕ) : ℚ) / 2
