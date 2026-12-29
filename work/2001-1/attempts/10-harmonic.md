# [2001-1](../../../catalog/2001/2001-1.json) · An exact separating quadratic in the harmonic chart

**Candidate lemma, 29 December 2026.** In [07-pocket](07-pocket.md) take a purely imaginary parameter $\kappa=i m$ with $m>2$, so the homogeneous quintic is
$$
      F=x^5+m^{-2}\Re(x+i y)^5.
$$
For a removable quartic term and arbitrary cubic and quadratic layers, thirteen affine components are impossible **when the two marked projective ovals are nested**. This imposes no reflection symmetry on the lower terms. The second section treats disjoint marks on part of this parameter range. The argument uses the topology and residue identity of [10-separation](10-separation.md) but replaces its numerical sign check by one explicit quadratic.

Write $t$ for direction and $s$ for spatial slope. The distinguished pairs have
$$
 t+s=\sigma m,\quad ts=1,\qquad \sigma=\pm1,
$$
or
$$
 t+s=0,\quad ts=1+\sigma i m,\qquad \sigma=\pm1.
$$
Indeed polarization requires $(1+is)^2(1+it)^2=-m^2$ and the same with $i$ negated, giving all four possibilities. Write $0<a<1$ for the smaller positive real root, so $a+1/a=m$. The two inner slopes $\pm a$ are in the gap $Q$ and the outer two $\pm1/a$ in $R$, by the bounded gap in 07-pocket.

Let the cubic term have binomial coefficients $(A,B,C,D)$. Its polar value $A+(2t+s)B+(t^2+2ts)C+t^2sD$ becomes
$$
 L_{\sigma}(t)=X+Yt+\sigma(U+Vt)
 \quad\text{or}\quad
 L_{\sigma i}(t)=X+Yt+\sigma i(V+(mY-U)t),
$$
respectively, where $X=A+C,Y=B+D,U=mB,V=mC$. The leading coefficient $k$ in 10-separation, with complementary spatial vector $(0,1)$, is
$$
    -\frac{1-t^2-2st}{m^2}
    =\begin{cases}
      (1+t^2)/m^2 &\text{real pair},\\
      -(1+t^2)/m^2 &\text{nonreal pair}.
    \end{cases}
$$
This follows by evaluating the fifth polarization on the two direction copies, the spatial vector and the two complementary copies.

Suppose the indicated arrangement occurs. As in 10-separation, every $kL$ is nonzero, with signs negative on the two inner angular slopes and positive on the outer ones. Write
$$
 L_+(a)=-x,\quad L_+(1/a)=y,\quad L_-(-a)=-z,\quad L_-(-1/a)=w
$$
with all four parameters positive. The separating quadratic $S$ is a positive linear combination (allowing zero coefficients) of
$$
    t^2-a^2,\quad t^2-1/a^2,\quad t^2\pm(1/a-a)t-1 .
$$
Indeed its two roots belong to the closed intervals $[-1/a,-a]$ and $[a,1/a]$, and the corner products generate those possibilities. The residue inequality holds for every sum of squares of real linear polynomials. Choose
$$
             J=(X+Yt)^2+(V+(mY-U)t)^2.
$$
This choice cancels either complex denominator via $J=L_iL_{-i}$. For $S=s_0+s_1t+s_2t^2$ the necessary inequality, divided by $m^2$, is
$$
 \sum_{\text{real }t}\frac{S(t)J(t)}{(1+t^2)L_{\sigma}(t)}
 -\frac4m\big[(s_0-s_2)V+m s_2 X+s_1(2mY-U)\big]\le0.
$$
The second term follows from $t^2=-1-i m$ at the two roots for $\sigma i=i$, summing the even part of $S L_{-i}$ and adding the conjugate.

Put $d=1-a^2$. Solving the real evaluations gives
$$
 2d(X,U,Y,V)=
 (-x-z-a^2(y+w),\ -x+z-a^2(y-w),\
 a(x+y-z-w),\ a(x+y+z+w)).
$$
In particular $X<0,V>0$, so the displayed inequality fails strictly at both even corner quadratics.

For $S=(t+a)(t-1/a)$ set $\delta=1/a-a$. Divide the left side by $2\delta/m>0$, obtaining
$$
 \frac{J(a)}x+\frac{J(-1/a)}w-
             \frac{2m}\delta (X-2V/m-\delta(2mY-U)/m).
