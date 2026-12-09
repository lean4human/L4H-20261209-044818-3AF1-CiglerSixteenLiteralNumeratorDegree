import Mathlib.RingTheory.PowerSeries.Catalan
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Basic.Complex.Basic

/-- The Catalan generating series in complex coefficients. -/
noncomputable def CiglerSixteenNumeratorDegree.catalanSeries : PowerSeries ℂ :=
  PowerSeries.catalanSeries.map (Nat.castRingHom ℂ)

/-- The coefficient at integer index t of the r-th Catalan power, extended by zero. -/
noncomputable def CiglerSixteenNumeratorDegree.catalanPowerCoeff (r : ℕ) (t : ℤ) : ℂ :=
  if 0 ≤ t then PowerSeries.coeff t.toNat (CiglerSixteenNumeratorDegree.catalanSeries ^ r)
  else 0

/-- The full Hankel determinant of size N, with the empty determinant at N = 0. -/
noncomputable def CiglerSixteenNumeratorDegree.hankel (r : ℕ) (m : ℤ) (N : ℕ) : ℂ :=
  (Matrix.of fun i j : Fin N =>
    CiglerSixteenNumeratorDegree.catalanPowerCoeff r ((i : ℤ) + j + m)).det

/-- The second j-gonal number, evaluated in exact rational arithmetic. -/
def CiglerSixteenNumeratorDegree.polygonalNumber (j t : ℤ) : ℚ :=
  (t : ℚ) * (((j : ℚ) - 2) * (t : ℚ) + ((j : ℚ) - 4)) / 2

/-- The formal power series on the left of equation (30). -/
noncomputable def CiglerSixteenNumeratorDegree.numeratorSeries (k m : ℤ) : PowerSeries ℂ :=
  (1 + (-1 : PowerSeries ℂ) ^ k.toNat * PowerSeries.X ^ (2 * k - 1).toNat) ^
    ((k + m).toNat.choose 2 + 1) *
    PowerSeries.mk (CiglerSixteenNumeratorDegree.hankel (2 * k - 1).toNat m)

/-- The exact numerator degree in Cigler's Conjecture 16, arXiv:2308.07642v2, page 10. -/
def wishpool_target_prop : Prop :=
  ∀ k m : ℤ, 1 ≤ k → 1 - k ≤ m → ∃ (Q : Polynomial ℂ) (d : ℕ),
    CiglerSixteenNumeratorDegree.numeratorSeries k m = (Q : PowerSeries ℂ) ∧
    Q.degree = (d : WithBot ℕ) ∧
    (d : ℚ) = CiglerSixteenNumeratorDegree.polygonalNumber (2 * k + 1) (m + k - 1) + (k : ℚ)
