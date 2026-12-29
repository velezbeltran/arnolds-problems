[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate universal lower bound

## A signed sweep for an angular grid

For every $m\ge3$ there is a simple straight arrangement with excess
$$
 f(m)=1+\lfloor m(m-3)/6\rfloor .
$$
Consequently for Arnold's $n$ affine lines we can use $M(n)\ge f(2\lceil n/2\rceil)$, by taking an input line at infinity when the requested size is odd. The statement gives an explicit elementary all-size estimate. The [2012 report](https://parpalak.com/download/arnold.pdf), abstract p. 1, already attributes the $O(n)$ gap to Chekanov. The family used here consists of the chords in [Füredi and Palásti](https://doi.org/10.1090/S0002-9939-1984-0760946-2), pp. 561–563, with a small angular shift. Their Lemma on p. 563 is the concurrency criterion. Their §7, Property 5, p. 565, already gives the black count $(m^2+e)/3$ at their shift, with $e=0$ for $3\mid m$ and $2$ otherwise. This gives $f(m)-2$ for $3\mid m$ and $f(m)$ otherwise. Our shift thus matters for the constant term. The linear gain below uses a separate choice of chart and nonuniform perturbations.

Put $t_i=(i+\varepsilon)\pi/m$ for $0\le i<m$ and $0<\varepsilon<1/3$. Use the lines with rows
$$
 L(t)=(\cos t,\sin t,-\sin 3t).
$$
Thus $L(t_i)\cdot(x,y,1)=0$. Interchanging coordinates gives the chord between circle angles $2t$ and $\pi-4t$, interpreted as a tangent for coincident endpoints. All vertical coefficients are positive, all directions distinct, and
$$
 \det(L(a),L(b),L(c))
 =4\sin(b-a)\sin(c-a)\sin(c-b)\sin(a+b+c)
$$
by expansion. This is nonzero at distinct grid arguments.

In a vertical sweep the initial gaps contribute $1$ for even $m$ and zero for odd $m$. If necessary, tilt the sweep slightly to order all crossings, preserving vertical coefficient signs. At the crossing $i<j$ the newly created face contributes minus the product of the remaining signs, since the two crossing factors have opposite signs in their intervening gap. Every other factor there has the sign of the ordered determinant with rows $i,j,k$, since $\sin(t_j-t_i)>0$. In their product the two sine differences involving $k$ give sign $(-1)^{j-i-1}$. For the last sine, the product over **all** $k$ has sign $(-1)^{i+j}$, by shifting $m$ consecutive grid indices by $i+j$. Canceling the two omitted terms and including the initial minus sign, the contribution is
$$
 (-1)^{\lfloor(2i+j)/m\rfloor+\lfloor(i+2j)/m\rfloor}.
$$

A negative term means $2i+j<d m\le i+2j$ for $d=1$ or $2$, never both. For $d=1$ and given $0\le i<m/3$ there are $\lfloor(m-3i)/2\rfloor$ possibilities. For $d=2$ change labels to $(i',j')=(m-j,m-i)$, giving $1\le i'<j'\le m$ and $2i'+j'\le m<i'+2j'$. This gives $\lceil(m-3i')/2\rceil$ possibilities for each $1\le i'<m/3$. Therefore with $b=\lfloor(m-1)/3\rfloor$ the number of negative terms is
$$
 N=\lfloor m/2\rfloor+bm-3b(b+1)/2 .
$$
Substitution gives $\mathbf{1}_{2\mid m}+\binom m2-2N=f(m)$ by the three residues modulo three. For even $m$ the sign product is projective and the original infinity does not meet a vertex. The intervals there alternate in color, so its affine and projective imbalances agree. Using an input line as infinity and deleting that line now gives $m-1$ simple affine lines with the very same counts as in the projective complement.

## Why the evident alternative charts do not improve the even case

For even $m$ use an extra line $L(p)$ at infinity, where $p=(a-2\varepsilon)\pi/m$, $a\in\mathbb Z$. The determinant identity pairs indices $i+j\equiv-a\pmod m$ there. Write a point on this infinity as
$$
 (x,y)=\sin(3p)(\cos p,\sin p)+u(-\sin p,\cos p).
$$
The parameter of the intersection with $L(t_i)$ is
$$
 u_i=\cos(3p)+2\cos(2t_i+p).
$$
The product of the leading coefficients $\sin(t_i-p)$ has sign $(-1)^a$. For odd $a$ every hit is doubled, so all intervals are negative. For even $a$ the two singletons give the two extreme values and every double lies between them, again with negative adjacent intervals. Thus this chart changes the signed excess to $f(m)-\lfloor(m-1+\mathbf{1}_{a\text{ odd}})/2\rfloor$. Other charts, deformations, and the true maximum remain unresolved by this argument.

## An explicit linear gain for every even size

Let
$$
 A=\arccos\sqrt{5/8},\qquad B=\arccos\sqrt{5/32},\qquad C=2A,\qquad
 \lambda=2(C-B)/\pi=0.09784688\ldots .
$$
Then **$M(n)\ge f(n)+\lambda n-10$** for every even $n\ge4$. This is still short of the even ceiling. The construction works by pairing the two outer roots of a cubic along a transversal. Reviewer 03 independently found a similar argument with smaller uniform angular freedoms. Here we use a larger freedom on an arc that contains no triple summing to zero modulo $\pi$.

### The angular freedoms

Use $d=\pi/n$ and baseline angles $t_i^0=(i+1/6)d$. Each of these in $(\pi/3,2\pi/3)$ may be changed by strictly less than $d/4$, provided it stays in that arc. The determinants and hence projective signed excess are unchanged. Indeed a triple containing at most two moving angles has its sum initially a half-integral multiple of $d$ and changes by strictly less than $d/2$. With three moving angles the sum stays strictly between $\pi$ and $2\pi$. No order changes occur.

### The transversal

Use $H:y=1+c$ with $c=5/8$ as new infinity. The intersection with $L(t)$ has abscissa
$$
 X(t)=2\sin(2t)-c\tan t.
$$
This map is odd under $t\mapsto\pi-t$. On $(0,\pi/2)$ its derivative $4\cos(2t)-c\sec^2 t$ is strictly decreasing, vanishes at $A$, and $X(B)=0$. One checks $A<\pi/3<B<C<\pi/2$ and $X(C)=-X(A)$ by substitution. For $A<t<B$ define $F(t)\in(B,C)$ by $X(F(t))=-X(t)$. Thus $L(t)$ and $L(\pi-F(t))$ meet $H$ at a common point. The same holds with all angles reflected by $s\mapsto\pi-s$.

Since $X'$ is decreasing and negative past $A$, $0<|F'|<1$, and $|F'|$ increases on $(A,B)$. In particular
$$
 |F'(t)|<1/2\qquad(A<t\le\pi/3).
$$
Indeed $z=\tan F(\pi/3)=(4\sqrt3+3\sqrt7)/5$ by solving $X(F(\pi/3))=-3\sqrt3/8$. Hence $-X'(F(\pi/3))=4(z^2-1)/(z^2+1)+5(1+z^2)/8>9$, while $-X'(\pi/3)=9/2$.

### The matching

It suffices to treat $n\ge104$, since for smaller even sizes the claimed improvement is negative. On the positive-abscissa wing choose every index $j$ with
$$
 u=\pi-t_j^0\in (B+d,C-d)
$$
except those for which $t=F^{-1}(u)$ lies within $d$ of $\pi/3$. At least $(C-B)/d-5$ indices remain. The trimmed interval contains at least $(C-B)/d-3$ grid points and $F$ maps the excluded interval to length less than $2d$. Pair each such $j$ with the nearest grid angle $t_i^0$ to $t$, breaking ties arbitrarily. The $i$ are distinct because $|F'|<1$. The point $t$ is farther than $d$ from both endpoints of $(A,B)$ by the same inequality.

If $t<\pi/3-d$, leave $t_i^0$ fixed and move $t_j^0$ to $\pi-F(t_i^0)$. Its displacement is less than $d/4$. If $t>\pi/3+d$, move $t_i^0$ toward $t$ by slightly less than half their distance, or leave it if exact. At the midpoint $s$ we have $|F(s)-u|<d/4$ by strict contraction. Thus we may take both changes strictly below $d/4$ while setting the new second angle to $\pi-F(s')$, where $s'$ denotes the chosen first angle. All changes stay on the allowed arc. Repeat on the negative-abscissa wing using the reflected grid. The two wings use disjoint labels, since both the first angles and the reflected second angles lie below $\pi/2$, with a margin of at least $\pi/2-C-d>0$. No accidental additional doubles need be retained. After making the indicated pairs, vary each unmatched angle independently in a sufficiently small open interval. The finitely many nonzero determinants and the matched points persist, and $X$ is nonconstant on every interval.

### Signs

For a matched point let $a=t_i<b=t_j$ denote the paired angles **in increasing order**, relabeling on the negative wing. Write $v=k\pi-a-b$ for the third root of $L(s)\cdot(X(a),1+c,1)=0$ in $0<s<\pi$. This follows from the determinant or the sine addition formula. Here $k=1$ on the positive wing, with $0<v<A$, since $F(t)-t<C-A=A$; on the negative wing $k=2$ with $\pi-A<v<\pi$. So $v$ lies outside the two angles in both cases, and is in a frozen part of the grid. Exactly $kn-i-j$ labels have angle below $v$ before the final generic perturbation. Indeed the offsets of the paired indices from $id,jd$ in units of $d$ lie strictly between $-1/12$ and $5/12$ and their sum plus $1/6$ is strictly between zero and one, so the claim follows on the unperturbed grid near $v$. The statement includes the two endpoint possibilities of zero or $n$ labels.

The restricted line form as a function of $s$ has sign, up to a constant, that of $\sin(s-a)\sin(s-b)\sin(s-v)$. All three roots are distinct and simple, as is also seen by multiplying the trigonometric polynomial by $e^{3is}$ to obtain a cubic in $e^{2is}$. Taking the product over the other $n-2$ labels cancels the constant sign. The two paired roots contribute $(-1)^{j-i-1}$, and $v$ contributes $(-1)^{kn-i-j}$ because excluding the pair changes the count by zero or two. The product is negative. But the paired factors on $H$ have opposite leading coefficients $\cos a,\cos b$ and a common zero, so both adjacent intervals are positive. This sign persists after the small generic perturbation. Each double therefore adds one to the projective imbalance and singletons add zero by the interval count in the paper. This gives the claimed bound.
