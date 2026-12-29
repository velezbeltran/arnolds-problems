# [2001-1](../../../catalog/2001/2001-1.json) · Comparing arithmetic and geometric means of direction roots

Candidate partial exclusion, 29 December 2026. Use the normalization in [06-christoffel](06-christoffel.md). In a neighborhood of the following compact family of the three highest layers, **every quadratic and lower part gives at most twelve affine Hessian components**, allowing singular curves.
$$
 F_5=x^5-\Re(z^5/\kappa^2),\quad F_4=0,\quad
 F_3=X x^3+\Re((u-iV)z^3/\kappa),\quad z=x+iy,
$$
$$
 \kappa=l+im=543+50i,\qquad X=-376/25,\qquad V=1/2,\qquad -3\le u\le -2.
$$
This includes the second example of 06-christoffel. The point of the method is that the quadratic can be eliminated at two test directions by opposite one-sided bounds on the residual discriminant. This yields a product constraint independent of the residue moments.

## Support by critical point type

Pass to a convergent sequence of the top three layers targeting a member of this family, assuming at least thirteen components. The rescaling argument of 06-christoffel handles unbounded quadratic parts, so assume a fixed limiting quadratic. For the directional cubic write
$$
 G/20=h+(3/10)\Re(Lz)+q,\quad
 h=x^3+\Re(bz^3),\quad b=-(1+it)^2/\kappa^2,\quad
 L=X+(u-iV)(1+it)^2/\kappa .
$$
Here $q$ is a real quadratic in the direction. Set $M=l^2+m^2$. Denote the covariants of [10-collisions](10-collisions.md) by $U,J,\delta$ (there $J$ is called $V$), and use $U,J,h$ evaluated at $(\Im L,\Re L)$. Then
$$
 a=M^2 U,\quad J^2-4U^3=\delta h^2,\quad
 D\propto\delta T,\quad T=h^2+2J w+\delta w^2,\qquad
 w=(27/4)(10/3)^3 q^2.
$$
In particular $\delta T=(J+\delta w)^2-4U^3$. The factors $3/10$ have been absorbed in $w$ by homogeneity.

The four real distinguished directions are
$$
 -34,\quad -16,\quad 25-\sqrt{1167},\quad 25+\sqrt{1167},
$$
with labels $+,-,-,+$ by the signs of $X+\sigma(u+Vt)$ for $\sigma=-1,-1,1,1$ respectively. All eight distinguished weights are defined. At the first direction, with $k=1157/M$ and $\lambda=X-u+34V$, one has $3k\Im L+\lambda\Im b\ne0$. Thus no second singularity occurs there, and $D$ is not identically zero as in 06-christoffel. By the same smoothing, exterior cost, and four nonreal directions as there, the nearby generic matrices must have eleven projective ovals, twenty real directional roots and four nonreal ones. After selecting the eight distinguished continuations, the remaining sixteen roots approach the zeros of $T$ with multiplicity. Let $H_j$ denote the limiting distinguished sum of $\mu t^j$, $\mu=(1440/M)A/B$.

The octic $a$ has three variations on each ray and changes sign successively from negative at zero to positive at $\pm1$, negative at $-20,40$, then positive at both infinities. Thus its six real zeros are simple. Use the switch argument in 06-christoffel. A label switch across the central negative interval would permit the sign test $S=-t(t+20)$ opposite to all real labels. This would require $-H_2-20H_1\ge0$, false. The only switches are therefore across the negative intervals containing $-20$ and $40$. Thus on the nearby sequence the positive labels are precisely those outside $[-20,40]$. No residual root can limit to $a=0$. Indeed $S=-(t+20)(t-40)$ has sign opposite to all real labels and is nonzero at every octic root. The bounded distinguished sum for $S(1+t^2)$ bounds each absolute residual term, whereas $|\mu|=1/\sqrt a$ in the corresponding generic normalization.

