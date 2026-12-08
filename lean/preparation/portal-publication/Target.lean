import Mathlib.Basic.Real.Basic
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.Polynomial.Pochhammer

open Finset Polynomial
open scoped BigOperators

/-- Coefficients of the terminating hypergeometric polynomial, as in (1.1). -/
noncomputable def dencilCoeff (α : ℝ) (n j : ℕ) : ℝ :=
  (ascPochhammer ℝ j).eval (-α) * (ascPochhammer ℝ j).eval (-(n : ℝ)) /
    ((ascPochhammer ℝ j).eval (1 - α - n) * (j.factorial : ℝ))

/-- The negative of the lag correlation of the nonconstant coefficients. -/
noncomputable def dencilBeta (α : ℝ) (n k : ℕ) : ℝ :=
  -(∑ j ∈ range (n - k), dencilCoeff α n (j + 1) * dencilCoeff α n (j + 1 + k))

/-- The sign polynomial of Section 5, with lag `k + 1` multiplying `U_k`. -/
noncomputable def dencilQ (α : ℝ) (n : ℕ) : ℝ[X] :=
  ∑ k ∈ range (n - 1),
    C (((k : ℝ) + 1) * dencilBeta α n (k + 1)) * Polynomial.Chebyshev.U ℝ (k : ℤ)

/-- Dencil's Conjecture 24.1 over its full original domain. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (α x : ℝ), Odd n → 3 ≤ n → 1 < α → α ≤ 2 →
    -1 ≤ x → x ≤ 1 → (dencilQ α n).eval (-1) ≤ (dencilQ α n).eval x
