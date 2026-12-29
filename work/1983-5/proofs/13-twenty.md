# [1983-5](../../../catalog/1983/1983-5.json) · Twenty maxima for a ternary quintic

29 December 2026. Candidate improvement to **20 maxima among 64 real Morse points**. This changes only the first transition in [13-odd-cone](13-odd-cone.md) before applying the projective extension of [13-odd-transfer](13-odd-transfer.md).

Use the same height of degree three on $H=z^2-x^2-y^2-1=0$ with 5 maxima among 14 real Morse points. Its top binary form $A$ of degree six has six simple real roots. Choose the pole of its chart so its leading coefficient is negative and normalize to $-1$. Put all six roots by affine adjustment into $(b_2,b_3)$ with
$$
 c<b_1<b_2<b_3<0.
$$
Use the central model in signed radial coordinate $y$
$$
 y^3(A(t)+h B(t)y+C(t)y^2),\qquad
 B=\prod_{i=1}^3(t-b_i),\qquad C=-(t-c)
$$
with $h$ large. The choice here is a cubic middle and a linear terminal coefficient before resolving the multiple direction at infinity.

* At $y=u/h$ after multiplication by $h^3$, the nonzero radial solution has profile proportional to $-A^4/B^3$ with radial second derivative of opposite sign. There are five positive peaks between consecutive roots of $A$. The three remaining intervals cut out by $B$ on the affine line also have an interior stationary point by same-sign divergence at the ends of each interval. These exhaust degree eight of the cleared logarithmic derivative $4A'B-3AB'$, so all eight are simple.
* At $y=hu$ after division by $h^5$ the nonzero radial solution has profile proportional to $B^5/C^4$, again with opposite radial curvature. There is a negative peak on $(-\infty,c)$, a positive peak on $(b_1,b_2)$ and a negative trough on $(b_2,b_3)$. They exhaust the degree-three numerator of the logarithmic derivative. Thus we have another maximum and two other Morse points.
* At $v=h^2/t$, $Y=t^2 y/h^9$ divide by $h^{27}$ to obtain
$$
 \alpha+\beta+\gamma=-Y^3+v^5Y^4-v^9Y^5 .
$$
In logarithmic coordinates for $|Y|,|v|$ require $\beta=-9\gamma/5$, $\alpha=11\gamma/15$. These ratios determine unique magnitudes by linear independence of exponent differences. Take both $Y,v>0$ so $\gamma<0$. The log Hessian is
$$
 \gamma\begin{pmatrix}14/5&9\\9&36\end{pmatrix},
$$
negative definite. This gives the seventh maximum among twelve central witnesses.

At the new center $w=-1/t$, $r=-t^2 y$, the bottom angular term has constant value 1 at zero, the middle vanishes to order five, and the top is $-(1+cw)w^9$. Replace $-w^9$ by $\ell^9 B_9(w/\ell)$ where $B_9$ has leading coefficient $-1$ and comes from the first model $F_5$ in [13-odd-cone](13-odd-cone.md) with angular degree nine. The same argument works for $r=9$ in the paper's one-pair test since $5<4(2j+1)/(j+1)<10$ for $1\le j\le3$. Add the corresponding middle correction $\ell^{9/2}A_9(w/\ell)$ of angular degree at most four. The bottom constant and top factor are absorbed by positive normalization as in that note. At $w=\ell u$, $r=\ell^{-9/2}R$ the limiting first model has eight maxima and sixteen simple critical points by the same determinant and degree proof. Indeed the eliminated polynomial has degree at most sixteen and $B_9'$ has eight simple real roots with positive critical values. The order-five old middle disappears there, and the new correction vanishes on the earlier compact neighborhoods. All angular coefficients homogenize since their degrees are at most twice the corresponding spatial degrees.

The transition on the actual hyperboloid now works by adjoining the two homogeneous terms with coefficients $\epsilon,\epsilon^2$ as in [13-odd-cone](13-odd-cone.md). This gives $14+12+16=42$ real Morse points and $5+7+8=20$ maxima. The new angular top has simple roots and nine simple real derivative roots. Eight are supplied by the insertion, and one by Rolle between zero and $-1/c$ in the limiting product. Thus [13-odd-transfer](13-odd-transfer.md) applies without change to the extension in degree five. Take $Q=H$. The origin adds one off-surface Morse point and the extension gives $5^2-5+1=21$ simple escaping directions with positive radial curvature. In all there are $42+1+21=64$ points. A final small generic perturbation gives the usual full Bézout conclusion.
