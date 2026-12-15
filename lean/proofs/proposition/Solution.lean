-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Derangements.TerminalDifference

open D5.S3.Combinatorics.Derangements.TerminalDifference (D T result)

private theorem a378495Derangements_eq_D (n : ℕ) :
    a378495Derangements n = D n := by
  classical
  ext p
  simp only [a378495Derangements, D, Finset.mem_filter, Finset.mem_univ, true_and]

private theorem a378495NoCycleCount_eq_T (n k : ℕ) :
    a378495NoCycleCount n k = T n k := by
  classical
  unfold a378495NoCycleCount T
  refine congrArg Finset.card ?_
  ext p
  simp only [Finset.mem_filter, a378495Derangements_eq_D n]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [a378495NoCycleCount_eq_T n (n - 2), a378495NoCycleCount_eq_T n n]
  exact result n hn
