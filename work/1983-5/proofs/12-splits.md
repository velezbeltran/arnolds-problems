# [1983-5](../../../catalog/1983/1983-5.json) · Prescribing the distribution of extrema

29 December 2026. Candidate consequence of the team's plane construction, conditional on its layers and witness counts. The leading form may vary among simple binary forms with \(k\) real directions, including either sign of a definite form. Put \(E=((d-1)^2+1-k)/2\). For \(d\ge5\) every distribution of \(E\) extrema between maxima and minima can be achieved with full reality. We do not prescribe the values of the extrema.

## The weighted initial piece

For leading part \(Y^3/3-cx^5,\ c>0\), in weights \((3,5)\), use four maxima from [12-eight](12-eight.md), or two maxima and two minima from \(Y^3/3-Y+q(x)\) with \(q'\) a negative-leading quartic with four distinct real roots. For three maxima and one minimum take
\[
 G=Y^3/3+p(x)Y+q(x),\qquad p=-x^2-1/16,\qquad
 q'=-x(x^2+3/4)-\epsilon x^4
\]
with small positive \(\epsilon\). The reduced derivatives at \(Y=\mp\sqrt{-p}\) are \(L=q'+2x\sqrt{-p}\) and \(U=q'-2x\sqrt{-p}\), respectively. At \(\epsilon=0\), \(L/x=-v-3/4+2\sqrt{v+1/16}\) with \(v=x^2\). It starts negative, has a positive maximum at \(v=15/16\), and decreases to negative infinity. Hence \(L\) has five simple real zeros and \(U\) just one simple real zero. All persist. At any fixed sufficiently negative \(x\) both functions are positive for small \(\epsilon\), whereas both are negative at negative infinity. This adds one zero to each. The product \(LU\) has degree eight, so all eight branch zeros are simple on their branches, counting the shared zero twice in the product. The negative branch gives three maxima, since \(2Y<0\), and the positive branch gives one minimum.

Replacing \(G(x,Y)\) by \(-G(-x,-Y)\) interchanges maxima and minima and preserves the two highest monomials. Thus every number from zero to four of the four extrema can be maxima. Positive rescaling of \(x\) adjusts \(c\).

## Independent signs on angular groups

Each angular group in the odd construction is a three-term layer
\[
 w^r(H_0(t)+w H_1(t)+w^2 H_2(t)),\qquad r\ \text{odd},
\]
in a radial coordinate \(w\) and a ratio \(t\). Changing \(H_1\) to \(-H_1\) gives the negative of the original function at \((-w,t)\). Therefore the group contributes minima in place of maxima. Witnesses for minima use reversed strict inequalities. These sign choices are independent by the scale limits, with the following grouping.

* In each first layer choose the initial affine term and each newly added monomial separately. This includes terminal pairs with real roots. In the single-pair limit only the new monomial survives in the middle.
* In each returning layer choose the initial affine term and the full two-term addition \(hV\) for each paired extension separately. All four maxima of such a paired extension reverse together.
* In a joined transition choose one sign for the central term \(hV\), the sign on the isolated first-layer monomial \(\eta\), and separate signs inherited from the two previously constructed angular inputs. In the central limit only \(hV\) survives in the middle. In the inserted one-pair limit only \(\eta\) survives there. The two older limits recover their own middle coefficients up to positive factors. Thus the four central maxima reverse together, or three when the last pair is real.

This uses the limiting comparisons in the joined and paired models, also checked in [12-outer](../attempts/12-outer.md). Neither outside coefficient changes. Every group has size at most four. Starting from the initial interval of integers \([0,4]\), adjoining any weight \(b\le4\) preserves an interval of attainable sums because \([0,N]\cup[b,b+N]=[0,N+b]\) for \(N\ge4\). The final sum of the weights is \(E\). A small generic perturbation keeps the leading type and disjoint extrema witnesses. The index and Bézout bounds for their total force full reality.

## Even terminal step and small degrees

For even \(d\ge6\), start from the fully split odd predecessor with any distribution of \(N=(d-2)(d-3)/2\) extrema. The terminal construction of [14-shell](../attempts/14-shell.md) works for any fully split predecessor after a linear change of variables. It adds \(b=d-2+(d-k)/2\) maxima. Indeed for \(k>0\) one compresses its finite set of leading directions into a negative gap, and for \(k=0\) the new leading form is negative definite with near-real pairs in one gap. Thus the numbers of maxima in \([b,b+N]\) are attained. Negation also gives \([0,N]\). These intervals cover all integers through \(E\), since \(b\le N+1\) for \(d\ge6\).

In degree four this argument still works for \(k=4\), starting from the fully split cubic with one extremum of either kind. For \(k=2\) only the split \(2+2\) remains, obtained from \(f(x)-f(y)\) with \(f(x)=x^4-x^2\). For \(k=0\) the argument gives \(5+0,4+1\) and their reversals. No other distribution occurs here. With negative definite leading form two minima would give two strict minima on their joining line. A negative-leading quartic can have at most one such minimum, since its cubic derivative starts positive and ends negative. Positive definite leading form is handled by negation.

For cubics with \(k=1\), only one maximum and one minimum are possible under full reality, by the joining-line restriction and index. The separated \(x^3-3x+y^3-3y\) realizes it. A split cubic can realize either sign of the unique extremum. In degree two the statements reduce to the signatures of nonsingular quadratic forms.
