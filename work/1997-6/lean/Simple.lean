module

public import Contact
public import Statement

/-!
# Simplicity of the unique boundary tangency

Near the origin the lower right Hessian entry is nonzero. The vector
(yy, -xy) spans the kernel on the parabolic curve, so testing dD on
this vector detects its coincidence with the tangent. At zero the curve
has horizontal tangent and the test has unit derivative along that line.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

private theorem first_D {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (u : Plane) :
    pd u (D f) = fun p =>
      xx f p * pd u (yy f) p + yy f p * pd u (xx f) p -
      (xy f p * pd u (xy f) p + xy f p * pd u (xy f) p) := by
  have ha : ContDiff ℝ ∞ (xx f) := smooth_pd X (smooth_pd X hf)
  have hb : ContDiff ℝ ∞ (xy f) := smooth_pd X (smooth_pd Y hf)
  have hc : ContDiff ℝ ∞ (yy f) := smooth_pd Y (smooth_pd Y hf)
  funext p
  unfold D
  simp only [sq]
  rw [pd_sub (ha.mul hc) (hb.mul hb), pd_mul ha hc, pd_mul hb hb]

private theorem second_D {e : ℝ} (he : 0 < e) :
    pd X (pd X (D (graph F e))) 0 = 2 := by
  have hf := smooth_graph smooth_F he
  have ha : ContDiff ℝ ∞ (xx (graph F e)) := smooth_pd X (smooth_pd X hf)
  have hb : ContDiff ℝ ∞ (xy (graph F e)) := smooth_pd X (smooth_pd Y hf)
  have hc : ContDiff ℝ ∞ (yy (graph F e)) := smooth_pd Y (smooth_pd Y hf)
  have ha' := smooth_pd X ha
  have hb' := smooth_pd X hb
  have hc' := smooth_pd X hc
  rw [first_D hf X, pd_sub ((ha.mul hc').add (hc.mul ha')) ((hb.mul hb').add (hb.mul hb')),
    pd_add (ha.mul hc') (hc.mul ha'), pd_add (hb.mul hb') (hb.mul hb'),
    pd_mul ha hc', pd_mul hc ha', pd_mul hb hb']
  norm_num [xx,xy,yy,contact_XX he,contact_XY he,contact_YY he,contact_XXX he,
    contact_XXY he,contact_XXXX he]

theorem simple_jet {e : ℝ} (he : 0 < e) :
    pd X (D (graph F e)) 0 = 0 ∧ pd Y (D (graph F e)) 0 = 1 ∧
    tangency (graph F e) 0 = 0 ∧ pd X (tangency (graph F e)) 0 = 1 := by
  have hf := smooth_graph smooth_F he
  have ha : ContDiff ℝ ∞ (xx (graph F e)) := smooth_pd X (smooth_pd X hf)
  have hb : ContDiff ℝ ∞ (xy (graph F e)) := smooth_pd X (smooth_pd Y hf)
  have hc : ContDiff ℝ ∞ (yy (graph F e)) := smooth_pd Y (smooth_pd Y hf)
  have hD : ContDiff ℝ ∞ (D (graph F e)) := (ha.mul hc).sub (hb.pow 2)
  have hx : pd X (D (graph F e)) 0 = 0 := by
    simp [first_D hf X, xx,xy,yy,contact_XX he,contact_XY he,contact_XXX he]
  have hy : pd Y (D (graph F e)) 0 = 1 := by
    simp [first_D hf Y, xx,xy,yy,contact_XX he,contact_XY he,contact_YY he,contact_YXX he]
  refine ⟨hx, hy, by simp [tangency, hx, xy, contact_XY he], ?_⟩
  unfold tangency
  rw [pd_sub ((smooth_pd X hD).mul hc) ((smooth_pd Y hD).mul hb),
    pd_mul (smooth_pd X hD) hc, pd_mul (smooth_pd Y hD) hb, hx, hy, second_D he]
  norm_num [xy,yy,contact_XY he,contact_YY he,contact_XXY he]

end Arnold1997_6
