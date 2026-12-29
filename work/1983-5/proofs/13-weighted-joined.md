# [1983-5](../../../catalog/1983/1983-5.json) · Tilted transfer in the joined layer

29 December 2026. Candidate extension to the other odd residue class. For $N=2m+1\equiv3\pmod4$, $N\ge7$, the all-real ternary bound of [13-next](13-next.md) increases by one to
$$
 2m^3+m\binom m2+2\binom m3+m^2+(m-1)/2 .
$$
In particular this gives **75 in degree seven**. Use the last transfer of [13-weighted](13-weighted.md), unchanged with $e=N-1$. The plane polynomial must give $(N-1)(N+1)$ real Morse points of
$$
 W=(1-L^2)^N/P(x,L)^{N-1}
$$
away from zeros and poles, including $(N-1)^2/2+1$ positive peaks, with $P_N(t,1)$ of degree $N$ having $N-1$ simple stationary points of positive value.

## Two inputs

**Tilted cubic.** Use the universal cubic step of 13-weighted with its $n=N$, the same $u,a,p,q$ and $k=N/(N-1)$. The proof there applies also at $N=7$: the upper bound for $\beta_0 F(1)$ is less than $0.64$, at $T=-1/2$ use $\zeta=(4.8+\sqrt{24.04})/2<4.86$ and $\zeta F=-1.5+(7/90)(3.5+3.2\zeta)<-.018$ in place of the estimate for $N\ge9$, and the discriminant bound and all other strict signs still hold. Thus for
$$
 V=y+ux,\quad h=(1-pV)(1+qV),\qquad
 B(t)=3+3t-t^3
$$
we have ten real Morse points of
$$
 |h|^{-k}(y^{N-2}/(N-2)+ay^{N-1}+y^N B(x/y))
$$
with $y\ne0$ and three useful ones, meaning negative maxima or positive minima with $h>0$. The binary test for $B(t)/(1+ut)^N$ has three simple stationary points of positive values at finite arguments as in 13-weighted.

**Compact model.** Put $n=N-2$, $r=N-4$, $j=(r-1)/2=m-2$, $P_\rho(v)=(1+v)^2+\rho v^2$. In the [paper](../paper.tex), section “Joining two consecutive layers”, take the limit $\mu=0$ with all other parameters fixed and both last pairs unsplit. Include the already assembled degree-$n$ input by ordinary gluing. Denote its variables by $X,Y$, $v=X/Y$. The resulting polynomial has the form
$$
 F_0=F_{<n}+Y^n D(v)+Y^{n+1} E(v)- C Y^N v^r P_\nu(v/a_*)P_\sigma(v),
$$
where $D(0)=d=1+\rho>0$, $E(v)=O(v^{j+1})$, $C=a_*^2/(1+\nu)>0$, $a_*$ is the paper's small positive parameter $a$ and $\nu,\sigma>0$ are small. Indeed the limiting degree-$N$ factor follows by replacing $\mu^r B_1(v/\mu)$ by $-v^r$, while the degree-$N-1$ term from $A_1$ disappears. The bottom term uses the monic-negative top of $B_0$ at $t=-1/v$. The central middle term has order at least $j+2$ in $v$ apart from the $v^{j+1}$ term from the single-pair step.

There are
$$
 b_0=(n-1)^2/2+(n-3)+2+4=2m^2-2m+4
$$
compact maximum witnesses. These are the old degree-$n$ witnesses, the $G_n$ group at angular degree $r$, the single-pair step at $v=a_* s$, and the four central witnesses. Every comparison in those groups is made after taking $\mu\to0$ in the paper, and holds on compact neighborhoods for the strict choices of the other parameters. The omitted group is the $v=\mu s$ insertion. Use an arbitrarily small linear perturbation of $F_{<n}$ preserving these witnesses to make all critical points Morse.

The compact polynomial has at least $2b_0$ real Morse points. Its leading part has one multiple direction. On circles of radius $R$ away from that direction the leading form is nonzero. Near either lift of $v=0$, the circle restriction after division by $Y^n$ is
$$
 d+O(v)+Y O(v^{j+1})-C Y^2 v^r(1+O(v))+O(R^{-1}).
