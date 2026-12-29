# [1983-5](../../../catalog/1983/1983-5.json) · Tilted transfer for degrees one modulo four

29 December 2026. Candidate extension of [13-twentyfour](13-twentyfour.md). For $n=2m+1\equiv1\pmod 4$, $n\ge9$, the all-real ternary bound of [13-next](13-next.md) increases by one, to
$$
 2m^3+m\binom m2+2\binom m3+m^2+m/2+1.
$$
This gives 179 in degree nine. We give the weighted angular construction and the general transfer separately.

## Universal cubic step

In this section $n\ge9$ is odd, $k=n/(n-1)$. Generalize the tilted strip problem of 13-twentyfour to
$$
 V=y+ux,\quad h=(1-pV)(1+qV),\quad
 P_0=y^{n-2}/(n-2)+ay^{n-1}+y^n B(t),\quad
 B(t)=3+3t-t^3,\quad t=x/y .
$$
Put $z=1/y$, $D=1+ut$, $H=(z-pD)(z+qD)$, $C=z^2/(n-2)+az+B$, so $P_0=C/z^n$. We need ten real Morse stationary points of $P_0/|h|^k$ with $zDHC\ne0$, including three useful ones: negative maxima or positive minima with $H>0$. The same derivative calculation in $z/D,t$ as there gives the equations
$$
 N=-u(z^2+(n-1)az+nB)+DB'=0,\qquad
 R=H(z^2+(n-1)az+nB)-k((q-p)zD-2pqD^2)C=0.
$$
For $H>0$, the tests are
$$
 zD(N_zR_t-N_tR_z)>0,\qquad C(DN_t+uzN_z)<0.
$$
Here partials on $N,R$ use $z,t$ as independent variables.

Choose
$$
 \alpha=4/\sqrt{5(n-2)},\qquad
 \beta_0=4\sqrt{5(n-2)}/3,
$$
$\beta$ slightly below $\beta_0$, and $\gamma>0$ sufficiently small. For $U>0$ small set
$$
 u=-U,\qquad a=\alpha U^{-3/2},\qquad
 p=\beta U^{-3/2},\qquad q=\gamma U^{3/2}.
$$

### Four points

At fixed $t$, $z=U^{3/2}s$, the equations tend to $B'=0$ and
$$
 -\beta\big[(s+\gamma)((n-1)\alpha s+nB)-k(s+2\gamma)(\alpha s+B)\big]=0.
$$
At either $t=\pm1$, $B>0$. There are two simple roots in $s$, one with $s/\gamma\to-(n-3)/(n-2)$ and the other tending to $-(n-k)B/((n-1-k)\alpha)$. Both keep $zDHC\ne0$ for small fixed $\gamma$, then small $U$. At the second root for $t=-1$, $s<0$, $H>0$, $C<0$ and the $s$ derivative of the second equation is positive. Since $B''>0$ both tests hold.

### Six further points

Use $T=Ut$, $Z=U^{3/2}z$. Write $D=1-T$ and $C_0=Z^2/(n-2)+\alpha Z-T^3$. The limits of $U^2 N$ and $U^6 R$, the latter restricted to the zero set of the former, are
$$
 N_0=Z^2+(n-1)\alpha Z-T^2(3+(n-3)T),\qquad
 R_0=ZD\,[3T^2(Z-\beta D)+k\beta C_0].
$$
The tests above apply with the limiting variables and $u$ replaced by $-1$ whenever the indicated signs are strict. In the determinant test restricting $R_0$ to $N_0=0$ leaves its derivative along that curve unchanged. On this curve
$$
 C_0=(T^2(3-T)-\alpha Z)/(n-2).
$$

First take $Z=-\zeta$ with $\zeta$ the larger root of
$$
 \zeta^2-(n-1)\alpha\zeta=T^2(3+(n-3)T).
$$
This root is positive and simple on $[-1/2,4]$ since the right side is at least $-(n-3)/8$ and $(n-1)^2\alpha^2>(n-3)/2$. The bracket in $R_0$ becomes $3T^2\beta\zeta (F(T)-1/\beta)$, where
$$
 F(T)=\frac{T-1}{\zeta}+\frac{k C_0}{3\zeta T^2}.
$$
Here $C_0>0$ until $T=4$, where it is zero and $\zeta=4\sqrt{5(n-2)}$. Indeed for $T>3$ a zero requires
$$
 \alpha^2=T^2(T-3)^2/((n-2)(2T-3)),
$$
strictly increasing there, and the sign change at four is simple by substitution in the quadratic with simple positive root.

