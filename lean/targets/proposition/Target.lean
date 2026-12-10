import Mathlib

open Finset SimpleGraph
open scoped BigOperators Classical

/-- The independence polynomial evaluated by summing one monomial per independent set. -/
noncomputable def beatonCameronIndependenceEval {V : Type*}
    (G : SimpleGraph V) (U : Finset V) (x : ℝ) : ℝ :=
  ∑ S ∈ U.powerset.filter (fun S => G.IsIndepSet (S : Set V)), Finset.prod S (fun _v => x)

/-- Beaton–Cameron Conjecture 5.5, arXiv:2006.05511v2, §5, p. 23. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.Connected → G.CliqueFree 3 →
    let n := Fintype.card V
    let B := completeBipartiteGraph (Fin (n / 2)) (Fin ((n + 1) / 2))
    (∃ rG, IsGreatest {x : ℝ | beatonCameronIndependenceEval G univ x = 0} rG ∧
      ∀ x ∈ Set.Icc rG 0,
        beatonCameronIndependenceEval (pathGraph n) univ x ≥
          beatonCameronIndependenceEval G univ x) ∧
    (∃ rB, IsGreatest {x : ℝ | beatonCameronIndependenceEval B univ x = 0} rB ∧
      ∀ x ∈ Set.Icc rB 0,
        beatonCameronIndependenceEval G univ x ≥ beatonCameronIndependenceEval B univ x)
