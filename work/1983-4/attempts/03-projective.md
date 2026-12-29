[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Partial result

## Exact losses in the upper bound

For distinct straight affine lines, including any parallelism and concurrence, I derive an identity for the signed difference Δ (black minus white), and necessary conditions for equality in the combined upper bound. Exchange colors first to obtain Δ ≥ 0. The first unresolved step is realizing the prescribed directions together with the projective face constraints for general even n.

The numerical bound for simple crossings and pairs of parallels follows already by optimizing the combined estimate in S. Belev, R. Parpalak, D. Utkin, [Задача Арнольда](https://parpalak.com/download/arnold.pdf), §8.2 p. 40, using (23) p. 17 and Theorems 7–9 pp. 13–15. They discuss excluding degeneracies in §2. The following direct identity quantifies the penalty of each higher multiplicity and tracks where individual defects must be. I do not claim priority for the bound. The same paper's tables pp. 34–39 concern wiring diagrams whose straight realizability needs separate proof.

### Even n = 2m ≥ 4

Projectivize the n lines, keeping the infinity line H separate. Exclude a pencil until the end. The product of defining forms gives a well-defined coloring since its degree is even. Write C = n(n−1)/2. For every projective vertex v let r be its multiplicity, and put

    R = Σ_v (binom(r,2) + r − 3),    T = Σ_v r(r−2).

Write D for the sum of (number of sides − 3) over projective black faces. Each closed face is a convex polygon in some chart. Indeed, fixing signs gives a closed pointed cone in three dimensions because the forms have no common nonzero kernel. The sum of the signed forms is strictly positive there away from the origin, so the section at value 1 is compact. A pair of opposite cones gives a single projective face. The same argument shows H cuts the interior in at most one interval, and splits such a face into two affine faces.

There are E = Σ r = 2C−T edges, by counting on lines, and F = 1+Σ(r−1) faces by Euler. Each edge belongs to one black face. The projective difference is therefore

    2(E−D)/3 − F = (C−3−R−2D)/3.

On H mark all intersections with the arrangement, including simple hits (r=1). Let o count odd hits and g,h count even hits flanked by black, white intervals respectively. The signs change just at odd hits. Hence the numbers of black and white intervals are g+o/2 and h+o/2 by counting endpoints. This also covers o=0. Let a and z count the black intervals having respectively two and zero even endpoints. Then a−z = g−o/2. Every interval counted by a is a diagonal between vertices of a black polygon and forces at least one defect there. Different intervals cut different faces. Thus t = D−a ≥ 0. Also s = m−o/2−g−h ≥ 0 by counting lines. Elimination gives

    2g = m+D−z−t−h−s,
    Δ = C/3−1+n/4 − [2R+D+3(z+t+3h+s)]/6.             (1)

Indeed the affine difference adds g−h to the projective one. This identity also charges a diagonal between two actual vertices when one has odd multiplicity through the available slack t.

Put d = 2C mod 3 in {0,2}. Then

    Δ ≤ U = C/3−1+floor(n/4)−d/6.

Any r ≥ 3 gives R ≥ 3, strictly missing U since d+3(m mod 2) ≤ 5. Otherwise s=T=R=0, D=d+3j for j ≥ 0, and the loss numerator after subtracting d is 3(j+z+t+3h). The parenthesis has parity m by the first identity in (1). In fact

    U−Δ = [j+z+t+3h−(m mod 2)]/2.

A projective pencil is either affine concurrent with Δ=0 or all parallel with Δ=1, below U for n ≥ 4.

Equality forces h=0, so every doubled direction lies between two black intervals. The only possibilities are

* m even, D=d and z=t=0,
* m odd, D=d+3 and z=t=0,
* m odd, D=d and z+t=1.

In each case g follows from (1). At t=0 every black face is triangular except the a quadrilaterals cut along diagonals by H. At z=0 each black arc between successive odd hits contains a doubled direction whenever odd hits exist.

### Odd n ≥ 3

Include H as an arrangement line and apply only the projective count to n+1 lines. The complement is precisely the affine complement with its colors. Now put C=n(n+1)/2 and d=2C mod 3. Then Δ ≤ (C−3−2d)/3. Indeed D ≡ 2C−T modulo 3. A triple point contributes 3 to both T and R, preserving the congruence and costing at least 1 in Δ. A higher multiplicity contributes at least 7 to R, already more than 2d. The pencil case gives alternating parallel strips with difference zero. Equality requires simple crossings, no parallels and D=d.

No computational assumptions enter these counts.