We have $F(4)=1/\beta_0$ and $F'(4)<0$. For the latter, writing $f=(T-1)/\zeta$, the condition $N_0=0$ implies at $C_0=0$ that
$$
 C_0'=(C_0)_Z\,\zeta^2 f'/(T-1)
$$
along the curve (use $D(C_0)_T-Z(C_0)_Z=0$ there). Thus $f'(4)>0$ since $(C_0)_Z<0$, and $F'(4)=-(k-1)f'(4)$ since $(C_0)_Z\zeta=-3T^2(T-1)$ there.

At $T=1$ we have $F(1)<1/\beta_0$: use $\zeta\ge(n-1)\alpha$ to bound $\beta_0F(1)$ by
$$
 \frac{n}{9(n-1)(n-2)}\left(\frac{10(n-2)}{n-1}+16\right)<1.
$$
Also $F(-1/2)<0$. Indeed $\zeta\le(n-1)\alpha$ there for $n\ge9$, and $\zeta F$ is at most
$$
 -3/2+7n/(6(n-1)(n-2))+64n/(15(n-2)^2)<0 .
$$
Since $F$ diverges positively on both sides of zero, choosing $1/\beta$ slightly above $1/\beta_0$ forces four solutions, one in $(-1/2,0)$, one in $(0,1)$ and two in $(1,4)$ with the last arbitrarily close to 4. All avoid $ZDC_0=0$ and $Z-\beta D\ne0$ by the bracket.

On the positive branch $Z>0$ there is one further solution in $0<T<1$: the bracket divided by $3T^2$ tends at zero to $-\beta+k\beta/(n-1)<0$ and is positive at one. Here $C_0>0$ since
$$
 \alpha Z\le T^2(3+(n-3)T)/(n-1)<T^2(3-T).
$$
All five roots just obtained are simple. Indeed the bracket is affine in $Z$ after the on-curve substitution for $C_0$. Its product over the two roots of the monic quadratic has degree at most seven, with nonzero degree-seven term from $(3T^2)^2[-T^2(3+(n-3)T)]$. The product is divisible by $T^2$ at zero from the branch $Z=O(T^2)$. This exhausts the degree, counting roots on either branch with multiplicity.

The two descending crossings on the larger-$\zeta$ branch in $(0,1)$ and near 4 are useful. There $Z<0$, $C_0>0$ and $Z-\beta D<0$, hence the limiting sign of $H$ is positive. The determinant test follows from $(N_0)_Z<0$ and $F'<0$, since $R_0$ carries the factor $ZD$. For the second test $D(N_0)_T-Z(N_0)_Z$ is negative on $(0,1)$ and equals $-56$ at four.

Finally $T=-3/(n-3)$, $Z=0$ gives a sixth transverse solution from the prefactor in $R_0$. Indeed $(N_0)_T\ne0$ there and the bracket divided by $\beta T^2$ equals $-3D-kT\ne0$. For small positive $U$ the continued solution has $zDHC\ne0$: $D,C_0$ stay nonzero, and at $z=0$ the actual $R$ equals $pqD^2 B(2k-n)\ne0$ nearby, while at $H=0$ the coefficient multiplying $C$ in $R$ is nonzero. This completes the ten-point step.

## Raising angular degree and gluing

Fix the ten-point parameters. For $n=2m+1$, replace $B,A=a$ by
$$
 B_* = B\prod_{j=1}^{m-1}\big((1+\ell_j t)^2+\rho_j\ell_j^2 t^2\big),
 \qquad
 A_* = a+\sum_{j=1}^{m-1}\eta_j\sqrt{K_j\ell_j}\,t^{j+1},
 \qquad K_j=\prod_{i<j}(1+\rho_i)\ell_i^2 .
$$
Use $\ell_j=\delta^{s_j}$, $1=s_1<s_2<\cdots<s_{m-1}$ all sufficiently close to 1, with $\delta\downarrow0$. Choose the constants $\eta_j$ of sign $(-1)^{j+1}$ large in magnitude and $\rho_j>0$ sufficiently small as in the [paper](../paper.tex), first layer, one pair. Also subtract from the polynomial the ordinary degree-$n$ Taylor polynomial at zero of
$$
 M\delta^{3(n-2)/2}h^k
$$
for a fixed sufficiently large positive $M$. The ten finite points persist. There are two further types of scales.

* Put $r=2j+1$, $t=T/\ell_j$, $y=v\ell_j^{r/2}/\sqrt{K_j}$. For $T,v\ne0$ both $x,y$ tend to zero. Dividing by $(\ell_j^{r/2}/\sqrt{K_j})^{n-2}$ gives the smooth limit, before the Taylor adjustment,
$$
 v^{n-2}/(n-2)+\eta_j T^{j+1}v^{n-1}+T^r P_\rho(T)v^n,\qquad
 P_\rho=-((1+T)^2+\rho_jT^2).