$$
Drop the first term. Bound the second from below by
$4a(V-(mY-U)/a)-4a^2 w$
by completing the square. The resulting lower bound is
$$
 2[-m X/\delta+(2/\delta+2a)V+U]-4a^2w.
$$
Multiplying by $d^2$ gives the strictly positive expression
$$
 (6a^2-2a^4)x+4a^2y+(2+4a^2-2a^4)z+(2a^2+6a^4-4a^6)w.
$$
The remaining corner follows by reflecting $t\mapsto-t$ and interchanging $x,z$ and $y,w$. Thus no allowed $S$ satisfies the residue inequality.

This strict linear lower bound also extends locally to nearby leading forms at each fixed $m$. In the chart $\kappa=l+i m$ the same real-pair formula uses $U=mB-lC$, $V=mC-lD$. For the complex pair with $t+s=il$, $ts=1+i m$ the imaginary part instead becomes $V+lY+(mY-U)t$, so use this expression in the second square of $J$. Indeed $k$ still equals $\pm(1+t^2)/|\kappa|^2$ with the signs above, by polarization. The complex terms therefore remain linear in the four weights after cancellation, and the real interpolation map stays invertible. Move the marked slopes and the four monic corner products continuously. The dropped real terms remain nonnegative by the corner signs. For a mixed corner keep the same positive normalization and bound the surviving term with denominator $w$ by completing the square as above, retaining its continuously varying positive multiplier. The resulting linear lower bound has four strictly positive coefficients at $l=0$, and so does the complex contribution alone at the even corners. Positivity thus persists with no uniform separation required among the four positive weights.

## Disjoint marked ovals for $1/20\le a\le3/10$

I obtain the same conclusion for disjoint marks on this closed interval. Thus for
$$
         109/30\le m\le401/20
$$
the displayed homogeneous quintic with **any** cubic and quadratic layers, with the quartic removable, has at most twelve affine Hessian components. The certificate below works also in an open neighborhood of these homogeneous forms.

First both roots of $S$ may be taken in one of the intervals $[a,1/a],[-1/a,-a]$. Indeed the four distinguished real directions are saddles in this case. There are exactly two changes of label in the cyclic sequence of real discriminant roots, as in 10-separation. In particular the definite nodes form a single block. Every limit of a definite node must have nonsplit leading cubic or lie at an endpoint where that cubic has a multiple root. To see this, suppose instead it is split with three distinct real factors. No singular point then lies at infinity. The Hessian of the directional cubic in the affine plane, with the quartic removed from the quintic, is the Hessian of its leading part. This is indefinite off the origin by the model $X^3-3XY^2$. Thus the limiting singular point is the origin and the entire directional cubic is its leading part.

The determinant sextic must be strictly negative there. Otherwise, using this direction as first basis vector, its first diagonal entry vanishes to third order and its off-diagonal entry vanishes at the origin. The determinant would be singular with quadratic part of rank at most one, contrary to the ordinary solitary node condition. Over this strictly negative neighborhood the incidence direction is a smooth angle by the implicit function theorem. At the origin its leading variation is a nonzero multiple of the split cubic. Its gradient has local index $-2$ by the same model and homotopy on a small circle. The nearby generic incidence functions must therefore have saddles in the same connected patch as the definite node. This is impossible by the separation into an exterior without extrema and inner spheres without saddles. At the four distinguished endpoints the singularity at infinity is an ordinary saddle by $kL<0$. One must also rule out a limit of definite nodes in the affine chart.

At an endpoint the affine Hessian of $h_v=60k UV^2+b V^3$ has negative determinant for $V\ne0$. At $V=0$ there is no stationary point by the nonzero $U$ derivative $6L$. This excludes an additional limit of definite nodes. Since the cubics at $0,\infty$ have three real factors, the whole definite block lies between a consecutive pair of distinguished directions enclosing a nonsplit interval, after taking a subsequence. Choose the roots of $S$ immediately to either side of that block, tending to its first and last definite directions. Reflection lets us use the positive interval.

Write $a$ temporarily as $a/b$ with $0<a<b$, $h=ab$, $d=2(b^2-a^2)$, $m=(a^2+b^2)/h$. The four real directions are $t_i=a/b,b/a,-b/a,-a/b$, in this order. Set
$$
  (x,y,w,z)_i=-L_{\sigma_i}(t_i)>0,\qquad
  \beta=1+i m,\quad A=d(X+iV),\quad B=d(Y+i(mY-U)).
