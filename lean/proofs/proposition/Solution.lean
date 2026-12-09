import Target

open scoped Pointwise

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro bound
  let A : Finset ℕ := {1, 2}
  have positive : ∀ a ∈ A, 0 < a := by
    intro a ha
    have cases : a = 1 ∨ a = 2 := by simpa [A] using ha
    rcases cases with rfl | rfl <;> decide
  have size : A.card = 2 := by decide
  have sums : (A + A).card = 3 := by decide
  have products : (A * A).card = 3 := by decide
  have inequality := bound A positive
  dsimp only at inequality
  rw [size, sums, products] at inequality
  have contradiction : ¬ (75 : ℕ) ≤ 27 := by decide
  exact contradiction inequality
