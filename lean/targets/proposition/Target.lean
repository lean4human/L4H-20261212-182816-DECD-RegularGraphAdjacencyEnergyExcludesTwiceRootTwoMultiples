import Mathlib

def wishpool_target_prop : Prop :=
  let adjacencyEnergy {V : Type} [Fintype V] (G : SimpleGraph V) : ℝ := by
    classical
    let spectrum : Multiset ℝ :=
      Finset.univ.val.map (RCLike.ofReal ∘ (G.isHermitian_adjMatrix ℝ).eigenvalues)
    exact (spectrum.map fun x => |x - 0|).sum
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (r : ℕ), G.IsRegularOfDegree r →
      ∀ k : ℕ, 0 < k → adjacencyEnergy G ≠ 2 * (k : ℝ) * Real.sqrt 2
