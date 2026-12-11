import Init.Data.Nat.Basic
import Init.Data.Int.Basic

open Module

/-- Challenge: Prove the cohomology bound for a specific global section. -/
theorem challenge_cohomology_bound :
    let g : GlobalSection :=
      { section := λ
          | .pt0 => (5, 10)
          | .pt1 => (5, 20)
          | .pt2 => (5, 30),
        gluing := ⟨rfl, rfl⟩ }
    let f := λ i : SheafIndex => (g.section i).1
    f .pt0 + f .pt1 + f .pt2 ≤ 3 * ((f .pt0).max (f .pt1).max (f .pt2)) :=
by
  intro g
  intro f
  -- We use the general theorem from the module
  exact cohomology_bound g

/-- Verify that no axioms are used beyond Lean's core. -/
#check challenge_cohomology_bound
#print axioms challenge_cohomology_bound
