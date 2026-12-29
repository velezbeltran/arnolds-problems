# [1983-5](../../../catalog/1983/1983-5.json) · Negative radial pairs

29 December 2026. Additional gain for [14-radial](14-radial.md), from **odd** multiplicities. We use [13-single](13-single.md)'s first range with $n=2m+1\ge3$. The improvement in negative maxima plus right folds with negative numerator is, up to any fixed finite cutoff,
$$
 \sum_{n\ge3\text{ odd}}\frac1{\pi^2 n(n+1)(2n+1)}.
$$

In detail take coprime $P,S$ with
$$
 \frac d{n+1}<P<\frac dn,\qquad
 nP<S<\min(d,(2n+1)P-d).
$$
Use the same $p,s,s'=2np-s$ as in 13-single, omitting the same edge strips. Then $\det(p,s)=-1$ and $\det(p,s')=1$. These single rays are the immediate neighbors of $p$, with $s'_y<n p_y<s_y$ and both ordinates strictly above $p_y$. Suppose both $p_y,s_y$ are odd.

Choose $0<r_1<\cdots<r_m$ and take
$$
 f_p(U)=-1+A U\prod_{j=1}^m((U+r_j)^2+\epsilon)
$$
with $\epsilon>0$ sufficiently small and then $A>0$ large. At zero $\epsilon$, the derivative has $m$ simple roots at $-r_j$ giving maxima, and one between each pair of consecutive distinct zeros of $f_p+1$, by Rolle and the degree bound. Thus all persist with negative arguments, and their values remain negative for $f_p$ since $U<0$. Since $s+s'=2n p$, the angular stationary equation in 14-radial still has two simple real solutions at each such root, its right side using $U^{2n}>0$. Hence all the negative maxima persist. The terminal coefficient is positive as before. The other ordinary tests on nonradial triangles require no sign changes or magnitude restrictions.

For either neighbor $v=s,s'$ put $\kappa=v_y/p_y$. Consider
$$
 g(U)=Uf_p'(U)-\kappa f_p(U).
$$
Initially take $\epsilon=0$ and $1/A=0$ in $g/A$. There is a simple root at zero since $1-\kappa<0$. The remaining roots consist of the $m$ simple roots $-r_j$, one in each of the $m-1$ intervening gaps by Rolle applied to $(f_p+1)/(A|U|^\kappa)$, and one extra. For $\kappa>n$ this last root lies in $(-\infty,-r_m)$ by decay to zero at the infinite end. For $\kappa<n$ there is an extra positive root since the derivative of $g/A$ at zero is negative and its leading coefficient positive. The degree bound $n$ proves simplicity throughout. At small $\epsilon$ and then sufficiently large $A$ these roots persist, the zero root moving slightly to the positive side since $g(0)=\kappa$. The sign of $f_p$ at the extra positive root is positive, and at the small positive root it is positive too by $f_p=Uf_p'/\kappa$. Thus all give genuine folds with nonzero $U,V$, where $V=-f_p(U)$ in the normalized neighboring monomial. Positive neighboring coefficients other than one do not change this sign test.

The numerator sign is the sign of $U g'(U)$. Near $-r_j$ it is negative, by the limiting value $U^2 f_p''(U)/A<0$ there. At the small positive root it is negative. Consequently by alternation it is positive in all the negative gaps and at the extra root on each side. On a negative argument $V>0$, so $X<0$ by unimodularity and $v_y$ odd. At the extra positive argument $V<0$, so $X<0$ by $p_y$ odd. Using
$$
 X F_X=\det(p,v) f_p(U)/p_y
$$
in the sector, the positive numerators in the negative gaps are right precisely for $v=s'$. Both extra positive numerators are left, since the negative extra argument occurs at $s$ and the positive one at $s'$. Thus there are $m-1$ bad right folds instead of $m$.

There are no horizontal edges in the sectors. The terminal sign is unchanged, and all affected nonterminal multiples occur only in the sectors or the ordinary stationary counts. Thus this may be used at all eligible odd rays simultaneously. The neighboring singles are unmodified by the earlier rules. Indeed any changed single adjacent to a multiple in those rules is internal to a listed sector, where the only odd multiple of size above one occurs at a triple in [15-triple-end](15-triple-end.md) or [13-ends](13-ends.md). There the neighbor sum is seven or five times the triple ray, respectively, not six. No earlier change uses the present odd-multiplicity argument.

Finally the triangle area per $n$ is $d^2/[2n(n+1)(2n+1)]$. In the two conventions exactly one passes the parity test when $P+S$ is odd, since the nonzero vector $p+s$ modulo two must have one even coordinate, where $p,s$ are necessarily both odd. Neither passes if $P+S$ is even. Thus the mean primitive density is $2/\pi^2$ by the same parity count as in 14-radial, giving the stated coefficient.

