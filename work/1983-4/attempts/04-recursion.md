[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate recursive angular construction

## Arbitrary steps in a range

This generalizes the reciprocal quadratic argument of [04-seed](04-seed.md). Define
$$
 R(2)=0,\qquad R(2r-1)=R(2r)=R(r)+\binom r2\qquad (r\ge2).
$$
For $n\ge2$ and $0<d<1$ there are simple real affine lines with rows
$$
 (\cos t_k,\sin t_k,c_k),\qquad t_k=k\pi/(n-d),\quad 0\le k<n,
$$
having signed excess $(-1)^n R(n)$. They have distinct directions. For odd $n$ the sign can be reversed by negating every offset and sending both coordinates to their negatives. For even $n$ the signed projective count equals the affine count because the infinity hits are simple. For odd $n$ we adjoin the infinity line $W$ as an input, using the homogenizing coordinate as its factor, to interpret the affine count projectively.

### Induction and chart

Two lines give zero. For $n>2$ write $r=\lceil n/2\rceil$, $l=\lfloor n/2\rfloor$. The even indices give $r$ old lines $A$ with the required directions at parameter $d'=r-(n-d)/2$, again strictly between zero and one. Choose their offsets inductively for signed count $(-1)^r R(r)$. We use $W$ as a reference transversal throughout. Parametrize it by $(\sin t,-\cos t,0)$.

Take old row zero as temporary infinity, evaluating it as $1$. By translation in the initial chart we can suppose $c_0=0$. Use coordinates $(x,Y)$ via the homogeneous vector $(1,x,Y)$, so $W$ is $Y=0$ and its abscissa is $x=-\cot t$. Each remaining old row has positive $x$ coefficient. Upon normalization and scaling the old offsets we have factors
$$
 x-a_j-\rho b_jY,\qquad a_j=-\cot(2j\pi/(n-d)),\quad 1\le j<r.
$$
Here all $b_j$ are distinct by simplicity including the row zero. A shear $x\mapsto x+cY$ ensures they are nonzero. The positive scale $\rho$ is chosen last. In this chart, the product of these factors and, **only when $r$ is odd**, $Y$ has signed count $(-1)^r R(r)$. This follows from the projective interpretation above. No sign is lost since all normalizations and the scale are positive.

### Adding lines

The odd-index hits are
$$
 x_i=-\cot((2i-1)\pi/(n-d)),\qquad 1\le i\le l.
$$
Choose $\varepsilon>0$ sufficiently small, then $\rho>0$ sufficiently small, and put
$$
 D_i=1+x_i^2+\varepsilon,\qquad M_i=(x-x_i)/D_i.
$$
The $r$ new factors $T$ will be $Y-M_i$ and, **only when $n$ is odd**, $Y$. A positive $x$ normalization of the desired original row gives $x-x_i-D_iY$, so we must multiply the final count by $(-1)^l$.

For $i<j$ write $s=i+j$. The crossing has
$$
 X_{ij}=\frac{x_i x_j-1-\varepsilon}{x_i+x_j},\qquad Y_{ij}=-\frac1{x_i+x_j}.
$$
The denominator is negative for $s\le r$ and positive otherwise, by cotangent addition and $0<d<1$. At $\varepsilon=0$ the abscissa is $-\cot(2(s-1)\pi/(n-d))$. For $s\le r$ this is $a_{s-1}$ and the perturbation moves it strictly to the right. For $s>r$ reduce the argument modulo $\pi$ to get numerator index $2(s-1-r)+(2r-n+d)$, strictly between $2(s-1-r)$ and $2(s-r)$. This already lies in an open gap. Consequently the crossing lies after exactly
$$
 g=s-1-r\mathbf1_{s>r}
$$
old limiting abscissas. At an axis crossing of graph $i$, if present, $g=i-1$.

### Signed terms

At a graph pair the other graph factors times their positive denominators are given by evaluating
$$
 Y(1+t^2+\varepsilon)+t-x=Y(t-x_i)(t-x_j)
$$
at their respective $x_k$. Including the axis if present, the remaining new product has sign
$$
 (-1)^{j-i-1}(\operatorname{sgn}Y)^{r-2}.
$$
There is no triple. At an axis crossing the remaining new product has sign $(-1)^{i-1}$. The old product has sign $(-1)^{r-1-g}$ at each of these points for small $\rho$. Combining with the minus sign in the sweep formula shows every new pair contributes $(-1)^r$. In particular when $s>r$ the sign change $(-1)^{r-2}$ exactly compensates for the shift of $g$ by $r$.

All old pair crossings escape to unbounded height as $\rho\downarrow0$ since the $a_j$ are distinct. New slopes are finite and distinct, old slopes have magnitudes diverging, and new crossings stay clear of the limiting verticals. This proves simplicity. Old pair contributions are preserved, since the new product there has the sign of $Y^r$. The $r$ mixed terms on each old line alternate. Indeed the other old factors have fixed signs near these crossings and the new factors restrict to affine functions of $Y$ of strictly positive derivative along the old line. For even $r$ they cancel. For odd $r$ their sum equals the former crossing contribution with $Y=0$, since the first term in increasing $Y$ has $r-1$ negative new factors besides the crossing factor and all vertical derivatives of new factors equal one. This proves preservation of the full old signed count. The sweep is on $2r-1$ lines, so initial gaps cancel.

Finally $(-1)^l(-1)^r=(-1)^n$, as needed. The lines have precisely the prescribed directions by the freedom to choose each $c_k$. This completes the induction.

### Scope

This is an elementary recursive lower bound for affine straight lines, subject to independent verification. For odd $n$ the resulting arrangement has $W$ as an input in projective form. As $d$ tends to one the last and first angular hits approach one another. The recursion above is proved for $0<d<1$, so transferring it to the exact grids of [04-seed](04-seed.md) requires a separate endpoint argument. An additional step aligning parallel pairs would improve the affine count for even $n$. No prior-art or optimality claim is intended.

## The split endpoint $d=1$

In fact the same result holds for the angles $k\pi/(n-1)$, $0\le k\le n-1$, with just $0,\pi$ replaced by $u,\pi-u$, for every sufficiently small $u>0$. Keep these endpoint replacements throughout the induction, without requiring any uniformity of offsets. Rotate all normals by $-u$ at each current step to decone row zero. Thus all cotangent arguments in the proof above are reduced by $u$, except for the final angle which becomes $\pi-2u$.

For odd $n=2r-1$ the old directions are exactly the same split endpoint grid at size $r$, so induction applies. For even $n=2r$ they are the $d'=1/2$ grid of size $r$ with just the first normal tilted to $u$ before the rotation. This preserves the old count for sufficiently small $u$ by strict simplicity and continuity of directions and triple signs. Choose $\varepsilon$ small first, then $u$ sufficiently small, and $\rho$ last.

For odd $n$ the extra old root is $a_{r-1}=\cot(2u)$. For $s<r$ the same rightward displacement holds at $u=0$ and persists. For $s=r$ the unperturbed crossing at positive $u$ equals $a_{r-1}$ exactly, with $x_i+x_j<0$, hence it moves beyond the last old hit as required. For $s>r$ the limit at $u=0$, $\varepsilon=0$ is $a_{s-r}$ and the perturbation moves it left, giving precisely gap $s-1-r$. For even $n$ the extra root is instead $x_r=\cot(2u)$. Pairs not involving this root obey the same argument as for $0<d<1$, since the reduced index for $s>r$ differs from $2(s-1-r)$ by exactly one. For $j=r$, the crossing tends to $x_i$ as $u\to0$ and has negative height, giving gap $i-1$ as required. All sign arguments now carry over. This proves the endpoint version from the same two-line base.

In particular the prescribed $F_m$ grid for even $m\ge2$ has an oriented seed of magnitude $R(m+1)$ by the chart conversion of [04-seed](04-seed.md), with $u=\arctan h$. For $N=2q\equiv2\pmod4$ the aligned step therefore gives $M(N)\ge R(N)+(q-1)/2$. For $4\mid N$ take the $q$ old lines with directions $k\pi/(q-d)$ at a fixed sufficiently small $d>0$ (no split endpoint needed), and rotate to interlace the balanced columns. The balanced construction then gives $M(N)\ge R(N)+q/2$ for $N\ge8$. Together the even bound is $R(N)+\lfloor N/4\rfloor$.
