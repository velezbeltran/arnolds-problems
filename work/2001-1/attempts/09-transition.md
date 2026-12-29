# Crossing a double root on the reflection axis · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Search and partial evidence.** Target ten regular affine ovals. The missing step is an example with four paired loops above the axis after the transition.

Use [08's family](08-even.md) with $P=p''=-sk\prod_i(x-z_i)$, $q=s(x^3-x+d)$, $r=3x+b$, $s=\pm1$ and $f=p+qy^2/2+ry^4/12$. The determinant is
$$
 H(x,t)=(P+3sxt)(q+rt)-t(q'+t)^2,\qquad t=y^2.
$$
At $a=1/\sqrt3$, $d_0=2a/3$, the leading terms in $(x-a,y,d-d_0)$ with weights $1,1,2$ are
$$
 P(a)\{s(d-d_0)+3sa(x-a)^2+r(a)y^2\}.
$$
For $sP(a)<0<P(a)r(a)$ this is a transverse smoothing of a node. Just below $d_0$ two branches hit the axis. Just above they bypass it in opposite half-planes. This can split an axis oval into a pair. For three distinct real $z_i$ and a regular entirely compact curve with transverse axis crossings, the total number is $3+2L$ below and $2+2L'$ above, where $L,L'$ count ovals in the open upper half-plane. Indeed each invariant oval meets the axis exactly twice by reflection on a circle. A different idea, merging two roots of $P$ while $q$ stays real-rooted with simple roots, encounters $H_t(x,0)=qq''/2-q'^2<0$ at $P=0$, by logarithmic differentiation of $q$. This rules out the same positive transverse coefficient.

Reproduce the numerical search from the experiments directory using

```sh
c++ -std=c++17 -O3 09-transition.cpp -o /tmp/transition09
/tmp/transition09 19213 300000 -1
/tmp/transition09 19213 300000 1
```

The largest post-transition scores were three loops for negative sign and two for positive sign. The numerical scores use 08's filters, with no claim of completeness. The following rounded example has $s=-1$, $z_i=0.86,0.08,0.99$, $k=4.9$, $b=8.1$. The [integer checker](../proofs/09-certify.md) verifies seven and eight unnested regular ovals at $d=0.38,0.39$, respectively.

```sh
for c in -19/100 -39/200; do
 python3 09-certify.py --box 11 9 \
 --rows="$c 0 -208593/1250000; 0 1/2 0 244853/300000; 27/40 0 0 0 -9457/12000; 0 1/4 0 -1/2 0 49/200"
done
```

These endpoint certificates do not exclude other bifurcations between the samples.
