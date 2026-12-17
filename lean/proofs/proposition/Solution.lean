import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro printed
  have unequal : Nat.choose 3 2 ≠ Nat.choose (3 - 3 + 2) 2 := by
    decide
  exact unequal (printed 3 3 (by decide) (by decide)).2
