# 2026-12-29 · Signed singular directions and definite shifts

[2001-1](../../../catalog/2001/2001-1.json) · Partial result and numerical search for ten regular compact components of the Hessian curve of a real quintic. The first missing step is a quintic with signed excess eighteen and negative leading Hessian, or a suitable nested configuration where this excess is smaller.

## Seventeen saddles are possible

The following example was obtained by optimizing the signed count from [10-fibration.md](10-fibration.md), then rounding. Run from `work/2001-1/experiments`, with coefficients in increasing total degree and increasing x exponent.

```sh
python3 10-directions.py 49 -85 30 299 -16 -34 -148 282 292 -11 223 -476 -1 -20 -12 106 -125 48
python3 09-certify.py --rows='49 -85 30; 299 -16 -34 -148; 282 292 -11 223 -476; -1 -20 -12 106 -125 48'
```

The exact directional test gives a squarefree discriminant with eighteen real roots, **seventeen saddles and one extremum**, no base point and a strictly negative leading determinant. Reviewer 09 independently found nine unnested positive disks and no other real components by exact Bernstein subdivision (378 splits). In particular a universal bound of sixteen saddles cannot prove optimality of nine. The excess remains sixteen.

## A formula for shifts

Let \(M=D^2 f\), assume the determinant of its homogeneous cubic part is strictly negative on every real direction and fix a positive definite constant matrix \(B\). Write \(v=(\cos\theta,\sin\theta)\) modulo sign and
\[
 G(x,y,\theta)=v^tMv/(v^t Bv),\qquad H_t=\det(M+tB).
\]
Suppose \(G\) has finitely many critical points, all nondegenerate, on \(\mathbb R^2\times\mathbb{RP}^1\). When the real curve \(H_t=0\) is regular, let \(a_t,b_t\) count its even- and odd-depth ovals. Then
\[
 a_t-b_t=1+\sum_{p:\,-G(p)<t}\operatorname{sign}\det D^2G(p),
 \qquad p\text{ critical for }G .
\]

Indeed, homogenize \(v^t(M+tB)v\) in the plane coordinates to degree three and consider its zero surface \(Y_t\) in \(\mathbb{RP}^2\times\mathbb{RP}^1\). At infinity the angular derivative is nonzero on the surface since the leading matrix is indefinite. At any affine zero of rank one the vanishing direction is the kernel, and a nonzero derivative of the determinant gives a nonzero derivative of the directional quadratic. Rank zero would violate regularity. The two-sheet argument in [10-fibration.md](10-fibration.md) gives \(\chi(Y_t)=2(1-a_t+b_t)\).

