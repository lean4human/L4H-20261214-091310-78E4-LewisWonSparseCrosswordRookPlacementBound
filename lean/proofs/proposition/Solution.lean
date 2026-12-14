-- trureturing-ref: e8bd6db8a211dcdeabcfcf3273bb7386c014808d
import Target
import D5.S3.Combinatorics.CrosswordGrid.LewisWonConjecture24

open D5.S3.Combinatorics.CrosswordGrid.LewisWonConjecture24 (result)

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, ?_⟩
  · intro K hSparse
    exact (result.2.2.1 K hSparse).1
  · obtain ⟨K, G, _, hSparse, _, hBlackCount, hRatio⟩ := result.2.2.2.2
    exact ⟨K, G, hSparse, hBlackCount, hRatio⟩
