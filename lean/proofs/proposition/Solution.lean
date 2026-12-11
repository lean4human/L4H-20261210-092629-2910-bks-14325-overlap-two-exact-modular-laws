-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Permutation.BlitvicKammounSteingrimsson14325Core

open D5.S3.Combinatorics.Permutation

theorem wishpool_solution : wishpool_target_prop := by
  intro j hj
  have count_eq :
      BKS14325WholeEvent.count j =
        PackingMaximumRefutation.count BlitvicKammounSteingrimsson14325Core.pattern 2 j := rfl
  rw [count_eq]
  exact ⟨BlitvicKammounSteingrimsson14325Core.count_mod_ten j hj,
    BlitvicKammounSteingrimsson14325Core.count_mod_four_iff j hj⟩
