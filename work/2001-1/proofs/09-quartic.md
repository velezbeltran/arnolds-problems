# Quartic Hessians by compact and noncompact counts · 2026-12-29

[2001-1(a,b)](../../../catalog/2001/2001-1.json), printed pp. 137–138, comment pp. 621–622. **Candidate classification of the two counts in degree four**, using [07's six-component argument](../attempts/07-quartic.md), audited below. This does not classify mutual placement, singularity types or the other classes of graphs in the question. No claim of priority.

Write $C,U$ for the numbers of compact and noncompact connected components of the affine real zero set of $H=\det D^2 f$. Include isolated points. The attainable pairs for polynomials of degree exactly four are
$$
 0\le U\le4,\qquad 0\le C\le4-\lceil U/2\rceil.
$$
All witnesses except the elementary zero-compact cases below have regular real projective curves. The printed problem uses connected components of the affine graph, so projection identifies the requested counts with these affine counts. It does not restrict the graph Hessian to nonsingular curves. [Ortiz-Rodríguez and Sottile, Theorem 2 and Figure 2, pp. 3–6](https://arxiv.org/pdf/math/0504040) attain $(4,0),(3,2),(2,4)$ and report a computational search concerning $(3,4)$. The negative search is not used in the upper bound. I checked these three examples separately by [exact subdivision](09-certify.md).

## Normalization, equality and a prescribed perturbation

Zero and constant determinants are immediate. Factor the actual affine polynomial $H$ over the reals, ignoring multiplicities. For a geometrically irreducible factor of degree $m$ use the normalization of its projective closure. The genus is $g=p-\delta$, where $p=(m-1)(m-2)/2$ and $\delta$ is the sum of local delta invariants. These formulas follow from the finite normalization exact sequence and the plane arithmetic genus. Each fiber has at most $1+\delta_P$ points by taking independent residues modulo the diagonal. See [Stacks, Lemma 53.2.9](https://stacks.math.columbia.edu/tag/0BY4), [§53.9](https://stacks.math.columbia.edu/tag/0BYA), [Lemma 33.40.5](https://stacks.math.columbia.edu/tag/0C42), and [07's normalization proof](../attempts/07-affine-bound.md). The real normalization has at most $g+1$ circles by Harnack, also obtained by capping the boundary of its conjugation quotient. A real point missed by the real normalization has at least two conjugate preimages and hence costs at least one unit of $\delta$. Such points are isolated since the real normalization is compact with closed image and there are only finitely many missed points.

Mark all real preimages of the line at infinity. The number $j$ of marks is at most $m$ by the degree of the pulled-back line divisor. If $i$ circles carry marks, removing them gives $j$ unbounded open arcs and at most $g+1-i$ unmarked circles. Each arc has unbounded image, because its endpoints map to infinity. Images can merge, which cannot increase either count. With $\delta_\infty$ the total delta invariant at infinity, this proves
$$
 U\le j,\qquad C\le p+1-i-\delta_\infty .
$$
A real irreducible factor which splits over the complex numbers is the product of two conjugates and contributes at most $m^2/4$ isolated points by Bézout. Adding bounds on the factors is valid since they are closed and have finitely many connected components. Thus factors of degrees one, two, three contribute at most $0,1,2$ compact and $1,2,4$ total, respectively. A reducible quartic has at most two compact and five total. A geometrically irreducible quartic has $C\le4$, or $C\le3$ when $U>0$.

The cases to exclude are therefore $(3,4)$ and $(3,3)$. In both, equality for $C$ forces $i=1$, $\delta_\infty=0$ and precisely $\delta$ missed affine points. They exhaust the singularity budget, so the remaining projective curve is regular everywhere, including at infinity. The marked circle has no identifications, hence $j=U$. There are at most three isolated points, no three collinear by Bézout with the irreducible quartic. For $j=4$ all infinity intersections are transverse. For $j=3$ they are two transverse crossings and one ordinary tangency: the one remaining intersection multiplicity cannot come from a nonreal pair.

One small potential perturbation handles both finite defects and the possible tangency. Complete the isolated points to a noncollinear triple if necessary, placing it at $0,(1,0),(0,1)$ by affine coordinates. A quadratic prescribes the Hessian at zero. Next $xy^2,x^2y$ prescribe respectively the $yy$ entry at $(1,0)$ and the $xx$ entry at $(0,1)$. Then $x^4,x^3y,xy^3,y^4$ independently adjust the four remaining entries. At a rank-one defect the determinant differential is nonzero. At rank zero one can choose either sign of the determinant of the perturbing matrix. Thus for all sufficiently small positive perturbation parameters the new determinant at each defect has sign opposite to the unchanged sign on a fixed surrounding small circle. This forces a compact zero component in each disjoint disk.

At a smooth infinity tangency $v$ the leading Hessian matrix has rank one, since a zero matrix would give a singular point. Let $w$ be its kernel direction. For one of $L=x,y,x+y$ both $L(v),L(w)$ are nonzero. The polynomial
$$
 L^3-L^4/2
$$
has zero Hessian at all three interpolation points, whereas its top term has $D_w^2(-L^4/2)(v)=-6L(v)^2L(w)^2\ne0$. An arbitrary multiple therefore sets the first-order variation of the determinant at $v$ independently. Choose its sign opposite to the common sign on either side of the double root on the line at infinity. The two simple roots persist, and two new roots appear near the tangency by continuity, necessarily simple by degree. The marked projective circle persists in a thin tube and contains all four intersections. The other regular circles persist away from infinity. A further small generic perturbation keeps all these transverse intersections and strict signs. Thus either forbidden pair would produce the regular $(3,4)$ configuration excluded by 07. In particular there is no assumption that an arbitrary smoothing preserves an isolated zero or a tangency.

## Independent check of the regular exclusion

I find no substantive gap in [07's quartic proof](../attempts/07-quartic.md). I checked the normal forms and both matrix expansions directly. The two-real-factor case gives $-9u^2-12bu+36-12b^2$ after division by $t^2$, excluding four simple directions. In the definite case the diagonalization parameter must exceed six. In the normalized form $0<a<1/3$, the trace of $Q$ is $(1-a)(1+t^2)$, so at $h=0$ the matrix has rank one. The endpoint square follows by expanding
$$
 (1-at^2)(bt+c/2)+2at(bt^2/2+ct)=bt+c(1+3at^2)/2.
$$
In particular none of the endpoint linear conditions vanishes identically. Generic cubic coefficients avoid all four. Then $R/h$ has poles, and shifting its constant term avoids its finitely many critical values after fixing the degree at infinity. Avoiding rank zero in the plane simultaneously is possible since the forbidden image of the two affine coordinates in the three constant-matrix parameters has zero volume. These perturbations are allowed after the preceding sign and transverse-intersection arguments.

A simple real determinant root of the conic matrix forces corank one and nonzero angle derivative at the kernel point. As $h\ne0$ there, the critical point is affine and its Morse type is given by $Q$. This also proves smoothness of the incidence surface. The plane projection has the fold model at rank one by completing the square, and its covering need not be globally trivial for the Euler count. Four projective components require four disjoint disks without nesting by degree and the parity of projective homology. If the exterior were positive the four negative disks would give Euler characteristic eight, larger than the available six critical points. Thus the exterior is negative, giving Euler characteristic minus six and six real saddles.

Two useful strict inequalities close possible endpoint loopholes. In 07's notation put $u=\alpha^2$, $b_0=(3u-1)/(3u(1+u))$. Then
$$
 3u b_0^2+(1+u^2)b_0-u=-4(1-u)^2/[3(1+u)^2]<0.
$$
Since $a$ is the positive root, $a>b_0$. This proves $B/\alpha>\rho$, and $3a<1$ gives $\alpha/B>\rho$. As $0<\rho<1$, the two squared inequalities are stronger than the inequalities with $\rho^6$ needed in the summed endpoint test. The six roots therefore cannot concentrate in one negative interval. For two arguments $|s|,|t|<\alpha$ the expression $1+s^2t^2-a(s^2+t^2+4st)$ is positive. This is immediate if the parentheses are negative and otherwise follows from
$$
 3+3s^2t^2-s^2-t^2-4st=2(1-st)^2+(1-s^2)(1-t^2)>0 .
$$
The reciprocal chart handles the other interval. Thus each separating line hits the opposite negative gap without needing a specified coordinate direction. The product of the two line equations changes sign once between the positive arcs on either path along infinity. A single positive definite disk containing both arcs cannot avoid the two lines. But the completed conic with constant $R/h<0$ gives strict negativity on the entire corresponding projective line, so that disk would avoid both. This contradiction is specific to all four marks lying on one oval.

## Exact witnesses for all pairs

For each row let
$$
 f=x^4+s x^2y^2+cxy^2+dy^3+ex^2+jxy+gy^2.
$$
The finite cuts in the table are abscissas. The binary words are the Descartes variations for the discriminant on successive intervals, including both infinite tails.

| $s,c,d,e,j,g$ | Cuts | Variations | $(C,U)$ |
|---|---|---|---|
| $-1,-2,2,1,2,2$ | $-8,-4,0$ | 0101 | (1,1) |
| $-1,0,2,-2,-2,1$ | $-4,-1,-1/2,1/2,3/4$ | 011011 | (2,1) |
| $-1,2,3,0,-1,-2$ | $-4,-1/4,-1/8,-1/16,0,2$ | 0111111 | (3,1) |
| $1,1,2,2,0,1$ | $-14,-8,0,12$ | 01010 | (0,3) |
| $1,2,2,0,1,3$ | $-16,-1/2,-9/64,5/32,8,12$ | 0110110 | (1,3) |
| $1,-1,-1/25,-5,-2,0$ | $-32,0,1/4,3/8,1/2,1$ | 0111111 | (2,3) |

To check the table set $u=12x^2+2e$, $v=2sx^2+2cx+2g$, $w=4sx+2c$. Then
$$
 H=(u+2sy^2)(v+6dy)-(wy+j)^2=ay^3+by^2+ly+h,\quad a=12sd.
$$
Use
$$
 D=b^2 l^2-4al^3-4b^3h-27a^2h^2+18ablh,\quad W=27a^2 h-9abl+2b^3.
$$
The degree of $D$ is ten with leading sign $s$. On each finite interval $(p,q)$ apply the sign test to $(1+z)^{10}D((p+qz)/(1+z))$. On the tails substitute $q-z$ and $p+z$. The zero or one variations give exact root counts with multiplicities. No endpoint vanishes. On every interval with one root the analogous test for $W$ with its own degree gives zero changes and $aW>0$ by endpoint substitution. Run [the exact script](../experiments/09-quartic.py) from the repository root with Python 3.11 or later and assertions enabled.

```sh
python3 work/2001-1/experiments/09-quartic.py
```

At each simple discriminant zero the double root $y_0$ differs from the third $y_1$ by $W/[2a(b^2-3al)]$, by coefficient comparison, with $b^2-3al>0$. Thus every fold joins the two **upper** sheets. It is smooth since splitting off the simple root leaves a quadratic with simply vanishing discriminant. The lowest sheet extends over the whole real line. The remaining two form one oval for each bounded interval of $D>0$ and one unbounded component for each positive tail. The signs and counts in the table follow.

At infinity the restriction is $12x^2(2s x^2-y^2)$ with one ordinary tangency at $[0:1:0]$ and two further simple roots for $s=1$. The projective derivative in $z$ at the tangency is $12sd\ne0$. Adding $\epsilon y^4$ to $f$ changes the determinant at this point to $24s\epsilon$. For small $s\epsilon>0$ the tangency splits into two simple marks on the same circle, increasing $U$ by one while leaving $C$ unchanged. For $s=-1$ and $\epsilon>0$ the sole mark disappears, yielding $U=0$ and one extra compact component. Compactness and projective smoothness exclude changes elsewhere. These operations give all remaining pairs except $(0,0),(1,0),(0,1),(0,2)$. They are realized respectively by
$$
 x^4+x^2+y^2,\qquad
 (x^2+y^2)^2/4+(x^2-y^2)/2,\qquad
 x^4+y^2,\qquad x^4-x^2+y^2.
$$
For the second witness the determinant $3(x^2+y^2)^2+2(y^2-x^2)-1$ has exactly one simple positive radial root on each ray. The remaining three determinants are respectively $24x^2+4$, $24x^2$ and $24x^2-4$.