On traversing an isolated critical level, the affine equation is \(G=-t\) with its level decreasing. For Morse indices 0, 1, 2, 3 the respective local changes of Euler characteristic are \(-2,+2,-2,+2\). In a small coordinate ball the first and last lose or gain a sphere. Index one replaces a cylinder by two disks and index two reverses that change, by [the Morse lemma, Theorem 1.5, p. 3](https://www.math.utoronto.ca/mgualt/Morse%20Theory/Notes1-4.pdf#page=3). Off the balls the levels are isotopic by integrating a lifting vector field for the parameter on the compact family, tangent to the ball boundaries. The contributions therefore add, even for equal critical values.

Finally for large \(|t|\), rescale the plane by \(|t|^{1/3}\) and divide the matrices by \(|t|\). The limit along a unit ray has the form \(r^3 M_3+\operatorname{sign}(t)B\). Its determinant is quadratic in \(r^3\) with positive constant and negative leading coefficient, giving one simple positive root. This describes a single oval, persistent by compactness on the projective plane. Thus the initial signed count is one.

### A necessary condition independent of nesting

Under the same hypotheses, if \(H_0=0\) has \(m\ge1\) ovals, **each sign must occur at least \(m-1\) times among the critical values of \(G\)**, counting critical points, for every such \(B\). In particular a profile with at most eight positive or at most eight negative critical values excludes ten. This requires a rigorous bound on missing critical points. Sampling does not provide one.

To see this, use the sum of Betti numbers with coefficients in \(\mathbb F_2\). A closed connected surface has total Betti number \(4-\chi\). The exterior negative region with \(r\) boundary circles has Euler characteristic \(1-r\). Its branched double in \(Y_0\) is connected since its boundary is nonempty and the two sheets meet there. It has total Betti number \(2+2r\). Every other negative region with \(s\) boundary circles is planar with Euler characteristic \(2-s\) and likewise contributes \(2s\). Each oval is counted once as a boundary circle. Hence the total on \(Y_0\) is \(2+2m\). On both ends of the shift family this number is four. Each local modification above changes the total by at most two. Indeed a sphere contributes two, and replacing an annulus by two disks either preserves the number of components or increases it by one while increasing Euler characteristic by two. Reverse the argument for the other surgery. Thus at least \(m-1\) critical points intervene on each side of zero. Zero cannot itself be a critical value by regularity.

## Algorithms and runs

```sh
c++ -O3 -std=c++17 08-signed.cpp -o /tmp/signed
c++ -O3 -std=c++17 08-shift.cpp -o /tmp/shifts
for k in 0 1 2 3; do /tmp/signed $((440+k)) 120000 "$k" 144 </dev/null; done
for k in 0 1 2 3 4 5 6 7 8 9 10 11; do
    /tmp/signed $((83090+k)) 140000 $((k%3)) 192 </dev/null
done
```

[08-signed.cpp](../experiments/08-signed.cpp) brackets sign changes in the degree-24 directional discriminant on an angular mesh. Near each root, complete pivoting estimates the Veronese point from the six-by-six matrix. The trace of the adjugate of the cubic Hessian there estimates the type. At local minima of the absolute discriminant the code tries Newton iteration on the three first derivatives of \(G\) with \(B=I\). A linearized coefficient step tries to create an additional pair of saddle directions. The mesh misses close roots and Newton iteration can fail. High-scoring trials are checked by the numerical [contour sweep](08-general.md). Modes 0 and 3 start with five real leading factors, mode 1 starts with unrestricted coefficients, and mode 2 starts from the even family. Mode 3 also favors the saddle count and leaves the leading form fixed in mutations. The first four runs reached at most 8,9,8,7 compact contours. Five of the twelve larger restarts reached nine. Combined CPU time was about 200 seconds on one core. The example above came from seed 83090, step 134845, scaled by 100.

[08-shift.cpp](../experiments/08-shift.cpp) samples angles and eliminates one plane variable from the two spatial critical equations to get a quartic. Its real roots seed Newton iterations on all three derivatives of \(G\). Parent critical points supply additional starts. The code ranks intervals between the resulting shift values, then measures the actual contour count numerically at the selected shift. The critical list can be incomplete. Some predicted tens failed this contour check. A score bonus favors trials with more critical points of both signs. A directed mutation attempts to interchange adjacent jump values of opposite signs via the derivative of a critical value with respect to the coefficients. Odd modes allow anisotropic \(B\).

```sh
f='-.15 0 .23203125 0 .5 0 .02578125 .4166666666666667 0 0 0 -.4640625 0 .25 0 -.5 0 .2475'
g='.49 -.85 .30 2.99 -.16 -.34 -1.48 2.82 2.92 -.11 2.23 -4.76 -.01 -.20 -.12 1.06 -1.25 .48'
for k in 0 1 2 3 4 5 6 7; do
    { if [ "$k" -lt 4 ]; then echo "$f"; echo "$g"; fi; } |
        /tmp/shifts $((7366+k)) 90000 $((k%4)) 12
done
```

The eight runs took about 42 CPU seconds, peaking at nine contours. Use one step with one input row and a larger angular count to print a trial profile. For example, `echo "$f" | /tmp/shifts 1 1 0 128` gives sixteen estimated critical points. Paired equal levels in this symmetric case make the intervening zero-width intervals meaningless. These are floating-point experiments. Random-library and compiler details can change their paths.

### Nested and constrained restarts

To search for nested ovals I used intervals adjoining local extrema of \(G\), where the level surface acquires or loses a sphere. A first version sometimes reset a large shift to zero and still rewarded the trial as a possible nest. I added Euler counting to the contour sweep. In a generic accepted box the closed positive region contributes one if nonempty. On every glued side subtract the number of positive intervals, and at each central corner shared by three charts add one for positive sign. A compact regular contour count exceeding the Euler characteristic of the positive region signals nesting when the leading sign is negative.

Modes 4–5 use the interval heuristic, modes 6–7 use the Euler test for selection. Modes 8–11 linearize the critical values with respect to coefficients. Differentiation at a stationary point leaves only the explicit parameter derivative. The code projects successively onto half-spaces to try to move a selected level through zero while keeping the other sampled levels on their current sides. Modes 10–11 also try indefinite spatial crossings.

The two supplemental seeds in [08-shift-seeds.txt](../experiments/08-shift-seeds.txt) came from runs 7368 and 7372. With the two shell variables above set, the further batches are reproducible as follows.

```sh
for k in 0 1 2 3 4 5 6 7; do
  { if [ "$k" -lt 4 ]; then cat 08-shift-seeds.txt; fi; } |
    /tmp/shifts $((19540+k)) 150000 $((4+k%2)) 14
  { if [ "$k" -lt 4 ]; then cat 08-shift-seeds.txt; fi; } |
    /tmp/shifts $((65590+k)) 200000 $((6+k%2)) 18
  { if [ "$k" -lt 4 ]; then echo "$f"; echo "$g"; cat 08-shift-seeds.txt; fi; } |
    /tmp/shifts $((79650+k)) 180000 $((8+k%4)) 12
done
```

These three batches took about 64, 104 and 88 CPU seconds. None exceeded nine. The Euler-guided search reached six with genuine nesting. The following rounded example has five outer ovals, one containing one inner oval. The separate exact tests give nine saddle directions and three extrema, in agreement with signed count four.

```sh
python3 09-certify.py --rows='-3 11 1; -12 6 -12 -36; -46 -6 10 -13 -9; -39 10 26 -38 19 37'
python3 10-directions.py -3 11 1 -12 6 -12 -36 -46 -6 10 -13 -9 -39 10 26 -38 19 37
```

### Many shifts per higher-degree part

[08-planes.cpp](../experiments/08-planes.cpp) caches the spatial critical points on a mesh of 112 angles. Quadratic additions to the polynomial change the directional cubic by \(a+b\cos 2\theta+c\sin 2\theta\) and leave all those spatial critical points fixed. The code matches nearby critical points of the same spatial type on consecutive angles and sweeps \(a\) over the resulting piecewise linear branch levels for 32 choices of \((b,c)\). Matching can fail near jumps to infinity and birth or death of critical pairs. A contour check remains essential. This batch scanned 9,627,168 shift lines in about 45 CPU seconds. No contour check exceeded nine.

```sh
c++ -O3 -std=c++17 08-planes.cpp -o /tmp/planes
for k in 0 1 2 3 4 5 6 7; do
  { if [ "$k" -lt 4 ]; then echo "$f"; echo "$g"; cat 08-shift-seeds.txt; fi; } |
    /tmp/planes $((19450+k)) 46000 112 32 $((k%4))
done
```
