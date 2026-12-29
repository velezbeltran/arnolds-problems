# [1983-5](../../../catalog/1983/1983-5.json) · Consecutive degree transfers with full reality

**Candidate proof. 29 December 2026.** This strengthens the transfer lemma of [15-graphs](15-graphs.md) by preserving the hypothesis at infinity, irrespective of parity.

Let $e\ge2$. A degree-$e$ polynomial has the required flag if its top form $H_n$ restricts to the first $N$ coordinates as forms $H_N$ such that each $H_N(x,1)$ has $(e-1)^{N-1}$ real Morse points of nonzero values. In dimension zero just require the nonzero value. All $H_N$ have smooth complex projective zero loci. Indeed inductively there is no singularity on the coordinate hyperplane. The leading parts of the gradient equations for $H_N(x,1)$ have no common projective zero by smoothness of $H_{N-1}$ and Euler's identity. Thus Bézout exhausts all affine critical points and none has value zero.

**Proposition.** If a degree-$e$ polynomial with this flag has $(e-1)^n$ real Morse critical points, an arbitrarily small perturbation adding a form of degree $d=e+1$ can have $e^n$ real Morse critical points and the required flag in degree $d$. The old points persist with their indices.

**Proof.** Construct a form $J_N$ of degree $d$ with this flag in each dimension, subject to two extra conditions for any prescribed finite set $C$ including zero and bound $b>0$.

* Every critical value of $J_N(x,1)$ has modulus below $b$ and avoids $C$.
* For each $c\in C$ the ratio $H_N(x,w)^d/(J_N(x,w)-cw^d)^e$ has at least $e^N-(e-1)^N$ nondegenerate real stationary directions with $w\ne0$, off its zeros and poles.

For $N=1$ take $J_1(w)=aw^d$ with $0<|a|<b$ and $a\notin C$. Induct on $N$. Write $s=x_{N-1}$ and choose
$$
 p(t)=a\prod_{i=1}^d((t-1)/\delta-i).
$$
Choose $a>0$ sufficiently small that all extrema of $a\prod_i(u-i)$ have modulus below $b/2$. For sufficiently small $\delta>0$, $p(0)\notin C$ and the two tests
$$
 d(p(t)-c)-t p'(t)=0,\qquad p'(t)+dMt^{d-1}=0
$$
each have $e$ simple nonzero real roots for $c\in C$ and $|M|$ sufficiently small. Indeed in $t=1+\delta u$ multiplying by $\delta$ gives the derivative of the product in $u$ up to sign in the limit. Both tests have degree at most $d-1$. Choose the new bound $b'>0$ small enough that for $|M|<b'$ the critical values of $p(t)+Mt^d$ have modulus below $b$.

In dimension $N-1$ prescribe $b'$ and all shifts $c'=(c-p(t))/t^d$ from the first test roots, together with zero. Put
$$
 J_N(x,w)=\eta^d J_{N-1}(x)+w^d p(\eta s/w)
$$
by expansion with $\eta>0$ small. On $w=0$ this restricts to $\eta^d(J_{N-1}(x)+a\delta^{-d}s^d)$. In the next chart $s=1$ all critical values shift before scaling by $a\delta^{-d}$, which preserves their nonvanishing on taking $b'<a\delta^{-d}$. All deeper charts have $s=0$ and are unchanged up to a nonzero factor. For $w=1$ put $t=\eta s$ and $x=(s u,s)$. Then the expression is
$$
 t^d J_{N-1}(u,1)+p(t).
$$
At each old critical point of value $M$ the second scalar test gives $e$ simple roots with block diagonal Hessian. These give $e^{N-1}$ points, with critical values small. Any value equal to $c$ would force the first scalar test too, hence $M=c'$, impossible by construction.

In $w=1$ the denominator form tends to $p(0)-c\ne0$ as $\eta\to0$. Thus the $(e-1)^{N-1}$ points for $H_N(x,1)$ persist. Near $w=0$ use $s=1$, $w=\eta v$. After removing an overall factor the ratio tends to
$$
 \frac{H_{N-1}(x)^d}{(J_{N-1}(x)+v^d(p(1/v)-c))^e}.
$$
The derivative of the added one-variable term is $v^{d-1}[d(p(t)-c)-tp'(t)]$ at $t=1/v$. It has $e$ simple roots there, giving values $-c'$. For each such root the previous stationary directions for that shift occur in the chart. The mixed Hessian vanishes there and the scalar second derivative of the ratio is nonzero. They persist at small $\eta$ with $w\ne0$, separate from the earlier points. The count is
$$
 (e-1)^{N-1}+e\big(e^{N-1}-(e-1)^{N-1}\big)=e^N-(e-1)^N.
$$

Finally add $\tau J_n$ to the seed, $\tau>0$ small. After scaling the point by $\tau^{-1}$ and value by $\tau^e$ the limiting pencil in a directional chart is $r^e H_n+r^d J_n$. Its nonzero radial solution $r=-eH_n/(dJ_n)$ is simple. Its restricted value is a nonzero constant times $H_n^d/J_n^e$. Thus the shift-zero directions give all missing real Morse points, escaping to infinity. The flag and Bézout conclude the proof.

Consequently a full-reality leading coefficient obtained with the flag along multiples of a fixed integer transfers to all degrees. The additive loss between successive multiples is at most $O_n(d^{n-1})$.