## Symmetric low neighbors at a triple ray

The same negative argument pairs give another gain $1/(560\pi^2)$. Use coprime sizes $P,H$ satisfying
$$
 3P+H>d,\qquad 4P-2H<d,\qquad 2P+3H<d.
$$
Then $P/3<H<P/2$. Take positive vectors $p,h$ of these sizes with determinant one and discard bounded strips at the walls as in [13-ends](13-ends.md). The consecutive clockwise rays are
$$
 u=p+h,\quad a=2p+h,\quad p,\quad r=3p-h,\quad b=2p-h,\quad c=3p-2h.
$$
All consecutive determinants equal $-1$ and sums exceed $d$, in particular $|b|+|c|=5P-3H>3P+H$. The multiplicities are $2,1,3,1,2,1$. Thus $a,r$ are below $z=3p$, while $B=2b$ is above $z,r,c$. Isolate the sector from $p$ to $b$ by strong endpoint bends. Its hull $0zB$ has normalized area six with $r=z/3+B/2$, so the origin sectors of area five leave precisely the residual triangle $zrB$.

Require $p_y$ odd. Use the new negative argument model at $p$ with $m=1$, negate $r$ only among the single rays, and use the usual $f_b(-U)$ at $b$. Since $a+r=5p$ the angular equation at the triple has two real roots for each negative stationary argument by the negative coefficient product, retaining the negative maximum. Since $r+c=3b$ the double ray sees a common character on both adjacent sectors, with no positive numerators there. On $zrB$ the numerator remains negative since the even-even vertex is highest.

At $p$ both ratios lie strictly between one and three. Thus the only positive numerator on each side is the extra positive argument, where $f_p>0$. On the left $Z^a<0$ gives $X<0$ since $p_y$ is odd. On the right $Z^r>0$ gives $X>0$. Thus $F_X<0$ on both sides instead of one. The terminal sign at $z$ remains positive, no other changed coefficient is visible outside, and there are no horizontal transitions here.

The triple has neighbor sum $5p$, ruling out the preceding asymmetric case and 15-triple-end. In the second family of 13-ends, $u$ would have to start a double run with $d-2|u|<H$, excluded by $2P+3H<d$. The unchanged slope $a$ follows a double ray whose second step $3p+h$ is absent, and is immediately followed by a triple. It is not altered by an earlier rule. As in the triple case of 13-ends, the final $b$ has both neighbors below, a second step present below $B$, $|2b-c|=P>|b|/3$, and a triple as second predecessor. Thus the only possible simultaneous earlier change there is an ordinary chain of length at least three preserving $c$ and $B$, compatible with the argument reversal on $b$. Two copies here have distinct triples, hence disjoint interiors.

The three vertices in units of $d$ are $(3/10,1/10),(2/7,1/7),(5/16,1/8)$. Thus the area is $d^2/2240$. The parity test gives mean density $4/\pi^2$ as in 13-single, yielding the stated saving.

## Asymmetric with the higher neighbor on the left

Again take $n=2m+1\ge3$. A reflected variant gives the additional coefficient
$$
 \sum_{n\ge3\text{ odd}}\frac{1}{\pi^2(n+1)(3n+1)(3n+2)}.
$$
Use $P,H$ coprime with
$$
 0<H<P/3,\qquad P-2H<d-nP<P-H .
$$
Take $p,h$ with determinant one and fixed-width strips removed for coordinatewise inequalities as above. The consecutive clockwise rays are
$$
 s=np+h,\quad p,\quad a_i=(n-i)p-h\ (0\le i\le m),\quad c=np-2h.
$$
Indeed adjacent determinants are $-1$ and neighboring sums exceed $d$, since $|p|+|a_0|>d$, $|a_{m-1}|+|a_m|=(n+2)P-2H>d$, and $|c|>|a_m|$. Apart from the multiplicity $n$ at $p$, only $b=a_m$ is multiple, with terminal point $B=2b$. For this use $2|b|<d<3|b|$, $|a_{m-1}|>|b|+H$, and $2|c|>d$. With $q=np$,
$$
 |B|>|s|>|q|>|a_0|>\cdots>|b| .
$$

Isolate the cone $s$ to $b$ with strong endpoint bends. Its hull is $0sB$: in basis $p,-h$, $q=(n,0)$ is the midpoint of $s=(n,-1)$ and $a_0=(n,1)$, and $a_0$ lies in $0qB$ since $B=(n+1,2)$. Force $sqB$ with a smaller bend at $p$, giving initially $0sq,0qB,sqB$ by lifting $s$ alone after subtracting a linear form. After tiny generic bends the triangle $q a_0 B$ also occurs. Indeed after subtracting a linear form making heights at $p,a_0$ zero, its plane is a positive multiple of the first coordinate minus $n$ in the indicated basis, and the remaining points either have smaller first coordinate or are at $s$ with positive height. Thus the only residual triangles at $q$ are $s q B,q a_0 B$.

