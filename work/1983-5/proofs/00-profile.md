# [1983-5](../../../catalog/1983/1983-5.json) · Twelve strict maxima in a rational profile

**29 December 2026. Candidate proof.** This supplies a plane profile for the [four-variable construction](../attempts/12-quartic.md). The profile is a rational function, so the result below is a step in constructing a quartic. Statements about the resulting polynomial require the separate scale argument there. All terminating decimals are exact.

Put $D=x^2+1$ and define

$$
\begin{aligned}
 A&=x^2+1.866318x+1.742461,\\
 p&=-2x^2-1.866298x-1.878186,\\
 J'&=-8.000035x^3-16.796787x^2-17.663438x-6.744283,\qquad J(0)=0,\\
 q&=y^2+p(x),\qquad H(x,y)=J(x)+3A(x)q-q^3/D(x).
\end{aligned}
$$

The claim is that $H$ has exactly 23 real critical points, all Morse, including twelve maxima and eleven saddles. We have $A>0,\ p<0$, and

$$
p^2-AD=x^2(3x^2+5.598874x+3)
       +5.253351224804x^2+5.144191550856x+1.785121650596>0 .
$$

The signs follow from the negative discriminants of the quadratics involved.

## Off the axis

When $y\ne0$, $(x,q)$ are local coordinates and stationarity in $q$ gives $q=\pm\sqrt{AD}$. For every $x$, each branch gives two nonzero real values of $y$ because $p<-\sqrt{AD}$. The $q$ second derivative is $-6q/D$. The two reduced functions have derivatives

$$
 L_\pm=(J\pm2A\sqrt{AD})'=J'\pm V\sqrt{A/D},\qquad
 V=3A'D+AD'.
$$

At the following abscissae the signs are obtained by rational comparisons. When $J'$ and $V$ have opposite signs use $N=D(J')^2-AV^2$ and multiply its sign by that of $J'$.

| $x$ | $-15$ | $-10$ | $-3$ | $-2.4$ | $0$ | $1.15$ | $2$ | $30$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $L_+$ | + | − | + | − | + | − | + | − |

This gives at least seven zeros of $L_+$. The other branch has a zero since $L_-$ has opposite signs at the two ends, by its negative cubic leading coefficient. The product $D L_+ L_-=N$ is a polynomial of degree eight, as $(-8.000035)^2>8^2$. Thus every counted zero is simple on its branch, and there are no others. At each critical point the reduced second derivative is the Schur complement of the nonzero $q$ entry. Thus the positive branch gives eight maxima and six saddles, and the negative one gives two saddles.

## On the axis

Let $K(x)=H(x,0)$. The derivative multiplied by $D^2$ is

$$
 D^2 K'= D^2[J'+3(A'p+Ap')]-3p^2p'D+p^3D'.
$$

Its degree is at most seven. Here are its signs.

| $x$ | $-100$ | $-50$ | $-1.5$ | $-1$ | $2.4$ | $3$ | $6$ | $60$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $D^2K'$ | + | − | + | − | + | − | + | − |

All seven roots are simple. The other Hessian diagonal entry is $6(A-p^2/D)<0$ and the mixed entry vanishes by evenness. This gives four more maxima and three saddles, as claimed.

**Reproduction.** Run [00-profile.py](../experiments/00-profile.py) with Python 3. It checks both tables with rational arithmetic. For discovery I fixed $D$, sampled positive quadratic $A$ and four abscissae, solved by cubic interpolation for $J'$ to force stationarity of the positive branch at those points, and varied $p$ to make the degree-seven derivative on the axis have seven distinct real roots. The proof uses only the rounded coefficients displayed above, checked from scratch.
