import Mathlib

open MeasureTheory Filter Set

private noncomputable def binaryCode (t : ℝ) : ℕ → Bool
  | 0 => decide (t < 1 / 2)
  | k + 1 => binaryCode (if t < 1 / 2 then 2 * t else 2 * t - 1) k

private def coefficients (w : ℕ → Bool) (k : ℕ) : ℝ :=
  if k = 0 then 0 else if w (k - 1) then 1 else -1

private noncomputable def poly (a : ℕ → ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range n, a (k + 1) * x ^ (k + 1)

private noncomputable def polyMax (a : ℕ → ℝ) (n : ℕ) : ℝ :=
  sSup ((fun x => |poly a n x|) '' Icc (-1) 1)

private noncomputable def lilScale (n : ℕ) : ℝ :=
  Real.sqrt (2 * n * Real.log (Real.log n))

private noncomputable def lowerScale (n : ℕ) : ℝ :=
  Real.sqrt n * Real.exp (-(3 * Real.pi ^ 2 / 4) ^ ((1 : ℝ) / 3) *
    Real.log (Real.log n) ^ ((1 : ℝ) / 3))

def wishpool_target_prop : Prop :=
  ∃ K : ℝ, 0 < K ∧ ∀ᵐ t ∂volume.restrict (Ioo 0 1),
    limsup (fun n => polyMax (coefficients (binaryCode t)) n / lilScale n) atTop = 1 ∧
    liminf (fun n => polyMax (coefficients (binaryCode t)) n / lowerScale n) atTop = K