Take $h_y$ even so $p_y,s_y,(a_0)_y$ are odd. At $p$ replace the original polynomial by the new negative-pair polynomial evaluated at $-U$. Both neighbors retain positive coefficients. Since $s+a_0=2np$ the angular stationary test is unchanged. The polar test follows from the negative-pair calculation by applying the character $(X,Y)\mapsto(-X,(-1)^{s_x}Y)$, which negates the argument but fixes both neighboring monomials. Before the character, both extra positive numerators would have been right since the high and low sides were exchanged, while each gap gives one right and one left. After it both extras are left, giving the saving of one. The terminal coefficient at $q$ has changed sign. But in both residual triangles at $q$ the highest vertex is $B$, even-even with negative sign. Thus the numerators are still negative. There is no horizontal transition in the altered faces.

No earlier argument change at $p$ or either neighbor applies: for triples the symmetric cases have neighbor sum $5p$ or $7p$, and the asymmetric case above has the higher neighbor on the right. The earlier rules having no odd multiple cannot enter through $p$. The only possible entry further right is by starting an earlier rule internally. The single rays through $a_{m-1}$ are unchanged and cannot be followed by the pattern of 13-farey or 15-triple-end starting at $b$, since $2c-b$ has degree $(3m+1)P-3H$, below $|B|$ for $m=1$ and above $d$ otherwise. Nor can $b$ occur inside 15-quad-run as its third predecessor is not quadruple. Both neighbors of $b$ are below $B$. No double run of 13-ends or 15-double-run starts there: its parameter would be $|2b-c|=P$ and $|b|/P\in(m,m+1)$, but $|b|-mP=P-H>d-|B|$. Likewise the triple-before-end case requiring twice that remainder to be smaller is excluded. Any remaining 14-radial chain starting at $b$ shares only that unchanged endpoint. Two of the present cones cannot overlap internally, as the sole odd multiple inside is the start ray $p$ after its one unchanged preceding neighbor.

The parameter triangle has vertices in units of $d$ given by $(1/(n+1),0)$ and $(3,1)$ divided by $3n+1$ and $3n+2$, respectively. Its area is $d^2/[2(n+1)(3n+1)(3n+2)]$. The parity test has mean density $2/\pi^2$, as exactly one convention works when $H$ is odd. This proves the additional coefficient.

## Symmetric low neighbors for larger odd multiplicities

For $n=2m+1\ge5$ take
$$
 P/3<H<P/2,\qquad P-2H<d-nP<H.
$$
The additive coefficient here is
$$
 \sum_{n\ge5\text{ odd}}\frac1{\pi^2 n(2n+1)(3n+1)} .
$$
Use the same vectors as in the preceding section, replacing only $s$ by $(n-1)p+h$. The same multiplicities and adjacency hold: $|s|+P=nP+H>d$, $P+|a_0|=(n+1)P-H>d$, and the other sums are unchanged in form and greater than $d$ since $2H<P$. Now both $s,a_0$ are below $q$, with sum $(2n-1)p$. Again $B$ is above $q$.

Isolate just the sector from $p$ to $b$, which gives the triangles $q a_0 B$ and $a_i a_{i+1}B$ for $0\le i<m-1$ by the same supporting-plane argument and the collinear row ending at $b$. There is no horizontal transition in the affected faces. Suppose $p_y$ is odd. Negate the coefficient of $a_0$ and use the negative argument pairs at $p$ without reflection. Since $a_1$ is single, no other radial test is affected, and the angular equation at $p$ again uses the positive product of the negative neighboring coefficient product and a negative odd power. Both affected residual triangles at $a_0$ have $B$ highest, with negative term, giving negative numerator. As for the low-neighbor triple the extra positive numerators are left on both sides. For the negative gaps $U<0$ while $Z^s>0,Z^{a_0}<0$ in the respective sectors. Thus $X$ has the same sign in these two cases because $s+a_0=(2n-1)p$. Each gap contributes one right fold in total. This saves one.

As above there is no overlap through $p$ or the adjacent singles and $b$ is preceded by at least two singles. At $b$ the second step is absent since $(3m+1)P-3H>nP+H>d$. No double run starts there since $|b|-mP=P-H>d-|B|$ by $d-nP<H<P/2$, and the same third-predecessor test rules out a quadruple run. The triangle has base $d/[n(2n+1)]$ in the $P$ coordinate on $H=P/2$, and vertical width $d/[2(3n+1)]$ at $P=3d/(3n+1)$. The mean parity density $4/\pi^2$ yields the coefficient stated.
