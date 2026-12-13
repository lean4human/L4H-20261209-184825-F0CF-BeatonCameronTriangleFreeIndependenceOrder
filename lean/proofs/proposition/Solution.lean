-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.Polynomials.BeatonCameron

open D5.S3.Combinatorics.Graph.Polynomials.IndependencePolynomialRoots (independenceEval)
open D5.S3.StatisticalMechanics.HardCore.IndependentPartitionDeletion (partition configurations)

private theorem beatonCameronIndependenceEval_eq {V : Type*}
    (G : SimpleGraph V) (U : Finset V) (x : ℝ) :
    beatonCameronIndependenceEval G U x = independenceEval G U x := by
  unfold beatonCameronIndependenceEval independenceEval partition configurations
  apply Finset.sum_congr
  · apply Finset.ext
    intro S
    simp only [Finset.mem_filter]
  · intro S _
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro V inst G hG hTriangleFree
  simpa only [beatonCameronIndependenceEval_eq] using
    D5.S3.Combinatorics.Graph.Polynomials.BeatonCameron.beaton_cameron G hG hTriangleFree
