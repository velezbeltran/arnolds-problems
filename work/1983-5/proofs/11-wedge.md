# [1983-5](../../../catalog/1983/1983-5.json) · A four-triangle change in a radial fan

29 December 2026. **Candidate auxiliary argument**, conditional on the all-multiplicity fan and its baseline sign count (14). This is the local change found independently by reviewers 11 and 14, with a packing estimate. It gives positive density of improvements. No modification to the main paper is assumed.

Let the lattice coordinates be the powers of $x,y$. Write $|p|=p_x+p_y$ in the nonnegative quadrant, and subdivide the degree-$d$ triangle using homogeneous radial heights along all primitive rays. The constant term is negative. The initial signs are negative on the even-even lattice and positive elsewhere. We seek to increase
$$
 \#\{F=F_y=0:\ F_x<0,\ F_{yy}<0\}
       +\#\{\text{negative Morse maxima of }F\}.
$$
The first term counts rightmost folds with negative numerator. Its counterpart with $F_x>0$ is called the left count. In the unmodified fan the same lower bound applies to either orientation. We use fully real stationary and projection counts and simply split leading forms.

### The four triangles

Choose two coprime odd integers $P,S$ in the respective intervals
$$
 .410d<P<.420d,\qquad .595d<S<.605d.
$$
There is a unique pair of positive lattice vectors $p,s$ with $|p|=P$, $|s|=S$ and $\det(p,s)=-1$. Indeed choose the residue $0<p_x<P$ satisfying $p_x S\equiv -1\pmod P$, then $s_x=(1+p_x S)/P$. Exclude pairs with either $p_x$ or $p_y$ below 100, a loss $O(d)$, since for each $P$ and fixed residue $p_x$ there are boundedly many choices of $S$.

Put $q=2p,\ r=2s-p,\ v=3s-2p$. Then $p,s,r,v$ are consecutive primitive rays in clockwise order. Consecutive determinants are $-1$ and consecutive total degrees sum to more than $d$, ruling out an intervening ray by unimodularity. Indeed
$$
 .770d<|r|<.800d,\quad .820d<|q|<.840d,\quad
 .945d<|v|<.995d.
$$
The coordinates $s_y,r_y,q_y,v_y$ are strictly increasing in this order, by $s_y=(S p_y-1)/P$ and the exclusion of small $p_y$. The same holds in the first coordinate. The closed cone between $p,v$ contains just the six lattice points $0,p,q,s,r,v$ in our degree triangle. Here $p$ is the midpoint of $0q$ and $r$ the midpoint of $sv$.

Use large convex homogeneous kinks on rays $p,v$, followed by a sufficiently small strictly convex angular perturbation, piecewise linear between consecutive primitive rays. This separates the closed cone for lower faces: the initial support plane on the cone is strictly below every exterior lattice point, so each new lower face supported on a two-dimensional polygon of the cone persists against all exterior points for small perturbations. The origin fan consists locally of $0qs$ (with $p$ on its edge), $0sr,0rv$. The remaining two triangles $qsr,qrv$ follow since $r$ lies strictly below the chord $sv$. Indeed in basis $p,s$ the coordinates of $q,s,r,v$ are $(2,0),(0,1),(-1,2),(-2,3)$, giving convex hull $0qv$ with $s,r$ interior. Thus the list exhausts the area and no other old triangle involves $r$.

Suppose $s_x$ is even. Then $q_x,s_x,v_x$ are even and $r_x$ is odd, by the determinant condition. Change only the coefficient sign at $r$. In the four triangles involving it the only effect is reflection $X\mapsto-X$ in the scaled variables. At a simple polar solution with distinct second exponents, the three term values ordered by those exponents alternate, and $F_{yy}$ has the sign of the outer two. Thus $F_{yy}<0$ in $0sr,0rv$ (origin lowest) and in $qsr$ ($q$ highest). In $qrv$ we have $F_{yy}>0$ as $q$ is in the middle with negative term. Before the change the outer terms here are positive so $X=Y=1$ up to positive scaling of the two coordinates. In particular $F_x>0$: the point at ordinate $q_y$ on the line $rv$ is strictly to the right of $q$, since $v$ is clockwise from $p$ and $r$ is between $s$ and $v$, with $r_y<q_y<v_y$. Thus precisely one bad right fold is removed and converted to a bad left fold. Right height maxima total half the folds up to $O(d)$ independently, by alternation on components cut at infinity, so the good right count increases by one per change up to a total error $O(d)$.

No change affects the ordinary stationary count. In the radial sectors of multiplicity above one none of the neighboring primitive rays changes sign, as both neighbors of $r$ are of multiplicity one. For the generic nonradial triangles after removal of the constant, all unimodular stationary tests work regardless of coefficient signs. The negative maxima selected at radial peaks are therefore preserved. No changed exponent is on the degree-$d$ boundary.

### Density

Distinct wedges are disjoint in angular interior since only the first primitive ray in each four-ray list can be selected as a first ray. Thus the required large kinks can be taken simultaneously, followed by one generic strictly convex angular perturbation. The number of coprime odd pairs is asymptotic to
$$
 (0.01)^2d^2\cdot\frac14\prod_{\text{odd primes }p}(1-p^{-2}).
$$
For the needed elementary lower bound, the two intervals contain $(0.005d+O(1))^2$ odd pairs in total and the pairs sharing an odd divisor $j>1$ contribute at most $(0.005d/j+O(1))^2$ per $j\le d$. Summing over odd $j\ge3$ gives a relative asymptotic loss below $1/4$ since $\sum_{k\ge1}1/(2k+1)^2<\sum_{k\ge1}1/(4k(k+1))=1/4$.

Since $S$ is odd, exactly one coordinate of $s$ is even. Either keep all wedges where $s_x$ is even, or use all those where $s_y$ is even after interchanging coordinates in the entire construction, whichever set is larger. In the latter construction the wedges are counterclockwise, so replace right by left in the argument, then reflect the first coordinate globally. Hence the improvement is at least $9\cdot10^{-6}d^2$ for all sufficiently large $d$ over any common baseline valid in both orientations up to $o(d^2)$.