$$
Here the tuple means the four evaluations, denoted collectively by $\xi$. Explicitly
$$
 \begin{aligned}
 A&=-b^2(x+z)+a^2(y+w)+i h(x+z-y-w),\\
 B&=h(x-z-y+w)+i\{(a^2+b^2)(x-z-y+w)+b^2(x-z)-a^2(y-w)\}.
 \end{aligned}
$$
Use the complex linear polynomials $f=A+tB$ and $g=tA-\beta B$, and choose
$$
 H=(f,g)^t,\qquad K=\begin{pmatrix}r&v\\\bar v&c\end{pmatrix}>0,\qquad
 J=H^* K H .
$$
Conjugation here acts only on coefficients. The real quadratic $J$ is a sum of squares. The same $K$ must work for all three corners
$$
 S=-(bt-a)^2,\quad -(bt-a)(at-b),\quad -(at-b)^2.
$$
These generate all the required negative products up to positive scaling. At the two complex roots $t^2=-\beta$ one has $g=tf$ and $f=d L_i$. Hence the nonreal contribution to the residue inequality, after division by $m^2$, is the linear functional
$$
 C(\xi)=\frac{4d}{m}\Im\left[
 S\big((r+vt)\bar f+(\bar v+ct)\bar g\big)\right]_0 ,
$$
where the subscript denotes the constant remainder modulo $t^2+\beta$. Indeed $1+t^2=-i m$ and the two roots cancel the odd part before adding the conjugate pair. For real directions write $\rho_i=-S(t_i)/(1+t_i^2)\ge0$. Thus we need only show strict positivity of
$$
 C(\xi)+\sum_{\rho_i>0}\rho_i\frac{H(t_i,\xi)^*K H(t_i,\xi)}{\xi_i}.
$$
For each corner independently choose a trial vector $u$ with $u_i>0$ on the active indices $\rho_i>0$. The expression is bounded below by its linear support
$$
 C(\xi)+\sum_{\rho_i>0}\rho_i
 \left(\frac{2\Re H(t_i,u)^*K H(t_i,\xi)}{u_i}
       -\xi_i\frac{H(t_i,u)^*K H(t_i,u)}{u_i^2}\right).
$$
This is the nonnegative square with vector $H(t_i,\xi)-(\xi_i/u_i)H(t_i,u)$ subtracted from each numerator. The trial vectors and matrices were found numerically by maximizing the lower bounds on the positive simplex. Only their exact rounded values enter the proof.

Run **python3 work/2001-1/experiments/10-harmonic.py** with assertions enabled. All 22 panels pass. Each row lists $a,c,\Re v,\Im v$ and the three successive trial vectors in the stated coordinate order. Set $b=10000,r=10^6$ and interpolate consecutive rows linearly with parameter $s\in[0,1]$. Positive definiteness of $K$ and positivity of the required trial entries follow by convexity and the endpoint tests. The code checks all four coefficients of each linear support after multiplying by
$$
       h^4(a^2+b^2)\prod_{\rho_i>0}u_i^2.
$$
Specifically, for $t_i=T/D$ in the given representatives the routine real uses $j=h/D$ and returns $h^2H(t_i,\xi)$, while $W=-D^2 S(T/D)=(a^2+b^2)\rho_i$. The routine nonreal uses $h\beta$ in Gaussian integers and multiplies the bracket inside $S$ by $h$. An even monomial of degree $2k$ in this product times $S$ receives the multiplier $4d h^{4-k}(-h\beta)^k$ before taking imaginary part. This implements precisely the necessary scaling.

Each resulting polynomial in $s$ has degree at most 25. For example $h^2H$ has degree at most six before inserting a trial vector, $W$ at most four, and the Hermitian matrix adds one. The complex bracket scaled by $h$ has degree at most five before multiplying by $S$, then the even reduction adds at most ten. At most six more degrees arise from the trial denominators. Newton interpolation at $0,\ldots,25$ and the substitution $s=q/(1+q)$ give strictly positive coefficients after multiplication by $25!(1+q)^{25}$, including the two endpoints. All operations use integers. Thus each of the three linear supports has only strictly positive coefficients for the common test $J$, contradicting the residue inequality.

The certificate is strict on a compact parameter interval. For nearby leading quintics the real evaluation map remains invertible. Use the same Hermitian test with $f=d L_i$ for the moving complex pair and $g$ the remainder of $tf$ modulo its moving monic quadratic. Then $J$ still cancels the complex denominators and the resulting linear supports vary continuously, with the same inactive indices when the corner factors are moved with the real slopes. The preceding split-cubic argument and the four-direction structure persist. This proves the open extension.
