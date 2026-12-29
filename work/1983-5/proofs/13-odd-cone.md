# [1983-5](../../../catalog/1983/1983-5.json) · Binary overlapping layers on the cone

29 December 2026. Candidate induction for heights on $H=z^2-x^2-y^2-1=0$. For each odd $n\ge3$ a polynomial of degree $n$ can have $2(n^2-n+1)$ real Morse critical points on this hyperboloid including $n^2-n-1$ maxima. This adapts the odd planar layers of [the paper](../paper.tex) to angular forms of twice the ordinary degree on the infinity cone. The count and seed use [13-sextic](13-sextic.md). The result is an input to a proposed stronger ternary construction.

## Growth assertion

In the angular coordinates of [13-sextic](../proofs/13-sextic.md), homogeneous terms of degree $n$ have arbitrary binary form of degree $2n$ as their top values on the cone. Write $t$ for the binary affine chart and $y$ for the **signed radial variable** in that chart, so a homogeneous term is $y^n A(t)$. Here $y$ is local notation, not the ambient coordinate in $H$.

For odd $n\ge5$ take $r=2n-3$. Prescribe the degree-$2n$ angular term up to positive scale to be
$$
 A(t)=A_3(t)\ell^r B_n(t/\ell),\quad
 A_3(t)=s(t+a_1)(t+a_2)(t+a_3),\quad s=\pm1,
$$
for positive distinct $a_i$ and sufficiently small $\ell>0$. The monic $B_n$ has degree $r$ and one real root. For $n\ge5$ use the simultaneous odd first and second layer form from the paper, reflected in its variable if needed.

Starting from such a height of degree $n$, the next height of degree $N=n+2$ can retain all selected maxima and add
$$
 (2n-4)+6+2n=4n+2
$$
further witnesses. Its top has the same prescribed structure with new angular parameters. Each step allows arbitrarily small $\ell$ in the new top, with all earlier choices fixed.

We use the simultaneous models in the odd layers of the paper through angular polynomial degree $2n-3\equiv3\pmod4$. The original restriction $r\le n$ is only needed for ordinary planar polynomial degree. In the first-layer single-pair algebra the two strict inequalities for $k_0=(n-1)/(j+1)$ are $n<k_0(2j+1)<2n$, true for $n\ge5$, $j\ge1$. In the paired second layer the first peak exponents $(j-1)n+r$ and $(j-1)n+r+2(n+1)$ stay positive. The large-angle bracket test uses only $2(j+2)<2j+5$. For persistence on old scales the added middle exponents exceed $r/2$. Thus the same limits and inequalities work for this wider range, giving $r-1$ maxima each in the first and second models and middle coefficients of degree at most $(r-1)/2$. For clarity the sign choice on the monic polynomial is made so that $s B_n$ is a positive multiple of the simultaneous polynomial up to reflection of its variable. This is possible by odd degree. The first and second models thus use exactly the same angular polynomial wherever both are needed. Independent positive magnitudes of the outside scalar terms are absorbed into the middle coefficients by radial and height rescaling.

The derivative of $B_n$ has $r-1$ distinct real roots, with all critical values of the same nonzero sign. This follows from the single-pair proof in [13-odd-height](13-odd-height.md) also for consecutive pairs, by taking the contractions in order. The same proof works for paired steps at centers $-a,-1$.

## Six central witnesses

Take
$$
 A=t^{2n-3} A_3(t),\quad B=h t^{n-1}(t+b)(t+c),\quad
 C=C_3(t)=-(t+b-\delta)(t+b-2\delta)(t+b/2)
$$
with $b>\max a_i$, $c>0$ sufficiently small, then $\delta>0$ sufficiently small, and $h$ large. We seek maxima of $y^n(A+y B+y^2 C)$.

First put $y=u/h$ and multiply by $h^n$. On $-b<t<-c$ the limiting radial function has a strict maximum away from $A=0$, with reduced value a positive constant times
$$
 \frac{|t|^{n^2-3} A_3(t)^{n+1}}{|(t+b)(t+c)|^n}.
$$
Two peaks lie between successive roots of $A_3$. As $c\to0$ the limit just to the right of the rightmost root of $A_3$ is positive and tends to zero as $t\uparrow0$, since $n^2-n-3>0$. Hence there is a third peak there for small $c$.

Next put $y=h u$ and divide by $h^{n+2}$. With $B/h>0$ at $C\ne0$ the nonzero radial critical point is a strict maximum and the reduced value is a positive constant times
$$
 \frac{[t^{n-1}(t+b)(t+c)]^{n+2}}{C_3(t)^{n+1}} .
$$
There is one peak inside $(-c,0)$ and one just to the left of $-b$. Indeed at $t=-b-\delta$ this last ratio has order $\delta^{-n}$, whereas it stays bounded at $-2b$ and is zero at $-b$. This gives the fourth and fifth witnesses.

