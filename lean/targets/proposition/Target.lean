import Mathlib.Analysis.Normed.Ring.Basic
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Analysis.Convex.Basic
import Mathlib.Analysis.Complex.Basic

/-- The values of norm-one functionals on `a * x` for unit vectors `x`
on which the functional takes the value `1`. -/
def dedaniaPatelSpatialNumericalRange {A : Type*} [NonUnitalNormedRing A] [NormedSpace ℂ A]
    [IsScalarTower ℂ A A] [SMulCommClass ℂ A A] (a : A) : Set ℂ :=
  {z | ∃ x : A, ‖x‖ = 1 ∧ ∃ φ : A →L[ℂ] ℂ, ‖φ‖ = 1 ∧ φ x = 1 ∧ φ (a * x) = z}

/-- Dedania–Patel's convexity question in arXiv:2306.16172v1, §1, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [NonUnitalNormedRing A] [NormedSpace ℂ A]
    [IsScalarTower ℂ A A] [SMulCommClass ℂ A A] (a : A),
    Convex ℝ (dedaniaPatelSpatialNumericalRange a)
