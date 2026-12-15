import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Circulant
import Mathlib.LinearAlgebra.UnitaryGroup

/-- Membership in `C_d ∩ U_d` from Definitions 4 and 5 of arXiv:2101.11288v1.
The real matrix is circulant and the complex unitary can be arbitrary. -/
def CirculantUnistochasticStarShaped.IsCirculantUnistochastic {d : ℕ}
    (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  (∃ v : Fin d → ℝ, B = Matrix.circulant v) ∧
    ∃ U : Matrix (Fin d) (Fin d) ℂ,
      U ∈ Matrix.unitaryGroup (Fin d) ℂ ∧ ∀ i j, B i j = ‖U i j‖ ^ 2

/-- The flat van der Waerden matrix has every entry equal to `1 / d`. -/
def CirculantUnistochasticStarShaped.flat (d : ℕ) : Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun _ _ => (1 : ℝ) / (d : ℝ)

/-- The first circulant restriction of the star-shapedness question in §V,
printed page 13 of arXiv:2101.11288v1. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ∀ B : Matrix (Fin d) (Fin d) ℝ,
      CirculantUnistochasticStarShaped.IsCirculantUnistochastic B →
      ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
        CirculantUnistochasticStarShaped.IsCirculantUnistochastic
          (Matrix.of fun i j => (1 - t) * CirculantUnistochasticStarShaped.flat d i j + t * B i j)
