import TL.Geo
import TL.Uniq
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Projectivization.Action

namespace TL
open Projectivization Matrix
open scoped LinearAlgebra.Projectivization

section M
variable {K : Type} [Field K]

def fromV (u : V3 K) : Fin 3 → K := ![u.x, u.y, u.z]

theorem toV_fromV (u : V3 K) : toV (fromV u) = u := by
  cases u; simp [toV, fromV]

theorem fromV_toV (v : Fin 3 → K) : fromV (toV v) = v := by
  funext i; fin_cases i <;> simp [toV, fromV]

def gm (r1 r2 r3 : V3 K) (α β γ : K) : Matrix (Fin 3) (Fin 3) K :=
  !![r1.x / α, r1.y / α, r1.z / α; r2.x / β, r2.y / β, r2.z / β; r3.x / γ, r3.y / γ, r3.z / γ]

theorem gm_mulVec (r1 r2 r3 : V3 K) (α β γ : K) (v : Fin 3 → K) :
    toV (gm r1 r2 r3 α β γ *ᵥ v) = Gmap r1 r2 r3 α β γ (toV v) := by
  simp [toV, gm, Gmap, dotR, mulVec, dotProduct, Fin.sum_univ_three, div_eq_mul_inv]
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem gm_det {r1 r2 r3 : V3 K} {α β γ : K} (hd : detR r1 r2 r3 ≠ 0) (hα : α ≠ 0) (hβ : β ≠ 0)
    (hγ : γ ≠ 0) : (gm r1 r2 r3 α β γ).det ≠ 0 := by
  have : (gm r1 r2 r3 α β γ).det = detR r1 r2 r3 / (α * β * γ) := by
    rw [det_fin_three]
    simp [gm, detR, dotR, crossR, div_eq_mul_inv]
    ring
  rw [this]; exact div_ne_zero hd (mul_ne_zero (mul_ne_zero hα hβ) hγ)

/-- the linear automorphism `A₂⁻¹ A₁` -/
noncomputable def glOf (A1 A2 : Matrix (Fin 3) (Fin 3) K) (h1 : A1.det ≠ 0) (h2 : A2.det ≠ 0) :
    LinearMap.GeneralLinearGroup K (Fin 3 → K) :=
  GeneralLinearGroup.toLin ((GeneralLinearGroup.mkOfDetNeZero A2 h2)⁻¹ *
    GeneralLinearGroup.mkOfDetNeZero A1 h1)

theorem glOf_smul (A1 A2 : Matrix (Fin 3) (Fin 3) K) (h1 : A1.det ≠ 0) (h2 : A2.det ≠ 0)
    (v : Fin 3 → K) : glOf A1 A2 h1 h2 • v = A2⁻¹ *ᵥ (A1 *ᵥ v) := by
  rw [Units.smul_def, Module.End.smul_def, glOf, GeneralLinearGroup.coe_toLin, mulVecLin_apply,
    Units.val_mul, Matrix.coe_units_inv, ← mulVec_mulVec]
  rfl

theorem inv_mulVec_cancel (A : Matrix (Fin 3) (Fin 3) K) (h : A.det ≠ 0) (v : Fin 3 → K) :
    A⁻¹ *ᵥ (A *ᵥ v) = v := by
  rw [mulVec_mulVec, nonsing_inv_mul A (isUnit_iff_ne_zero.2 h), one_mulVec]

end M
end TL