$$
At $v=R^{-2/r}s$ the profile and its first derivatives in $s$ tend to $d-Cs^r$. The radial derivative multiplied by $R/Y^n$ similarly tends to $nd-NCs^r$. If $|v|R^{2/r}\to\infty$ while $v\to0$, the last leading term dominates for both profiles since $j+1>r/2$. Thus the angular restriction has precisely two simple zeros on the circle. In the moving radial frame the gradient can be deformed without zeros by replacing the radial component $R\partial_R F_0$ by $NF_0$ via linear interpolation, keeping the angular derivative. Indeed near the two shrinking charts a possible vanishing interpolated component would force $s$ bounded away from zero and infinity, where the rescaled angular derivative is nonzero. Elsewhere dominance gives the claim. The resulting moving-frame winding is $-1$ by the single rising zero, so the fixed-frame winding is zero. Thus each maximum requires a balancing saddle.

## Inserting the tilted layer

Take $\mu\downarrow0$. For $i=1,\ldots,m-3$ choose
$$
 \ell_i=\mu^{s_i},\quad s_1<\cdots<s_{m-3}<1
$$
all strictly positive and sufficiently close to one from below. Empty products are one. Put
$$
 K_i=\prod_{h<i}(1+\rho_h)\ell_h^2,\quad K=K_{m-2},
$$
$$
 B_*(t)= B(t)\prod_{i=1}^{m-3}P_{\rho_i}(\ell_i t),\qquad
 A_*(t)=a+\sum_{i=1}^{m-3}\eta_i\sqrt{K_i\ell_i}\,t^{i+1},
$$
using the one-pair parameters of 13-weighted at degree $N$. Set
$$
 S=\sqrt{ndK/C}\,\mu^{-r/2},\qquad X=\mu S x,\quad Y=S y,\quad v=\mu t,\quad t=x/y.
$$
Thus $S$ has order $\mu^{-3/2-\sum_i(1-s_i)}$. Modify $F_0$ as follows:
$$
 -v^r\ \mapsto\ (\mu^r/K) B_*(v/\mu),\qquad
 E(v)\ \mapsto\ E(v)+(nd/S)A_*(v/\mu).
$$
Both modifications tend coefficientwise to the original expressions. For the first, each extra pair center in the $v$ chart has order $\mu/\ell_i\to0$, and the leading coefficient is unchanged. In the second the coefficient added at $v^{i+1}$ has order
$$
 \mu^{(1-s_i)/2+\sum_{h>i}(1-s_h)}.
$$
In $x,y$ divide the modified polynomial by $nd S^n$. The resulting polynomial is
$$
 P_{\rm raw}=
 \frac{F_{<n}(\mu S x,S y)}{nd S^n}
 +\frac{y^n}{nd}D(\mu t)
 +y^{N-1}\left[A_*(t)+\frac{S}{nd}E(\mu t)\right]
 +y^N B_*(t) P_\nu(\mu t/a_*)P_\sigma(\mu t).
$$
Finally subtract the degree-$N$ Taylor polynomial at zero of
$$
 M\mu^{n\xi}h^k,\qquad
 \xi=3s_1/2\quad(m>3),\qquad \xi=3/2\quad(m=3)
$$
for fixed sufficiently large $M>0$. Denote the result by $P$ before changing $L$. We use $P/|h|^k$ for stationary points.

## Scale checks

Whenever exponents below are evaluated at $s_i=1$ this means a strict power comparison, valid for the chosen exponents sufficiently close to one. Separation arguments instead use their strict inequalities. All limits after normalization hold with derivatives near the finitely many regular points under consideration.

1. On compact sets of the old $X,Y$ variables we have $h\to1$. After restoring the factor $nd S^n$ and removing the weighted constant $-nd S^n M\mu^{n\xi}$, the Taylor error is
$$
 O(S^n\mu^{n\xi}(\mu S)^{-N-1}).
