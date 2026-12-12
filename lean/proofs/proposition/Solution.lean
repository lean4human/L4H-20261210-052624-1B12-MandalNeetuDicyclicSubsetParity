-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.SubsetProducts.DicyclicSubsetParityRefutation

private theorem dicyclicQ63FilterClassical {α : Type*} (s : Finset α) (p : α → Prop)
    (d : DecidablePred p) :
    @Finset.filter α p d s =
      @Finset.filter α p (fun a => Classical.propDecidable (p a)) s := by
  have h : d = (fun a => Classical.propDecidable (p a)) :=
    funext fun _ => Subsingleton.elim _ _
  rw [h]

open D5.S3.FiniteGroups.SubsetProducts.DicyclicSubsetParityRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  first
  | exact result
  | simpa only [wishpool_target_prop, claim,
      dicyclicQ63SumDominantCount, sumDominantCount,
      dicyclicQ63DifferenceDominantCount, differenceDominantCount,
      dicyclicQ63BalancedCount, balancedCount,
      dicyclicQ63ProductSet, productSet,
      dicyclicQ63RightQuotientSet, rightQuotientSet,
      dicyclicQ63FilterClassical] using result
