# [1983-5](../../../catalog/1983/1983-5.json) · A periodic plane mesh with a slice gain

29 December 2026. This note proves an interior construction. Boundary, exceptional-edge repair and use of the mesh in a three-variable lower bound require separate arguments.

Use exponents $(i,j)$ of $X,Y$ and write $r=j-ki$, $k\ge2$ even. In transformed coordinates $(i,r)$ use the following signs and horizontal slopes, indexed at $i=0,\ldots,5$ and from top to bottom at $r=0,1,2,3$.
~~~
+ - + + - +      -3547 -2836 -2816 -2776 5542 6433
- - - - - +      -4480 -2796  1669  1769 1869 1969
- + - - - -      -2834 -2776 -2756 -2736 5541 5561
- + - + + -      -2895 -2876 -2856  1057 1157 6413
~~~
Use period four vertically and period six horizontally, with 10000 added to slopes on each horizontal period shift. Write the extended table as $s(i,r)$. Set $H(1,r)=0$ and $H(i+1,r)-H(i,r)=s(i,r)$. Each row sums to zero on its first period, so $H(i+6,r)=H(i,r)+10000i$ in every row. In particular $H(i,r)-(10000/12)i(i-6)$ is periodic. Use height
$$
                h(i,j)=B r^2+ H(i,r)
$$
with $B$ sufficiently large and coefficient equal to the given sign times $t^{h(i,j)}$, $t>0$ tending to zero. This describes any finite patch of the lattice, with $B$ taken before $t$.

## Interior triangles

Each strip between consecutive rows $r,r+1$ triangulates by merging the two ordered slope lists. Indeed their entries are strictly increasing with no shared entries. For each unit step $i$ to $i+1$ of row $r+b$ ($b=0,1$) the third vertex in row $r+1-b$ has index
$$
        m=\min\{u:s(u,r+1-b)>s(i,r+b)\}.
$$
A supporting plane with horizontal slope $s(i,r+b)$ exposes exactly these three in the strip. Larger $B$ places all other rows strictly above, by the periodic quadratic formula for $H$ and the strict quadratic gap in $r$. The triangles are unimodular and tile the strip by advancing the appropriate endpoint of the edge between rows in the merged slope order.

In every triangle $j$ is distinct at all three vertices. Order them by increasing $j$ as $a,b,c$ with original coordinates $(i_u,j_u)$ and signs $\sigma_u$. At the real solution of the trinomial polar equations $P=YP_Y=0$, the signed term values are proportional to $(j_c-j_b,-(j_c-j_a),j_b-j_a)$. Unimodularity gives exactly one real torus solution, simple, by taking the two ratios as coordinates. Its $P_{YY}$ has the sign of the outer terms. In the positive case the sign of $P_X$ equals the sign of
$$
  \operatorname{sgn}(X)\big[(i_a-i_b)(j_c-j_b)+(i_c-i_b)(j_b-j_a)\big].
$$
**No triangle has both derivatives positive.** The following full check uses only the table above. The parity and determinant signs are independent of even $k\ge2$ since ordering is then lexicographic in $(i,r)$ in each strip, and shear preserves determinants. The signs repeat under the translations by six and four.

```python
R = [[-3547,-2836,-2816,-2776,5542,6433],
     [-4480,-2796,1669,1769,1869,1969],
     [-2834,-2776,-2756,-2736,5541,5561],
     [-2895,-2876,-2856,1057,1157,6413]]
S = ["+-++-+", "-----+", "-+----", "-+-++-"]
def slope(i,r):
    return R[r%4][i%6]+10000*(i//6)
for r in range(4):
    for h in [0,1]:
        for i in range(6):
            z = slope(i,r+h)
            m = next(u for u in range(-12,16) if slope(u,r+1-h)>=z)
            assert slope(m-1,r+1-h)<z<slope(m,r+1-h)
            U = sorted([(i,r+h),(i+1,r+h),(m,r+1-h)])
            (a,A),(b,B),(c,C) = [(x,2*x+y) for x,y in U]
            D = (a-b)*(C-B)+(c-b)*(B-A)
            assert A<B<C and abs(D)==1
            for X in [-1,1]:
                for Y in [-1,1]:
                    signs = [(-1 if S[y%4][x%6]=='-' else 1)
                             * X**(x%2) * Y**(y%2) for x,y in U]
                    if signs==[1,-1,1]:
                        assert X*D<0
```

## Slices

For any $r\in4\mathbb Z$, set $w=-t^{B(2r+1)}Y$ and choose $0<\epsilon<1/(k+1)$ fixed. Use slices $c<d$ corresponding respectively to $w=1+\epsilon,1-\epsilon$. At this scale all columns expose the point in row $r$, with a simultaneous tie in row $r+1$ just for $i\equiv1\pmod6$. Indeed the height differences $H(i,1)-H(i,0)$ for $0\le i<6$ are $(933,0,40,4525,9070,5397)$, and other rows are strictly higher. The exposed lower chain in $i$ is strictly convex. Thus both endpoint slices have one simple real root per consecutive pair by the binomial limit. For the variable $U=XY^k$, the exposed signed coefficients after factoring $Y^r$ are the original signs at row zero except that a tied column has coefficient $w-1$.

In an unaltered interior patch, there is no polar point $P=P_Y=0$ in the closed strip from $c$ to $d$ for small $t$. In the scale of each adjacent pair with no tie, the binomial has distinct $Y$ exponents. In the two pairs meeting a tied column, the root functions at fixed $w\ne1$ in their own positive $X$ rescalings are respectively
$$
            -w^{-k}/(w-1),\qquad -(w-1)w^{-k}.
$$
Their only positive stationary arguments are $k/(k+1)$ and $k/(k-1)$ respectively, both outside the strip. This also follows by solving the trinomial polar equations directly, which excludes $w=1$. For a sequence escaping these pair scales with $w$ still in the strip, the maximum magnitude among individual monomials can only be attained to comparable order by a single column, where one or two distinct $Y$ exponents forbid simultaneous vanishing. These assertions concern roots and polar points whose dominant terms are in the indicated patch. For a finite polynomial they apply whenever these are the exposed chains, with the remaining boundary columns treated separately.

A simple root with $P_X<0$ has $P_Y>0$ exactly for positive $dX/dY$. The tied column is odd and its neighbors even, both with positive exposed coefficients, since $r$ is divisible by four. At $w>1$ both roots are negative and at $w<1$ both positive. At the root between the tied column and its successor the derivative $P_X$ is negative on the $w>1$ side and positive on the other side, by differentiating $X^i$ times the linear factor there. This root has positive $dX/dY$ on both sides. At the root between the predecessor and tied column the derivative $P_X$ is positive on the $w>1$ side and negative on the other side, with negative $dX/dY$ throughout both sides. All signs persist by simple-root convergence at the endpoints. All untied pairs give the same counts on both sides, their roots being nonzero constants times $w^{-k}$ in their own rescalings. Thus the count of $P_X<0,P_Y>0$ at $c$ minus that at $d$ gains **one per tied column** with both neighbors in the patch. The full-lattice density of such centers is $1/24$.