$$
The exponent at $s_i=1$ is $(N+1)/2>0$. Thus the $2b_0$ old points persist and the $b_0$ selected maxima have negative values by taking $M$ sufficiently large ($S\mu^\xi$ stays bounded below). This also puts all selected stationary values away from zero.

2. At fixed $x,y$ with $y\ne0$, the displayed $P_{\rm raw}$ tends to the tilted cubic model before weighting. In particular $S\mu^{j+1}\to0$ since $j\ge1$ and $j+1>3/2$. The lower terms vanish. The ten finite points persist, including three useful.

3. At each of the $m-3$ scales $t=T/\ell_i$, $y=w\ell_i^{i+1/2}/\sqrt{K_i}$ we have $|Y|\to\infty$, $v\to0$ for nonzero $T,w$. In fact the exponent for $Y$ is
$$
 -(i+1/2)(1-s_i)-\sum_{h\ge i}(1-s_h)<0 .
$$
The lower terms disappear after division by the $n$th power of the scale of $y$. The compact middle term after this normalization is of order $Y E(v)$, tending to zero since
$$
 (j+1-i-1/2)(1-s_i)-\sum_{h\ge i}(1-s_h)>0
$$
by $j=m-2$ and $s_h\ge s_i$ for $h\ge i$. Both final $P$ factors tend to one. This leaves exactly the four-point calculation of 13-weighted for each pair, including two useful negative maxima after the Taylor shift. The constant dominates or matches because $(i+1/2)s_i-\sum_{h<i}s_h\ge\xi$. The Taylor remainder estimate is the same strict comparison as in 13-weighted. These scales have $x,y\to0$, and are mutually separated by $t$.

4. With $x$ fixed nonzero and $y=\ell_i w$ the exterior calculation of 13-weighted applies, after division by $K_i\ell_i^{N-2i-1}$. Here $v\to0$ and $|Y|\to\infty$ for $w\ne0$. At $s_h=1$ the denominator exponent is $N-3$, the $y^n D$ term has exponent $N-2$, the lower terms are smaller still, the $E$ term has exponent $N-5/2$, and the Taylor adjustment has exponent $3n/2$. Both final $P$ factors tend to one. The power $N-2i-3$ is positive, so there are four simple points for each $i$ outside the strip.

5. With $x$ fixed nonzero and $y=\mu x w$, divide by $K\mu^4$ of exponent $N-3$ at $s_i=1$. The same strict comparisons apply, now using homogeneous evaluation if $w=0$. The leading term of $B_*$ dominates by $\mu/\ell_i\to0$, giving the limit after weighting
$$
 -\frac{x^N}{|(1-pux)(1+qux)|^k}
 \left((w+1/a_*)^2+\nu/a_*^2\right)
 \left((w+1)^2+\sigma\right).
$$
The quartic factor has three simple stationary points of positive value. For uniformity as $a_*$ becomes small one may first rescale $w$ by $1/a_*$ and use the simple derivative roots of $w^2(w+1)^2$ in that rescaled variable as $a_*,\nu\to0$. The $x$ factor has the same two simple stationary points outside the strip as in 13-weighted. This gives six points separated from the previous group by $y/\ell_i\to0$.

The total and useful counts respectively are
$$
 2b_0+10+8(m-3)+6=4m(m+1),
 \qquad b_0+3+2(m-3)=2m^2+1.
$$
The binary top on $V=1$ has the initial three stationary arguments from the cubic model, two derivative roots for each $i$ from step 4, and the last three from step 5. More explicitly, set $x=(1-y)/u$. At $y=\ell_i w$ the rescaled top is the step 4 limit without its denominator, and at $y=\mu x w$ take $x=1/(u+\mu w)$ in the step 5 limit without the denominator. All these roots have positive values by $1/u<0$, even paired exponents and the strict Taylor comparison. There are $3+2(m-3)+3=2m$ simple stationary arguments. At $V=0$ the top is nonzero by the initial model. Passing to $L=(2pq V+p-q)/(p+q)$ gives the weighted plane claimed, hence the ternary result by the transfer of 13-weighted.