$$
For example the other terms of the middle coefficient vanish since for $i<j$ their relative scale is $\sqrt{\ell_j/\ell_i}\prod_{i<l<j}(\ell_j/\ell_l)$ up to constant, and for $i>j$ it is $\sqrt{\ell_i/\ell_j}\prod_{j<l<i}(\ell_l/\ell_j)$. The radial scale has exponent $(j+1/2)s_j-\sum_{i<j}s_i\ge3/2$ in $\delta$. For the weighted function remove the constant part of the Taylor adjustment before this division. Its remaining effect tends to zero since it is bounded on these charts with all fixed-order derivatives by a constant times
$$
 \delta^{3(n-2)/2}
 (\ell_j^{r/2-1}/\sqrt{K_j})^{n+1}
 (\ell_j^{r/2}/\sqrt{K_j})^{-(n-2)} .
$$
The exponent at $s_i=1$ is $(n+1)/2>0$ and remains positive.

This limiting function has four simple stationary points including two maxima. In the notation of the one-pair proof there, $L=rP_\rho+TP_\rho'$, $k_0=(n-1)/(j+1)$, $h_1=(j+1)^2\eta_j^2$; the angular equation gives $1/v=-T^j L/((j+1)\eta_j)$. The scalar equation is
$$
 L^2-h_1 T(k_0L-nP_\rho)=0.
$$
At $\rho_j=0$, after dividing by $h_1$, for large $h_1$ there are three simple roots near $0,-1,-\gamma_1/(\gamma_1+2k_0)$, $\gamma_1=k_0r-n>0$, and the fourth is simple at scale $T/h_1\to-(\gamma_1+2k_0)/(r+2)^2$. They persist for small positive $\rho_j$, when $TL\ne0$. The two near $0,-1$ are maxima by the determinant and first-entry tests of the paper ($n<k_0r<2n$). Taking $M$ large makes all these values negative after replacing the constant.

* With $x$ fixed nonzero, put $y=\ell_j Y$, $l=n-2j-3$. Divide the weighted function by $K_j\ell_j^{n-r}$. For $Y\ne0$ obtain
$$
 -x^r Y^l ((Y+x)^2+\rho_j x^2) / |h_0|^k,\qquad h_0=(1-pux)(1+qux).
$$
The terms from $A_*-a$ are negligible: with all exponents set to 1 they have order $\delta^{n-5/2}$ against $\delta^{n-3}$, a strict comparison that survives small changes. The same holds for the lower term, the constant $a$ term and the Taylor adjustment. At $Y=xw$, the $w$ equation is stationarity of $w^l((w+1)^2+\rho_j)$. It gives two simple nonzero roots near $-1,-l/(l+2)$ when $l>0$ and one when $l=0$. None gives zero value. The remaining factor $x^n/|h_0|^k$ has two simple stationary points outside $h_0>0$, by $(n-1)h_0-xh_0'=0$, which is positive at both zeros of $h_0$ and negative at both infinities. These points are used only for reality.

All scale limits apply on compact neighborhoods and are disjoint: the second group has nonzero limiting $x$, the first collapses to the origin, and different $j$ have separated $t$ scales. Together with the ten finite points they supply
$$
 10+4(m-1)+4(m-2)+2=4(n-1)
$$
real Morse points, with at least $3+2(m-1)=n$ useful ones.

Now suppose $n\equiv1\pmod4$. The polynomial before the adjustment has lowest terms in weights $(n-2,n)$ equal to $y^{n-2}/(n-2)-K x^n$ for some $K>0$. Glue the precursor from the assembly of the paper just before its final $F_n$ step. It has this highest weighted part after positive rescalings, and $(n-1)(n-3)/2$ witnesses of maxima. We can and do take it with $(n-1)(n-3)$ real Morse points: perturb the linear coefficients slightly preserving the witnesses. The gradient has degree zero at infinity, seen on the dilated unit circle $(R^{n-2}x,R^n y)$ by rescaling the two gradient components separately to their top pair proportional to $(-x^{n-1},y^{n-3})$. Thus each extremum needs a balancing saddle. The complex upper bound follows by substituting the powers $(x,y)=(v^{n-2},w^n)$ in the two partial equations and applying Bézout in degrees $(n-1)(n-2),n(n-3)$, then dividing by $n(n-2)$ since each selected point may be taken off the axes by generic linear perturbation. The top pair of pure powers excludes solutions at infinity.

