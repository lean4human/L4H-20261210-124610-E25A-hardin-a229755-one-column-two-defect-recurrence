-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.KingDefects.KingTwoColumnOne

open D5.S3.StatisticalMechanics.Potts.KingDefects

/-- For width one, the vertical summand is the entire king-edge count. -/
private theorem hardinA229755_count_eq (n : ℕ) :
    HardinA229755.count n = KingTwoGrid.T n 1 := by
  unfold HardinA229755.count KingTwoGrid.T
  apply Nat.card_congr
  refine Equiv.subtypeEquivRight ?_
  intro f
  have defects_eq :
      (Finset.univ.filter (fun e : KingGrid.Edge n 1 => KingGrid.mono f e)).card =
        HardinA229755.defects f := by
    rw [Finset.card_eq_sum_ones, Finset.sum_filter, KingGrid.sum_edges]
    simp only [Nat.reduceSub, Fin.sum_univ_zero, Fin.sum_univ_one,
      Finset.sum_const_zero, zero_add, add_zero, HardinA229755.defects] <;> rfl
  rw [KingTwoGrid.TwoDefect, defects_eq] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [hardinA229755_count_eq] using KingTwoColumnOne.result n hn