For the sixth use $v=h^2/t$ and $Y=t^2 y/h^{2n+1}$. On compact sets off $vY=0$, after dividing by $h^{n(2n+1)}$, the smooth limit is
$$
 \alpha+\beta+\gamma=sY^n+Y^{n+1}v^{n+1}-Y^{n+2}v^{2n+1}.
$$
The two log-derivative equations impose
$$
 \beta=-\frac{2n+1}{n+1}\gamma,\qquad
 \alpha=\frac{n-1}{n}\gamma.
$$
Choose $\operatorname{sign}Y=\operatorname{sign}v=-s$, so $\gamma<0$. The two ratios determine the magnitudes uniquely since their exponent vectors are independent. In log magnitudes of $Y,v$ the Hessian is
$$
 \gamma\begin{pmatrix}3&2n+1\\2n+1&n(2n+1)\end{pmatrix},
$$
negative definite by $(n-1)(2n+1)>0$. These six compact witnesses are disjoint by scale and avoid zero radius.

## Matching charts

Make the replacements
$$
 t^{2n-3}\mapsto\ell^r B_n(t/\ell),\qquad
 C_3(t)\mapsto C_3(t)(\mu t)^{r'}B_N(1/(\mu t)),\qquad r'=2n+1.
$$
In the new chart $v=1/t$, $Y=s t^2 y$ the bottom coefficient is $1$ at $v=0$ and the new top is
$$
 s v^3 C_3(1/v)\mu^{r'} B_N(v/\mu).
$$
The new cubic factor has three negative roots and opposite leading sign to $s$ after positive normalization. The old second-layer middle correction is $\ell^{r/2}$ times a polynomial of degree at most $n-2$ in $t/\ell$. The new first-layer correction in the new chart is $\mu^{r'/2}$ times a polynomial of degree at most $n$ in $v/\mu$. Choose these middle polynomials as in the simultaneous models, accounting for the nonzero constant factors in the bottom and top terms. The remaining middle terms at the two centers have orders at least $n-1$ and $n+1$ respectively, exceeding the half-powers $r/2$ and $r'/2$. Thus at $t=\ell w$, $y=\ell^{r/2} u$ one obtains the second-layer model after division by $\ell^{r(n+2)/2}$. At $v=\mu w$, $Y=\mu^{-r'/2}u$ one obtains the first-layer model after multiplication by $\mu^{r'n/2}$. Both limits are taken with the other angular contraction also tending to zero. Each simultaneous coefficient can be reflected to the required leading sign in its own chart.

Consequently the previous $r-1$ and next $r'-1$ witnesses and the six central ones coexist for sufficiently small $\ell,\mu$. One can first take $\ell$ sufficiently small for the old model at $\mu=0$, then arbitrarily small $\mu$ for the new one. The disjoint neighborhoods are compact away from zero in their own coordinates. On $H$ implement the transition by adding a degree-$n+1$ term with coefficient $\epsilon$ and a degree-$n+2$ term with coefficient $\epsilon^2$ to the old degree-$n$ height, using those binary forms for their cone restrictions. On the spatial scale $1/\epsilon$, multiplication by $\epsilon^n$ gives the limit just analyzed. Old witnesses persist on bounded sets. Normalize the new height positively to give its desired leading coefficient. This works recursively for any fixed number of steps.

## First transition

For $n=3$, use the split cubic of [13-sextic](13-sextic.md) with 5 maxima among 14 real Morse points. A projective change puts all six roots of $A$ in $(-b,-c)$ for $0<c<b$. In the central model replace $B$ by
$$
 h(t+b)(t+c)(t-1)(t-2),
$$
leaving $C_3$ unchanged. The small radial profile $-A^4/(B/h)^3$ gives five peaks between the six roots. The large radial profile $(B/h)^5/C_3^4$ gives one peak on $(-c,1)$ and one just left of $-b$ by the same comparison with $\delta\to0$. The far chart $v=h^2/t$ is unchanged after normalizing the leading coefficient of $A$ to $s=\pm1$. Thus this central model supplies eight maxima. At the new center we have the first-layer insertion with $r'=7$ as above, adding six more. No old second-layer insertion is used at this first transition. Hence the degree-five count of maxima is at least $5+8+6=19$.

## Full reality of the insertions

The first and second angular models of the paper in degree $n$ with $r=2n-3$ actually give $2r-2$ real Morse points each after arbitrarily small choices of coefficients around the witnesses. Write $A$ for either middle polynomial and $B$ for the common angular polynomial in those models, $\deg A\le(r-1)/2$. The derivative $B'$ has $r-1$ simple real roots with a single nonzero critical-value sign as proved above.

Use the first model with $z=1/y$ and the second with $y$. Normalize the scalar terms as in the paper. Their radial equations and angular equations respectively are
$$
 z^2+(n-1)Az+nB=0,\quad z A'+B'=0,
$$
$$
 -y^2+(1+1/n)Ay+B=0,\quad y A'+B'=0.
$$
Substitution and multiplication by $(A')^2$ give polynomials $W$ of degree $2r-2$, respectively
$$
 (B')^2-(n-1)AA'B'+nB(A')^2,\qquad
 -(B')^2-(1+1/n)AA'B'+B(A')^2 .
$$
Choose $A$ generically with no common roots of its derivative with $B'$ and with these equations simple. For generic simplicity one can vary the constant and linear coefficients of $A$ since their gradients in the model span the two covectors everywhere off zero radius. Sard's theorem on the smooth incidence manifold gives Morse critical points there. Only simplicity on the real line is needed. The generic choices preserve all strict witnesses. At a root of $W$, the radial variable is nonzero, $A'B'\ne0$, and the sign of the Hessian determinant is respectively the sign of $-B' W'$ and $B' W'$ by differentiating the radial equation along the angular one. In particular the order of a real root of $W$ is one.

Between successive roots of $B'$, the endpoint values of $W$ have equal sign by the common sign of $B$ there. Hence exactly half the roots on such an interval have positive determinant. In the two exterior intervals $B'$ has the same sign and $W$ has the same sign at both infinities. Thus any excess of upward crossings over downward ones on one exterior interval is canceled on the other, and again half the roots in their union have positive determinant. Since the $r-1$ maximum witnesses all require positive determinant, the degree bound forces $2r-2$ simple real roots. This argument applies independently to the two middle coefficients at a common $B$.

## Additional central points and total

For $n\ge5$ the small radial profile has five simple nonzero stationary arguments outside its divisors. Besides the three peaks it has a trough between the last peak and $-c$, where it diverges positively. On $(-\infty,-b)$ its negative version, namely the same reduced function $-A^{n+1}/(B/h)^n$, has a peak by negative divergence at both ends. These exhaust the degree five numerator of the logarithmic derivative after clearing $t A_3(t)(t+b)(t+c)$. The large radial profile likewise has five simple points. The peak to the left of $-b$ is preceded by a trough since the value at $-2b$ is smaller and the value at negative infinity diverges positively. The two gaps between the three $C_3$ roots give negative peaks by divergence. Together with the two peaks counted above, these exhaust degree five after clearing $t(t+b)(t+c)C_3(t)$. Radial elimination is nonsingular at every selected point.

There is another nonzero stationary point at $t=u/h^2$, $y=Y/h^{2n-3}$. Multiply by $h^{(2n-3)(n+2)}$ to get the limiting sum
$$
 \alpha+\beta+\gamma=A_3(0)u^{2n-3}Y^n+bc\,u^{n-1}Y^{n+1}+C_3(0)Y^{n+2}.
$$
In logarithmic coordinates the stationary ratios are
$$
 \beta=-R\alpha,\quad \gamma=((n+1)R-n)\alpha/(n+2),\quad R=(2n-3)/(n-1).
$$
They hold at unique magnitudes by independence of the exponent differences and the signs can be realized by $Y>0$, $\operatorname{sign}u=-s$. The two log Hessian diagonal entries divided by $\alpha$ are $(2n-3)(n-2)$ and $(n+1)R-2n=(n-3)/(n-1)$. The off-diagonal entry divided by $\alpha$ is $-(2n-3)$, giving determinant $-(2n-3)(n^2-3)/(n-1)$ after division by $\alpha^2$, hence this is a Morse saddle. Together with the far maximum the central count is twelve.

At $n=3$ the small radial profile has nine stationary arguments off its divisors. Besides the five peaks there is one stationary argument in each of the other four intervals cut out on the real line by the four roots of $B$, by divergence of matching sign at both ends in each. This exhausts degree nine after clearing the logarithmic derivative. The large radial profile has six. Indeed the same five-point argument works with the interval $(-c,1)$ in place of $(-c,0)$ and there is one more stationary argument in $(1,2)$ by zero endpoint values. This exhausts degree six. Together with the far maximum the central count is sixteen.

The first step therefore adds $16+12=28$ real Morse points. Every later step adds $12+(2r-2)+(2r'-2)=8n+4$. This is exactly the increase in the full angular count $2(n^2-n+1)$, and the maximum count grows by $4n+2$ starting from 5 in degree three. The top binary form always has simple roots, and the count in [13-sextic](13-sextic.md) applies. In every degree $n\ge5$ the terminal angular polynomial also has $2n-1$ simple real derivative roots in the affine chart. Indeed $r-1$ are obtained on the $\ell$ scale and the other three by Rolle on the limiting $t^r A_3(t)$ between its four distinct roots, exhausting the degree.
