import Mathlib.Algebra.Group.Pointwise.Finset.Basic

open scoped Pointwise

/-- The quantitative inequality in Conjecture 1 of arXiv:2411.08139v2, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ A : Finset ℕ, (∀ a ∈ A, 0 < a) →
    let n := A.card
    (n * (n + 1) / 2) * (2 * n + 1) ^ 2 ≤ (A + A).card * (A * A).card ^ 2
