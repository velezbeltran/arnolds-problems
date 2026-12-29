# Whole-plane extension of [1997-6](../../../catalog/1997/1997-6.json)

**29 December 2026 UTC.** Independent review of the single-focus proposal in [13-global.md](../attempts/13-global.md) at SHA-256 `3ea2f9bb8e8552754fe6bd1c098fe575629ffec97564a9305a83420106ce577d` and derivation of the other two sector types. The integrated candidate appears in [the article](../paper.tex), Appendix A. The additional whole-plane condition is stronger than requiring that one component of positive Hessian determinant have just one boundary curve.

## Independent sign and gluing checks

I expanded the determinant of the perspective profile using the slot 13 notation. Before choosing the second derivative of the correcting term it is
$$
 bD=t(a''t^2/2+Xd'+K'')-2ba'dt-bd^2.
$$
Inserting $X=t-ba$ and the prescribed $K''$ gives the factorization there. On the central plateau $a'=-3d$, the bracket is positive even at $X=u=0$ because $t=be$ and $-d'(0)=1/\delta$. Smallness of $b$ has to be fixed before taking the sector width parameter small. The pointwise determinant margin at $X=0$ need not be uniform as $b\to0$.

The shoulder correction affects only the positive side. For $X\in[\eta,2\eta]$ its mixed term $\chi'G'$ can be large, but remains bounded independently of $b$. The diagonal product is at least $\eta/(8b)$ there on its support for small $b$. The part of $G''$ that is negative lies in the $C$ plateau. The last $X$ interpolation is more delicate since one endpoint Schur complement can stay of order one. Writing $\beta=1-\zeta$, the error in that complement is $O(b+\sqrt\beta)$ and $\sqrt\beta$ is absorbed into $\beta C/(2b)+O(b)$. This uses the square of a smooth step. The $Y$ tail interpolation supplies the two affine matching conditions by adjusting one positive-plateau integral and a free constant, using even symmetry.

At the center the derivative of the relative slope is $1/(b\delta)$ and the inward determinant derivative is $2/(b\delta)$. Thus the lift determinant is $4/(b\delta)^2$ and its discriminant is $-12/(b\delta)^2$. Under $f=xF$ the second derivatives of $X,Y$ cancel the terms containing one derivative of $x$ since $xX,xY$ are affine. The Hessian congruence preserves the kernel line by the inverse differential. Its projectivized differential carries the canonical contact planes to themselves. This justifies treating a focus of the transformed field as a focus in the plane. On the compact gluing rectangle the difference from the exact sector background after the irrelevant additive constant is $O(\lambda^2)$ through four derivatives by Taylor expansion in $\lambda^2$, with all other parameters fixed. This includes the edge at infinity. No secondary components can escape beyond that edge. The radial core is disjoint from the correction since $r\le1/4$ implies $x<1/3$.

## Independent negative sector and node calculation

I obtained the following variants of the focus sector. Slot 14 independently recovered both in [its review](14-global.md). They allow arbitrary cyclic words by taking disjoint sectors against the same radial graph.

In the central plateau $B=c$ constant, take $d(0)=0$, $a'=-kd$. At the tangency put $A=F_{YYX}$. The determinant derivative is $cA$ and direct differentiation gives
$$
 A=(d'+c a'')/b,\qquad
 \frac{d}{dY}(\text{kernel slope}-\text{curve slope})=-d'/(bc).
$$
Thus determinant of the lift is $-2A d'/b$. For $c=1,d'=-1/\delta$ one gets the discriminant $(k-1)(k-9)/(b\delta)^2$. Choose $k=10$ for a node, with $\delta=10^{-3}$ so the affine continuation stays below $1/4$. The determinant bracket stays positive because $k(t+1)/2-1>0$ for $t>0$.

For the saddle take $c=b$, $d'=1/\delta$ at zero and $k=0$. Decrease $B$ only after the shoulder transition of $a$. In the initial interval the bracket is $d^2+d't>0$ with $t=X+be$. Later the adverse sign of $d'$ is covered by increasing the common $C$ above $4\sup|d'|+2$. The slope difference is strictly negative on the positive half wherever $B>0$, since on the first taper $d/B\ge1/b$ dominates the bounded derivative $|B'|/b$, and on the last taper $d/B=C/(bd)$ dominates $2|dd'|/C$. Here $c\ne1$ but $a''=0$, so $A=(d'+a'')/b$ is still exact at the center.

No obstruction from properness applies. The two derivatives $f_x=F-XF_X-YF_Y$ and $f_y=F_Y/\lambda$ both stay bounded for fixed parameters up to the finite chart edge, and the radial background has bounded gradient. This construction makes no claim about a polynomial with the same entire single curve and a nonproper gradient. The earlier, independently checked rational construction with an oval selected from a possibly larger parabolic set already answers the printed question.
