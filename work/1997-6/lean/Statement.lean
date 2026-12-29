module

public import Regularity
public import Focus
public import Mathlib.Analysis.Complex.Basic

/-!
# The selected parabolic oval in Panov's question (Arnold 1997-6)

The region is a bounded component of positive Hessian determinant.
A special point of its regular parabolic boundary has a nonzero tangent
vector in the kernel of the Hessian. A simple tangency is tested by the
variation along the tangent of dD applied to a local kernel direction.
The lifted field itself supplies the focus test.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6

open scoped ContDiff

def Special (f : Plane → ℝ) (p : Plane) : Prop :=
  D f p = 0 ∧ ∃ u : Plane, u ≠ 0 ∧ fderiv ℝ (D f) p u = 0 ∧
    fderiv ℝ (fderiv ℝ f) p u = 0

/-- Near the chosen contact yy ≠ 0. On D = 0 the vector (yy,-xy)
is then a nonzero kernel vector. -/
def tangency (f : Plane → ℝ) (p : Plane) :=
  pd X (D f) p * yy f p - pd Y (D f) p * xy f p

/-- The properties of the oval are expressed independently of the
rational formula. The focus is at the origin in a horizontal chart. -/
structure OneFocusOval (f : Plane → ℝ) (U : Set Plane) : Prop where
  smooth : ContDiff ℝ ∞ f
  domain_open : IsOpen U
  domain_connected : IsConnected U
  bounded : Bornology.IsBounded U
  component : ∀ p ∈ U, connectedComponentIn {q | 0 < D f q} p = U
  positive_det : ∀ p ∈ U, 0 < D f p
  positive_definite : ∀ p ∈ U, ∀ u : Plane, u ≠ 0 → 0 < fderiv ℝ (fderiv ℝ f) p u u
  boundary_connected : IsConnected (frontier U)
  round_coordinates : ∃ Φ : Plane ≃ₜ ℂ, ContDiff ℝ ∞ Φ ∧ ContDiff ℝ ∞ Φ.symm ∧
    U = Φ ⁻¹' Metric.ball 0 1 ∧ frontier U = Φ ⁻¹' Metric.sphere 0 1
  regular : ∀ p ∈ frontier U, D f p = 0 ∧ fderiv ℝ (D f) p ≠ 0 ∧
    fderiv ℝ (fderiv ℝ f) p ≠ 0
  origin : (0 : Plane) ∈ frontier U
  unique_special : ∀ p ∈ frontier U, Special f p ↔ p = 0
  horizontal : xx f 0 = 0 ∧ xy f 0 = 0 ∧ yy f 0 = 1 ∧ pd X (D f) 0 = 0
  simple_contact : tangency f 0 = 0 ∧ pd X (tangency f) 0 ≠ 0
  focus : IsFocusAtOrigin (xx f) (xy f) (yy f)

def PanovExistence : Prop := ∃ f U, OneFocusOval f U

end Arnold1997_6
