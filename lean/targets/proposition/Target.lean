import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Basic.Real.Basic

open scoped BigOperators

/-- A decomposable set is nonempty, and each element is a sum of two of its elements. -/
def banakhRavskyProblem5Decomposable (D : Finset ℝ) : Prop :=
  D.Nonempty ∧ ∀ x ∈ D, ∃ y ∈ D, ∃ w ∈ D, x = y + w

private noncomputable def banakhRavskyProblem5ZeroSizes (D : Finset ℝ) : Finset ℕ := by
  classical
  exact insert (D.card + 1) ((D.powerset.filter
    (fun T => T.Nonempty ∧ (∑ x ∈ T, x) = 0)).image Finset.card)

/-- The least size of a nonempty zero-sum subset, with fallback `D.card + 1`. -/
noncomputable def banakhRavskyProblem5Z (D : Finset ℝ) : ℕ :=
  (banakhRavskyProblem5ZeroSizes D).min' (Finset.insert_nonempty _ _)

/-- Banakh and Ravsky, arXiv:1903.03577v3, §1, p. 2, Problem 5. -/
def wishpool_target_prop : Prop :=
  ∀ D : Finset ℝ, banakhRavskyProblem5Decomposable D →
    (banakhRavskyProblem5Z D : ℝ) ≤ (D.card : ℝ) / 2
