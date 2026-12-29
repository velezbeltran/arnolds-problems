# [1983-5](../../../catalog/1983/1983-5.json) · Seven maxima on an all-real quintic

**29 December 2026. Candidate proof.** There exists a plane quintic with seven local maxima, one minimum and eight saddles, all sixteen Morse, with just one real direction at infinity. This construction alone leaves the possibility of eight maxima unresolved. For the subsequent sharp construction, see [12-eight](../proofs/12-eight.md). The construction is for the question on p. 50 with comments on p. 423. No claim of priority is intended.

## Inner polynomial of weighted degree six

Use $G(x,Y)=Y^3/3+p(x)Y+q(x)$ with
$$
 p=((x-1.00575149)^2-.72157621)((x-.39652921)^2+.00009430)
$$
and $q(0)=0$, $q'$ having ascending coefficients
$$
 (.23887059,-2.05950026,6.11532560,-6.68479417,.94050436,1).
$$
All decimals are exact. On $[.28,1.48]$ one has $p<0$. The branches $Y=\mp\sqrt{-p}$ have reduced derivatives $L=q'-p'\sqrt{-p}$ and $U=q'+p'\sqrt{-p}$ respectively. Direct rational substitution gives these signs, where $N=LU=q'^2+p p'^2$.

| $100x$ | 28 | 32 | 40 | 44 | 52 | 60 | 72 | 84 | 108 | 36 | 148 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| $p'$ | + | + | − | − | − | − | − | − | − | + | + |
| $q'$ | + | + | + | − | − | − | − | − | − | − | + |
| $N$ | + | − | − | + | − | + | − | + | − | − | + |

In the first nine columns $L$ alternates starting positive. At columns 36,44,148 (indexed by $100x$), $U$ has signs $+,-,+$. Thus $N$ has at least ten roots counted with multiplicity, including coincidences with both multiplicities. Since $N$ has degree ten, each of the ten branch zeros is simple on its branch. The transverse derivative $G_{YY}=2Y$ and the Schur complement (the reduced second derivative) give four maxima and four saddles at negative $Y$, one saddle and one minimum at positive $Y$. The coefficients were found by numerical interpolation and the sign table checked by exact fraction arithmetic.

Let $b>0$ solve $b^3/3+b=1/6$. Substitute $x=X/(1+b^2)^{1/4}$ and $Y=-y-bx^2$ and denote the result by $P(X,y)$. This is an invertible triangular change. The terms of weight six with weights $(1,2)$ are exactly
$$
 H=-y^3/3-m X^2 y^2-X^4y,\qquad m=b/\sqrt{1+b^2},
$$
since the pure $x^6$ term cancels. All other terms have weight at most five, so the ordinary degree is at most five.

## Six more points on the outer scale

Take $0<r<s<m$ sufficiently close to $m$, $\lambda=1/(rs)$, and
$$
 F=h(y)+X^2 y^2(y-m)-X^4y,\quad h'=-\lambda y^2(y-r)(y-s),\quad h(0)=0.
$$
Its lowest terms by weight are $H$. On the axis $X=0$ there is a maximum at $s$ and a saddle at $r$. Off the axis for $y>m$ take $X^2=y(y-m)/2$. Here $F_{XX}<0$ and the reduced derivative is
$$
 y^2\left[-\lambda(y-r)(y-s)+(y-m)(5y-3m)/4\right].
$$
The bracket is negative at $m$, positive at some fixed point just to its right (in the limit $r=s=m$ the derivative at $m$ is $m/2>0$), and negative near positive infinity since $\lambda>5/4$. Thus there are two simple roots there, giving two saddles and two maxima. At infinity $-X^4y+X^2y^3-\lambda y^5/5$ has one simple real direction and four distinct nonreal ones.

Finally take
$$
 F-H+\epsilon^6 P(X/\epsilon,y/\epsilon^2).
$$
On the outer scale this tends to $F$, and on the inner scale, after division by $\epsilon^6$, it tends to $P$, in both cases smoothly on compact sets. Thus for small positive $\epsilon$ all six nonzero outer Morse points and ten inner ones persist in disjoint sets. The polynomial has degree five with the same number of real leading directions by openness. Its partial derivatives have no common point at infinity because its leading form is square-free. Bézout exhausts the critical points.

## Sharp seven with three real directions, using slot 12's inner polynomial

I independently checked the following match. Use slot 12's inner construction with leading $p=-x^4+\cdots$, $q'=\lambda x^5+\cdots$, where $\lambda=2b^3-6b$ for $b=-19/20$, hence $\lambda=3.98525$. For clarity, before normalization the choice communicated by slot 12 is
$$
 p=-x((x-1)^2+.026)(1+\delta x),\qquad
 q'=(2.61567655,-8.18438995,8.02702120,-1.72731065,-.73350954,\lambda\delta^{3/2})
$$
in ascending coefficient notation for the latter. At $100x=6,76,127,166,189,191,202,257$ the signs at $\delta=0$ are respectively
$$
 p': -+------,\qquad q':++------,\qquad N:+--+-+-+.
$$
Hence $L$ alternates from positive to negative while $U$ goes from positive to negative. They persist for small positive $\delta$. At positive infinity $L$ is positive. At negative infinity $U$ is positive but at $-1/\delta$ it is negative by the dominant negative quartic term of $q'$. Thus ten roots are forced, implying four maxima and six saddles by the degree argument. Replace $Y$ by $\sqrt\delta Y$ and divide by $\delta^{3/2}$ to normalize.

Substitute $Y=-y-bx^2$ without rescaling $x$. The weight six terms now give
$$
 H=-y^3/3+.95 x^2 y^2+c x^4y,\qquad c=1-b^2=39/400.
$$
Use the outer quintic
$$
 F=h(y)+x^2 y^2(.95+5y)+c x^4y,\qquad
 h'=y^2(-1-4y-.01y^2),\qquad h(0)=0 .
$$
The two nonzero axis roots both lie below $-.19$, by signs at $-1000,-1,-.19$. They give one maximum and one saddle. At $x^2=-y(.95+5y)/(2c)$ with $-.19<y<0$ the transverse second derivative is negative. The reduced derivative is
$$
 y^2[-1-4y-.01y^2-(.95+5y)(2.85+25y)/(4c)].
$$
The bracket has signs $-,+,-$ at $-.19,-.15,0$, giving two saddles and two maxima. The leading form $y(cx^4+5x^2y^2-.002y^4)$ has three simple real directions and two simple nonreal ones. Gluing as above proves sharpness in this type since the gradient index is $-2$ and Bézout bounds the total by sixteen after generic perturbation. The inner sign test used exact fractions.
