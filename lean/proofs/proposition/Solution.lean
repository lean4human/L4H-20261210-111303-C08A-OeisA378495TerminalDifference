-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Derangements.TerminalDifference

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [a378495NoCycleCount, a378495Derangements,
    D5.S3.Combinatorics.Derangements.TerminalDifference.T,
    D5.S3.Combinatorics.Derangements.TerminalDifference.D] using
    D5.S3.Combinatorics.Derangements.TerminalDifference.result n hn
