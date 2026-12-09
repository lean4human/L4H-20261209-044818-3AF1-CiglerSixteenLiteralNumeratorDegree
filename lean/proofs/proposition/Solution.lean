-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.CatalanPowerHankel.CiglerSixteenDegreeRefutation

open D5.S3.Combinatorics.CatalanPowerHankel.CiglerSixteenDegreeRefutation

/-- Replay the linear-coefficient step of the upstream refutation for its degree clause. -/
private theorem ciglerSixteenBoundaryLinear :
    PowerSeries.coeff 1 ((1 - PowerSeries.X) * hankelSeries ℂ 1 0) = 0 := by
  have hEmpty : hankel ℂ 1 0 0 = 1 := Matrix.det_isEmpty
  have hSingleton : hankel ℂ 1 0 1 = 1 := by
    simp [hankel, catalanPowerCoeff, catalanSeries, PowerSeries.coeff_map]
  rw [sub_mul, one_mul, map_sub, PowerSeries.coeff_succ_X_mul 0]
  simp [hankelSeries, hEmpty, hSingleton]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨Q, d, hSeries, hDegree, hValue⟩ := h 1 0 (by decide) (by decide)
  change (d : ℚ) = polygonalNumber (2 * (1 : ℤ) + 1) (0 + 1 - 1) + (1 : ℚ) at hValue
  have hd : d = 1 := by
    norm_num [polygonalNumber] at hValue
    exact_mod_cast hValue
  subst d
  change numeratorSeries ℂ 1 0 = (Q : PowerSeries ℂ) at hSeries
  have hBoundary : (1 - PowerSeries.X) * hankelSeries ℂ 1 0 = (Q : PowerSeries ℂ) := by
    simpa [numeratorSeries, sub_eq_add_neg] using hSeries
  have hCoeff := congrArg (PowerSeries.coeff 1) hBoundary
  rw [ciglerSixteenBoundaryLinear, Polynomial.coeff_coe] at hCoeff
  exact Polynomial.coeff_ne_zero_of_eq_degree hDegree hCoeff.symm