In fact **no positive residual label is possible**. In either outer portion where $a>0$, the arc from its octic endpoint up to the outer distinguished direction has $\delta>0$. There $J>0$ since at that distinguished direction $J=2(k\lambda)^3>0$ in the coordinates of 06-christoffel, and $J$ cannot vanish by its squared identity. There is no real affine critical point. To see this send the nonsplit cubic by a real substitution to $x^3+y^3$ and write the transformed linear part before the positive factor as $e x+f y$. A critical point would require $e,f\le0$, contrary to $J=e^3+f^3>0$ (the transformation multiplier is a sixth power). At the distinguished direction itself there is no real affine critical point by $k,\lambda>0$. The sole real critical point at infinity is nondegenerate and already selected. On the remaining arc through infinity $\delta<0$, so the split leading cubic has indefinite Hessian off the origin, and the origin is noncritical because $U>0$. Thus no definite singular point of the generic sequence can converge there. Here positive labels correspond to definite nodes by [10-wronskian](10-wronskian.md). In these arguments singular points cannot escape to spatial infinity except at a distinguished direction, by projective compactness.

## Two incompatible means

Consequently all sixteen limiting residual roots $t_i$ are in $(-20,40)$, with $a(t_i)>0$. The residue identity gives
$$
 \sum_i \frac{t_i^2}{\sqrt{a(t_i)}}=H_2<1/10.
$$
Throughout $[-20,40]$ one has $a(t)<550^2t^2$, hence $\sum_i |t_i|<55$.

At zero $\delta>0$, $U<0$, while at infinity $\delta<0$, $U>0$. With homogeneous evaluations in representatives $(1,0),(0,1)$, the squared identity gives
$$
 T(0)\ge -4U(0)^3/\delta(0),\qquad
 0<T(\infty)\le -4U(\infty)^3/\delta(\infty).
$$
Strict positivity of the latter follows from the root confinement and the positive constant coefficient. Hence
$$
 \prod_i |t_i|=T(0)/T(\infty)
 \ge \frac{(-a(0))^3(-\delta(\infty))}{a(\infty)^3\delta(0)}>4^{16}.
$$
This contradicts the arithmetic mean bound $55/16$. The subsequence argument gives uniformity over the whole compact family.

## Exact checks

Run [10-means.py](../experiments/10-means.py) with Python 3 and assertions enabled. It computes $M^2a$ and $M^8\delta$ with the argument $r$ of the octic denoting the first homogeneous coordinate. The coefficient signs in increasing order are $--++--+0+$. The point signs, no-second-singularity test and product test are polynomials in $u$ of degrees at most two, one and six respectively. For the octic bound use degrees $(2,8)$ in $(u,t)$ and split at $-1,-1/10,-1/50,0$. Each positivity check uses Newton interpolation followed by strictly positive Bernstein coefficients on the stated interval.

For the moments use the two real distinguished quadratics and the complex one of 06-christoffel. In each algebra with $t^2-St+P=0$, reduce $(1+t^2)\lambda=g+ht$, multiply by $g+h(S-t)$, and clear the resulting scalar by its complex conjugate. Its squared norm has degree at most four in $u$. The code checks the product of the three denominators positive and both moment inequalities after multiplication by this product, using degree twelve. Thus the complex weights used above are also well-defined.

## The full two-dimensional space of cubic terms

The preceding estimate gives the same conclusion for all
$$
 (X,u,V)=(-376r/25,u,r/2),\qquad r^2+u^2=1.
$$
Normalization just fixes the spatial scale. For any nonzero member of the real span one can apply a positive spatial dilation and divide by its fifth power. The open neighborhood conclusion refers to this entire normalized family at once and still allows small nonremovable quartics.

First the linear spatial form in the directional cubic is nonzero at every real distinguished direction. Indeed for $r=0$ this is clear and otherwise vanishing would require
$$
 \Im\frac{(-376/25)\kappa}{(1+it)^2}=1/2 .
