# 1970-6 · Two time factors at the first eigenvalue · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Printed pp. 9 and 235. Candidate proof developed independently alongside the lead's annihilator argument, prompted by [the primitive in slot 18's note](18-fundamental.md). **Claim under review** for the standard square torus of periods \(2\pi\): the flow of \(H=\cos x+c\cos y\) has a smooth variation with strictly negative index for each \(0<c<1\). The case \(c=1\) is unresolved by this argument. The family appears in [Le Brigant and Preston v3, §6](https://arxiv.org/pdf/2304.05674v3#page=16).

Put \(X=c\sin y\,\partial_x-\sin x\,\partial_y\), use normalized area, and write \(K(w)=\|\nabla w\|^2\), with the same letter for its polarization. Seek smooth real \(f,z\) such that
\[
 Xf=\sin y,\qquad K(f-Xz)<\|Xz\|^2.
\]
For \(g=a f-a' z\) with real compactly supported smooth pulse \(a\), set \(h=g_t+Xg=a\sin y+a'(f-Xz)-a''z\).
By [the same source, §2.3, Proposition 1, equation (6)](https://arxiv.org/pdf/2304.05674v3#page=6), the area-normalized index is
\[
 \int(K(h)-\langle h,Xg\rangle)\,dt=
 (K(f-Xz)-\|Xz\|^2)\int (a')^2\,dt+K(z)\int (a'')^2\,dt.
\]
Indeed the squared \(a\) term cancels, and the cross term from \(-a''z\) against \(a\sin y\) contributes \(\langle z,\sin y\rangle\int(a')^2\) after using \(-\Delta\sin y=\sin y\). It cancels \(\langle f,Xz\rangle\int(a')^2\) by skew adjointness. A long dilation of any nonzero pulse now gives negative index. The [lead's geometric argument](../paper.tex) then applies.

## Smooth adjustment of the graph means

Write \(h_*=1-c>0\). On the positive half strip \(0<x<\pi\), the regular middle graphs are
\[
 x_h(y)=\arccos(h-c\cos y),\quad |h|<h_*,
 \qquad d\tau=dy/\sin x_h(y)
\]
in unsigned time. The two endpoint graphs are single regular open arcs, with one saddle at the identified ends of each. Let \(b_+=0,b_-=\pi\).

We construct a smooth odd-in-\(x\) function \(e\) of arbitrarily small \(H^1\) norm for which
\[
 J_\pm(h)=\int_0^{2\pi}
 (x_h(y)-b_\pm-ce(x_h(y),y))\,\frac{dy}{\sin x_h(y)}=0
\]
throughout some one-sided neighborhood of each respective endpoint \(\pm h_*\). Start with \(ce=x-b_\pm\) near each saddle in the signed local coordinate, using radial cutoffs on sufficiently small disks. The cost in squared norm is of order the areas, since the coordinate vanishes at the center. For either endpoint the integrand vanishes in a fixed neighborhood of the singular point for all nearby middle graphs. Off that neighborhood the graph depends smoothly on \(h\) with nonzero denominator, hence \(J_\pm\) is smooth up to the endpoint and admits a smooth extension. This remains true after each of the next corrections, supported off the saddles.

First set each endpoint value to zero by adding to \(ce\) a smooth bump of prescribed time integral on the open arc and its odd reflection. Such bumps have arbitrarily small norm. Use disjoint annuli of radii \(4^{-j}\) about the saddle and a fixed scaled smooth bump about one tangent ray inside the positive strip. Each bump has bounded \(H^1\) norm by scaling and time integral bounded below by a positive constant since flow speed is at most proportional to radius. A sum of \(N\) bumps has norm \(O(\sqrt N)\) and integral at least proportional to \(N\). Normalize and use finitely many annuli so some neighborhood of the saddle is untouched. The other endpoint is avoided since the two levels are distinct.

Next choose a fixed regular flow box meeting the open arc strictly inside the strip. A smooth bump \(B_\pm\) there may be normalized to have integral one on all nearby graphs by division by its smooth positive graph integral and cutting off farther away. Add to \(ce\) in this box
\[
 B_\pm(x,y) J_\pm(H(x,y))\,\eta((H(x,y)\mp h_*)/\delta)
\]
and extend oddly, with \(\eta\) smooth, one on \([-1,1]\) and supported in \((-2,2)\). Here use the extended integral before this adjustment. Its vanishing at the endpoint gives amplitude \(O(\delta)\), derivative \(O(1)\) on a set of area \(O(\delta)\), so this costs arbitrarily little. Now both graph integrals vanish identically near their endpoints as required.

Define \(M(h)\) in the middle to be the time average of \(x_h-ce(x_h,y)\) on the positive graph. Extend by \(b_+\) above it and \(b_-\) below it. This is smooth since it is already constant in the endpoint neighborhoods. Put
\[
 f=\frac{x-\operatorname{sgn}(x)M(H)}{c},\quad -\pi<x<\pi.
\]
Near \(x=0\) and the periodic seam the constants give precisely the smooth local coordinates divided by \(c\). Consequently \(Xf=\sin y\). The residual \(w=f-e\) is odd in \(x\). On each regular oval its time integral vanishes by reflection, and on the middle graphs by construction and reflection. On the critical arcs it vanishes in integral by the endpoint corrections, and it vanishes identically near the saddles.

## Approximation and strict sign

On each open critical arc integrate \(w\) in oriented flow time starting at one end. The result is smooth and compactly supported on the arc by zero integral. Extend these primitives smoothly to narrow tubes off all other arcs and the saddles, obtaining \(z_0\) with \(w-Xz_0\) vanishing along the critical arcs. This residual still has zero regular orbit integrals. Cut it off near the critical levels by functions of \(H\). This costs arbitrarily little in \(H^1\): near regular arcs the residual vanishes to first order or higher, and at isolated extrema it is zero at the center by oddness, so ordinary scaled radial-size cutoffs in the energy difference have bounded gradient after multiplication. Explicitly in strips of energy width \(\delta\) near extrema the residual and \(\nabla H\) are each \(O(\sqrt\delta)\). The transition regions have area tending to zero. On each remaining regular annulus take a smooth transverse section by flowing along \(\nabla H/|\nabla H|^2\) and integrate the residual from the section along the flow. Zero periods give smooth single-valued primitives vanishing near the annular ends. Thus \(Xz\) approximates \(w\) arbitrarily closely in \(H^1\).

The norm of \(f\) on \(H>h_*\) equals the fixed positive norm of \(x/c\) there. Choose the norm of \(e\) and then the approximation error each below one eighth of this lower bound. The triangle inequality gives the required strict sign. The construction is nonuniform as \(c\uparrow1\), when the two endpoint levels merge. No numerical input is used.