Use weighted gluing exactly as in 13-twentyfour with weights $(n-2,n)$, total $n(n-2)$. After dividing by $|h|^k$ the adjusted constant has remainder of weight at least $(n+1)(n-2)$, so the inner points persist with negative values. They give the required inner contribution. After the affine change $X=x$, $L=(2pqV+p-q)/(p+q)$, our resulting polynomial $P$ has
$$
 W=(1-L^2)^n/P(X,L)^{n-1}
$$
with $(n-1)(n+1)$ real Morse points away from zeros and poles, including $(n-1)^2/2+1$ positive peaks.

The binary top $P_n(t,1)$ again has $n-1$ simple real stationary points of positive values. Indeed on $V=1$ the original three points are from $DB'+nUB$. Two lie near $\pm1$ and the third at $Ut\to-3/(n-3)$ by scaling; all satisfy $D>0,B>0$. At $y=0,x=1/u$ the remaining multiple direction splits on the scales $y=\ell_jY$ by the second group above without the denominator: $x$ tends to the fixed negative constant $1/u$ and the $Y$ equations give $2(m-2)+1$ more points, all of positive value since $r$ is odd and $l$ even. All estimates on the Taylor term still hold. The top is nonzero at $V=0$ since $B(1/U)\ne0$, and gluing contributes only smaller ordinary degrees.

## Ternary transfer

Write $e=n-1$ and use the degree-$e$ ternary input of [13-next](13-next.md) with top
$$
 U_\lambda=-q^2+\lambda^2 T.
$$
Here $q,T$ are the ternary forms of that note, unrelated to the scalar and coordinate above. On its chosen projective line $Y=0$ choose a representative $p_0$ of a root of $q$. Normalize $T(p_0)=1$ by positive scaling of the height, choose $Z(p_0)=1$, and use the linear coordinate $X=dq(p_0)$ independent of $Y$ by simplicity. The degree-$m$ form $q$ on $X=1,Y=0$ has degree $m-1$ in $Z$ with $m-1$ simple real roots. Take
$$
 J=P^{\rm hom}(Y/\eta,X,\lambda Z),\quad
 P^{\rm hom}(u,v,w)=w^nP(u/w,v/w).
$$
Add a positive small multiple of $J$ to the even polynomial. As in 13-twentyfour we count stationary points of $U_\lambda^n/J^e$ for small $\eta>0$, then small $\lambda>0$, before choosing the multiplier. Positive peaks give maxima.

* On $Y=1$, $\eta^n J$ is close on bounded sets to the nonzero constant $P_n(1,0)$ with all fixed-order derivatives. The $(e-1)^2$ stationary points of the chart in 13-next persist, with the same useful count $B$ there. To justify the order of parameters, at $\lambda=0$ the off-curve points are nonzero Morse points and remain so for the quotient after taking $\eta$ small. Near each selected constrained point use $q=\lambda v$ as normal coordinate and divide by $\lambda^{2n}$ after removing the overall denominator scale. The limit at fixed $\eta$ is $(T|_{q=0}-v^2)^n$ over the $e$th power of the restricted scaled denominator. All constrained values are nonzero, so the claimed nonsingularity and signs follow first by closeness for small $\eta$, then persistence for small $\lambda$.
* On $X=1,Y=\eta t$ the denominator tends at $\lambda=0$ to $P_n(t,1)^e$. At $\eta=0$ the off-curve numerator is $(-q(Z,1,0)^2)^n$. The $m-2$ simple roots of $q'$ give nonzero Morse points with each of the $e$ stationary arguments of the denominator, none positive. At each of the $m-1$ finite roots of $q$ use $q=\lambda v$ again on this chart, solving for $Z$. At $\lambda=0$, then $\eta=0$, the limiting profile after division by $\lambda^{2n}$ is $(T(Z,1,0)-v^2)^n/P_n(t,1)^e$ with $T(Z,1,0)>0$ at the root. This gives $e$ more simple points per root including $m$ positive peaks. Thus there are $(e-3)e$ points with $m(m-1)$ useful.
* On $Z=1$, $X=\lambda L$, $Y=\eta\lambda x$ one has $q/\lambda\to L$ by the coordinate choice, $J/\lambda^n=P(x,L)$. The limit after overall rescaling gives $W(x,L)$, providing $e(e+2)$ points including $e^2/2+1$ positive peaks.

The scales remain separated: as $\eta$ tends to zero the first group has bounded coordinates on $Y=1$, the second on $X=1$ has $Y\to0$ with $Z$ bounded, and the last tends to $p_0$ for fixed $\eta$ as $\lambda\to0$. Thus the total count is unchanged from 13-next since $(e-3)e+e(e+2)=(e-1)e+e^2$, with an additional positive peak in the last group. Radial elimination, persistence of the old affine points and a final arbitrarily small generic perturbation finish the argument.
