import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d k : ℕ, 1 ≤ k → 2 * k < d →
    let sphereDimension := d - 2 * k
    let angularMass : ℕ → ℕ → ℂ := fun dimension degree =>
      (degree : ℂ) + ((dimension : ℂ) - 1) / 2
    let multiplicity : ℕ → ℕ → ℂ := fun dimension degree =>
      if dimension = 1 then
        if degree = 0 then 1 else 2
      else
        (2 * (degree : ℂ) + (dimension : ℂ) - 1) *
          (Nat.factorial (degree + dimension - 2) : ℂ) /
          ((Nat.factorial (dimension - 1) : ℂ) * (Nat.factorial degree : ℂ))
    let spectralPair : ℂ → ℂ → ℂ → ℂ := fun center shift s =>
      Complex.cpow (center + shift) (-s) + Complex.cpow (center - shift) (-s)
    let sphereSeries : ℂ → ℂ := fun s =>
      tsum (fun degree : ℕ =>
        multiplicity d degree * spectralPair (angularMass d degree) (1 / 2) s)
    let polynomialDensity : ℝ → ℂ := fun frequency =>
      ((-1 : ℂ) ^ k / (Nat.factorial (2 * k - 1) : ℂ)) * (frequency : ℂ) *
        Finset.prod (Finset.range (k - 1)) (fun j : ℕ =>
          (frequency : ℂ) ^ (2 : ℕ) + ((j : ℂ) + 1 / 2) ^ (2 : ℕ))
    let thermalDensity : ℝ → ℂ := fun frequency =>
      (-2 : ℂ) * polynomialDensity frequency /
        ((Real.exp (2 * Real.pi * frequency) : ℂ) + 1)
    let integrate : (ℝ → ℂ) → ℂ := fun f =>
      MeasureTheory.integral (MeasureTheory.volume.restrict (Set.Ioi (0 : ℝ))) f
    -- The circle mode of degree zero is omitted from the polynomial term.
    let firstDegree : ℕ := if sphereDimension = 1 then 1 else 0
    let polynomialSeries : ℂ → ℂ := fun s =>
      tsum (fun index : ℕ =>
        let degree := index + firstDegree
        multiplicity sphereDimension degree *
          integrate (fun frequency =>
            polynomialDensity frequency *
              spectralPair (frequency : ℂ)
                (Complex.I * angularMass sphereDimension degree) s))
    let thermalSeries : ℂ → ℂ := fun s =>
      integrate (fun frequency =>
        thermalDensity frequency *
          tsum (fun index : ℕ =>
            let degree := index + firstDegree
            multiplicity sphereDimension degree *
              spectralPair (angularMass sphereDimension degree)
                (Complex.I * (frequency : ℂ)) s))
    -- The remaining circle contribution converges as an integral near zero.
    let circleZeroMode : ℂ → ℂ := fun s =>
      if sphereDimension = 1 then
        integrate (fun frequency =>
          thermalDensity frequency * spectralPair 0 (Complex.I * (frequency : ℂ)) s)
      else 0
    let continuationDomain : Set ℂ :=
      {s | ∀ n : ℕ, 1 ≤ n → n ≤ d → s ≠ (n : ℂ)}
    ∃ sphere polynomial thermal : ℂ → ℂ,
      let product : ℂ → ℂ := fun s => polynomial s + thermal s + circleZeroMode s
      AnalyticOnNhd ℂ sphere continuationDomain ∧
      AnalyticOnNhd ℂ polynomial continuationDomain ∧
      AnalyticOnNhd ℂ thermal continuationDomain ∧
      (∀ s : ℂ, (d : ℝ) < s.re →
        sphere s = sphereSeries s ∧
        polynomial s = polynomialSeries s ∧
        thermal s = thermalSeries s) ∧
      (product 0).re = (sphere 0).re ∧ (deriv product 0).re = (deriv sphere 0).re
