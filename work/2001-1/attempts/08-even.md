# 2026-12-29 · Even quintics and the projection to the x-axis

[2001-1](../../../catalog/2001/2001-1.json) · Partial result, computational search with an exact certificate. The target is at least ten smooth compact components of the Hessian determinant of one real polynomial of degree five. The first unresolved step is to find a fourth closed loop in the positive half of the quotient below, with at least four real intersections on its boundary.

## A small rational nine-oval example

Set
\[
 f=p(x)+q(x)y^2/2+(3x+5)y^4/12,\qquad
 p''=P=\tfrac{99}{20}(x-1)(x+1/4)(x-3/8),\qquad
 q=-x^3+x-3/10.
\]
The two integration constants are immaterial. This example was found by a numerical search followed by manual rounding. It reproduces the lower bound of [Bertrand and Brugallé, Theorem 1.1](https://arxiv.org/pdf/0904.4652#page=2), without a small patchworking parameter. No claim of priority for the bound or the arrangement is intended.

With \(t=y^2\), the determinant is
\[
 H=(P-3xt)(q+(3x+5)t)-t(q'+t)^2=A+Bt+Ct^2-t^3
\]
where \(A=Pq,\ B=(3x+5)P-6x^4+3x^2+9x/10-1,\ C=-3x^2-15x-2\).
For \(x\ne0\) the leading form divided by \(x^6\) is
\(-(s-1)^2(s+5)-3(s-1)/20-1/10\), \(s=y^2/x^2\). It is negative since even replacing \(s+5\) by 5 gives a strictly negative quadratic. For \(x=0\) the leading form is \(-y^6\). Thus the real curve is bounded with no real point at infinity.

The following exact calculation certifies its topology. Run
`python3 work/2001-1/experiments/08-certificate.py` (standard library, assertions enabled). The script uses rational arithmetic for every decision. Intervals below are rounded outwards for readability. Each contains exactly one simple root of either \(A\) or the cubic discriminant
\[
 D=C^2 B^2+4 B^3-4 C^3 A-27 A^2-18ABC.
\]
The two sets of roots are disjoint and there are no further real roots. The last column counts distinct positive roots of the cubic immediately to the right.

| x interval | Event | Number |
|---|---|---:|
| (−8.904,−8.903) | pair appears | 2 |
| (−2.871,−2.870) | pair disappears | 0 |
| (−1.812,−1.811) | pair appears | 2 |
| (−1.126,−1.125) | axis | 3 |
| (−0.828,−0.827) | upper pair disappears | 1 |
| (−0.251,−0.249) | axis | 0 |
| (−0.105,−0.104) | pair appears | 2 |
| (0.304,0.305) | pair disappears | 0 |
| (0.33885,0.33887) | negative double root | 0 |
| (0.33893,0.33895) | axis | 1 |
| (0.374,0.376) | axis | 0 |
| (0.786,0.787) | axis | 1 |
| (0.999,1.001) | axis | 0 |
| (1.042,1.043) | negative double root | 0 |

**How to check the table.** For each polynomial of degree \(m\), recursively test intervals \((l,r)\) by counting sign changes of the coefficients of \((1+u)^m g((l+ru)/(1+u))\). Zero or one change counts roots exactly by Descartes' rule, including multiplicity. On a tail substitute \(l+u\) or \(r-u\). The script checks nonvanishing at every endpoint. At a discriminant root put \(U=C^2+3B\), \(V=-9A-CB\). The script checks \(U>0\), excluding triple roots. The repeated root is \(w=V/(2U)\), the third root \(C-2w\). It tests their order via \(3V-2CU\) when both are positive. At a regular sample with \(D>0\) all roots are real so Descartes' count for positive roots is exact. With \(D<0\) the unique real root has the sign of \(A\).

**Why it works.** At an axis event \(A'\ne0\) implies regularity in the original plane. At a positive double root, \(H_x\ne0\) because the discriminant root is simple. Indeed, the third root extends smoothly by the implicit function theorem. Factoring out this linear term leaves a monic quadratic up to sign, whose discriminant differs from \(D\) by a nonvanishing smooth factor. Completing its square gives a smooth fold. Everywhere else with \(y\ne0\), \(H_y=2yH_t\ne0\) on the curve.

Order the positive sheets by \(t\) between successive events. They cannot exchange places there. Events 1–2, 3–5 and 7–8 close three loops in \(t>0\). In particular the extra sheet created at event 4 is the lowest sheet and survives event 5. The six axis events form three arcs with both ends on \(t=0\). Reflection lifts each such arc to one oval, and each interior loop to two. All nine are disjoint and unnested, with positive interiors, as is also seen from the successive vertical intervals of positivity. An independent exact Bernstein subdivision by reviewer 09 gave the same count.

## Numerical search

Build with `c++ -std=c++17 -O3 work/2001-1/experiments/08-even.cpp -o /tmp/even`. Run `/tmp/even 114593 1500000 -1` or replace the final sign by 1. To inspect the rational example in floating point use `/tmp/even -1 .3 1 -.25 .375 5 4.95`. The family uses \(q=\sigma(x^3-x+d)\), \(P=-\sigma k\prod(x-z_i)\), \(3x+b\) in place of \(3x+5\). The parameters in inspection mode are \(\sigma,d,z_1,z_2,z_3,b,k\).

The search counts closed loops via a sweep of the real discriminant roots and the axis events. It filters out positive directions of the leading form and rewards higher fold counts at fixed loop count. With three real roots each of \(P,q\) the candidate total is \(3+2\#\mathrm{loops}\). On the initial 1,500,000 proposals per sign the most loops observed were three for the negative sign and two for the positive sign. Floating-point comparisons, close folds and rejection filters limit the search. Neither the numerical count nor the absence of larger counts proves an upper bound.

Additional runs used `/tmp/even 8000 700000 SIGN MODE` with each sign. Mode 1 replaces the last two factors of the cubic \(P\) by \((x-z_2)^2+z_3^2\). Mode 2 requires one real root of \(q\). Mode 3 takes \(q=\sigma(x^3+x+d)\). Mode 4 biases the sampling toward \(k\) just below 5 and \(b\) near \(5\sum z_i\), motivated by the double directions of the leading form for \(\sigma=-1\) at \(k=5\). The largest observed numbers of interior loops, listed for negative and positive signs respectively, were (2,2), (3,3), (3,2), (3,2). Modes 1–3 generically have four axis events, so two ovals from the axis arcs.

## A change at infinity giving eleven affine components

Change only the multiplier of \(P\) from \(99/20\) to \(501/100\). This time there are **seven compact and four unbounded components**. The leading form divided by \(x^6\) becomes
\[
 -(s-1)^2(s+5)+(3s-1)/100 .
\]
It has three simple roots, one negative and one each in \((0,1)\), \((1,2)\), by signs. Hence there are four smooth real points at infinity, transverse to the line at infinity. At either extreme of the \(x\)-axis there are two positive sheets. Run the same script with `--unbounded`. In increasing \(x\), the events and positive counts to their right now read

```
pair dies 0     pair born 2     axis 3          upper pair dies 1
axis 0          pair born 2     pair dies 0     ignored 0
axis 1          axis 0          axis 1          axis 0
ignored 0       pair born 2
```

The first and last folds connect the two sheets at their respective ends, giving one unbounded quotient arc on each side. Each lifts to two disjoint unbounded curves. As before, the interior pairs in events 2–4 and 6–7 form closed loops, lifting to four ovals. The three axis arcs give the remaining three ovals. Gluing the ends projectively pairs the first-quadrant arc with its third-quadrant counterpart, and likewise the other two arcs, since matching is by signed slope. This gives nine projective components. These conclusions use the same rational isolation and regularity argument as above. They do not assert optimality for either count.

For the shorter table of decimal intervals in the team's article, add `--paper` to either certificate invocation. This mode checks the reported positive counts and signs of \(V\), all the gaps of \(D\) including a split at \(-3/10\), and the positivity of \(3V-2CU\) at all eight folds. It uses the sharper lower endpoint 0.33893 for the middle zero of \(q\).