$$
At the four slopes this imaginary part is respectively in $(.23,.24),(-1.06,-1.05),(-12.2,-12),(.29,.30)$ by substitution (use $34.1613<\sqrt{1167}<34.1614$). At least one of the four polar values is strictly positive. For $r>0$ use the sum of the two outer values, for $r<0$ the sum of the two inner values. At $r=0$ both signs occur.

This also proves $D\not\equiv0$ without the first-direction test above. Near a positive distinguished direction there is no real singularity in punctured nearby fibers, by the definite node at infinity with nonzero parameter derivative and absence of any real affine critical point there. On the adjacent split side, if $D\equiv0$, a nonreal affine singularity must therefore occur at every direction. Send the leading cubic to $x^3-3xy^2$. The critical equations fix real values of $x^2-y^2,xy$, so each nonreal solution is purely imaginary. Hence the real constant $q$ is zero, and by Euler's identity the linear and leading parts both vanish on the nonzero critical vector. Thus $h(\Im L,\Re L)$ vanishes identically in the direction. This is impossible. The bihomogeneous leading cubic is irreducible, being quadratic in direction with nonsquare discriminant proportional to the squarefree leading Hessian, and primitive for the same reason. A rational spatial root would contradict this by Gauss's lemma.

The single marked oval is impossible by the exterior argument of [10-c4](10-c4.md) with the four reserved nonreal roots as in [10-separation](10-separation.md). For eleven ovals no polar can vanish, by the same cubic and quartic stationary-point argument of 10-separation, since the linear spatial form is nonzero at each mark. The disjoint arrangement requires four negative polar values, already excluded. Thus the ordered signs are $+,-,-,+$. Comparing the first two values shows $r>0$. Normalize $r=1$ by dilation. This forces
$$
                 -176/25<u<49/25 .
$$
The closed range $[-3,-2]$ has been dealt with above.

Write $S_b(t)=-(t+22)(t-b)$. The scaled octic is strictly negative at $-22$ and has at most two roots in $(-34,-16)$ by the [extended verification](../experiments/10-means.py). It is positive at both ends, so the first required switch occurs across this negative interval, also on the generic sequence. Since there is one more switch and it lies between the two distinguished directions $25\pm\sqrt{1167}$, one can choose $b\in[-10,60]$ on each nearby member to give $S_b$ opposite signs to the labels. Passing to a limit, one needs
$$
        \mathcal H(S_b)\ge0,\qquad \mathcal H(t^2 S_b)\ge0,
$$
where $\mathcal H(t^j)=H_j$ with the same degree-four convention.

* On $(-176/25,-3)$ and $(.0278,49/25)$, the latter expression is strictly negative at **both** $b=-10,60$, impossible by linearity.
* On $[-2,.0278]$ the signs at $1/20,1/4,40$ are $-,+,-$. There is at most one octic root in $(-10,1/20)$ and at most three in $(1/20,60)$. These bounds are exhausted between the two distinguished directions, by their positive signs. Thus there are exactly two choices of negative interval. But $\mathcal H(S_{1/20})<0$, so the switch must occur across the one containing 40. As before the two outermost positive octic arcs cannot contain positive residual labels, and the two negative intervals carrying the switches preclude all other positive residuals. Hence $\mathcal H$ must be nonnegative on all nonnegative quartics. In fact $H_4<0$ through $.0276$ and $\mathcal H(t^2(t+50)^2)<0$ from $.0276$ to $.0278$.

In the two outer tests sharing endpoints with the middle intervals, strict signs are needed only on the open subintervals. The cleared moment denominators and the strict numerator signs follow by degree-twelve Bernstein tests as before, allowing endpoint zeros only where indicated. For each variation bound the script takes the degree-eight Bernstein coefficients in the direction and then the degree-two Bernstein coefficients in $u$ of each one. Ambiguous signs can be chosen both ways. Omitting a zero cannot increase the variations. Descartes on the interval gives the bound, using four, one and three panels in $u$ respectively. This proves the extension.
