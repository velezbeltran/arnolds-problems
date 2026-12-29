# [2001-1](../../../catalog/2001/2001-1.json) · Compact singular M-case with reflection

**29 December 2026 · candidate obstruction.** For quintics even in one variable after an affine change and subtraction of a linear function, eleven compact components, including singular ones, force the same endpoint test as in [06-pockets](06-pockets.md) with two allowed axis collisions. The direct coefficient test there excludes these cases too, giving at most ten compact components under reflection symmetry. We also exclude thirteen affine components with two exchanged ovals at infinity below.

## Even matrix smoothing

Eleven compact components force a geometrically irreducible sextic with no real points at infinity, and all singularities are ordinary isolated real points, as in [06-singular](06-singular.md) and [10-even-singular](10-even-singular.md). A projective component meeting infinity would be an extra component. Even for a singular curve a compact affine component is open and closed in the projective real locus by local finiteness. The top Hessian is negative, since its matrix changes sign at antipodes and could not be everywhere definite.

Use the coordinates of [09-mirror](09-mirror.md), normalizing the nonzero mixed top coefficients by scaling (the vertical value of the determinant requires a nonzero coefficient of \(xy^4\), the horizontal value requires nonzero coefficients of \(x^5,x^3y^2\)). Smooth first by arbitrary even symmetric cubic matrices as in 10-even-singular. The mirror has precisely two points at infinity after a generic such smoothing. The only possibly delicate case is \(s=-1,k=1\), in which its leading cubic in \(y^2/x^2\) has a triple root at one. At this point the limiting mirror matrix has rank one. Thus a generic perturbation direction respecting parity has nonzero determinant differential there, compatible with the open strict choices at the nodes. The perturbed cubic has one nearby real root, as seen by scaling the displacement by the cube root of the perturbation parameter.

The topology and discrete signs in 09-mirror give the original pairings \((1,2),(3,6),(4,5)\), both labels 4 and 5 equal, the first four slots split two and two. As in 10-even-singular take a subsequence with the same ordering after reflection. Only \(x_1=x_2\) and \(x_4=x_5\) are possible collisions in the limiting ordered slots. The mirror middle and outer ovals cannot shrink, since the former contains a surviving axis interval, the latter contains the former. In particular the mirror vertical tests remain available in the limit. More explicitly the mirror is obtained by a complex linear change and its real singularities can occur only at the axis nodes, where they are transverse saddles. At a limiting axis point in the middle disk with abscissa strictly less than slot 5 one may still follow the vertical to the outer boundary and find the strict sign in the intervening ring away from the axis. Indeed the two mirror boundaries cannot meet off the axis, and the outer boundary cannot meet that axis point since its two axis slots lie strictly beyond this abscissa.

The second alternative of the exclusion of \(P\) at 4 and 5 in 09-mirror needs slight care if the second \(q\) root \(v\) equals the first. Scale to \(\delta=1\), possible since there is no triple axis collision. The host shell still gives \(v<x_4<0\) by a finite vertical passage just before first exit from its disk, even if the enclosed oval shrank. The limiting gap gives \(C(v)\le0\). For \(s=-1\) use 10-even-singular. For \(s=1\), \(q'<0\) on \((v,x_4]\), and \(r(v)\ge0\). Thus \(J'=-2q'-3xr/2+3r^2/4>0\) there in the notation of 09-mirror. At a zero of \(C\) in \([v,x_4)\) the quantity \(S\) is nonpositive by the logarithmic derivative, so \(J\ge0\), still sufficient for contradiction.

Consequently \((x_4,x_5,x_6)=(q_2,q_3,p_3)\). The same strict shell tests as in 09-mirror give \(p_2<0\) and \(s r>0\) on \([q_1,q_3]\), including coincident roots. For the latter test the mirror gives the strict sign on \([q_1,q_2]\), except possibly the final endpoint if slots 4 and 5 collide, and the original host on \([q_2,q_3]\).

## Reducing to the only interpolation exception

A rank-zero node opens automatically under generic even potential variations. Its two spatial derivatives span a negative definite plane in the form \(\det\) of signature \((1,2)\), since the quadratic term is definite. A perturbation vector off that plane gives a positive determinant to leading order after cancelling its plane component by a spatial shift. Such variations exist since the two independent constant diagonal variations span an indefinite plane. This imposes only a proper linear exclusion on the direction.

At rank one off the axis, the second diagonal is nonzero by the stationarity argument in 10-even-singular. The off-axis pairs have distinct abscissas. A small constant change of \(q\) controls the node at 4–5 if present. A cubic change of \(P\) then controls each rank-one off-axis pair, and the node at 1–2 if this is a double root of \(P\). These requirements are independent through four abscissas. In fact a double root of \(P\) at slots 1–2 cannot share an abscissa with an off-axis node. Immediately to its right the limiting mirror gap gives three nonpositive roots, and this persists up to the endpoint by continuity. Thus unless \(p_1=p_2=x_1=x_2\) and all four off-axis pairs are rank-one nodes, a genuine smooth compact M-Hessian results by the critical-value argument of 10-even-singular.

## Four rank-one pairs

In this exception \(x_1=x_2<q_1=x_3\), so the left nodes must satisfy \(x<x_1\). Every right node has \(x\ge q_3\) by the projection counts for the matrix smoothings in 09-mirror. At \(q_3\) the axis root and a positive root on the surviving host would leave no room for a positive double root. This uses the vertical first exit, since that axis point is strictly inside the host disk.

No node can have \(q_3<x\le p_3\). For a lower double root one must have \(x<p_3\) since otherwise the third, larger root would have to equal zero. Split just this node into a small oval by a change of \(P\) with prescribed value there, simultaneously splitting both repeated factors on the axis if needed by a small constant change of \(q\) and prescription at \(x_1\). Its negative interior would violate the local criterion of 06-pockets, whose hypotheses persist with these strictly split factors. For an upper double root, the upper-birth proof there applies verbatim except that the vanishing spatial gradient replaces the strict birth derivative by zero. Thus its \(Z=L'/\lambda>F/u\) still gives the strict inequality used there. The strict negative second derivative in the reduced variable follows from the negative transverse second derivative in \(t\) as before. All the one-variable bounds hold for repeated roots, since \(q_3\ge1/\sqrt3\) and \(0<u<1/q_3\). The strict product inequality \(uL'>L\) includes \(x=p_3\).

Hence in the preliminary smoothings all four small upper loops lie strictly outside the limiting interval \([x_1,p_3]\), with third root negative at each limiting node because \(Pq<0\). The extra upper birth to the left of slot 1 in 06-pockets applies to these matrices. In particular \(H_t(x_1,0)<0\) at the limit by strict logarithmic differentiation since \(q(x_1)\ne0\). This birth stays strictly left of \(x_1\). Indeed at the limit the axis root is simple in \(t\), and a double remaining root would contradict the strictly exterior vertical crossing of the mirror outer boundary, which must have odd multiplicity. Thus the discriminant is nonzero there. Normalize the leading coefficient in \(t\) to minus one. The nine alternating signs of 06-pockets place eight roots of the octic Wronskian in a compact subset of the projective exterior of \([x_1,p_3]\).

The limiting octic is nonzero. At any of the left or right nodes the double root is distinct from the third and the local quadratic-factor discriminant has a zero of order two by nondegeneracy. Thus the octic has a simple zero there by the derivative identity of 06-folds. Taking limits gives the same strict endpoint inequalities as 06-pockets, since no root tends to either endpoint. The only extra boundary in the parameter box is \(q_2=q_3\), corresponding to \(s_0=1\) after normalization. The elementary strict estimates at \(p_3>q_3\) persist since \(xD'-4D\) is increasing beyond \(q_3\) even if zero there.

## A separate endpoint bound, also for exchanged infinity ovals

**Candidate partial obstruction.** In the compact M situation, and also for a smooth reflection-symmetric M-Hessian with four distinct infinity intersections lying on two ovals exchanged by reflection, normalize \(p_3=1\). Then
\[
             s=-1,\quad q_3<-b/3<1,\qquad
             c=k(1-p_1)(1-p_2)<40 .
\]
Here \(s,b\) are as in 06-pockets. The coefficient \(c\) is the magnitude of the derivative of \(P\) at its largest root in this normalization. The argument here supplies the large coefficient exclusion used in the direct coefficient test of 06-pockets. That test handles smaller values, including coincident first roots of the cubic \(P\) since the parameter box includes equality.

For the exchanged pair, the normalization in [06-folds](06-folds.md) applies, giving \(s=-1,k>5\). Neither the center nor the horizontal infinity point is inside any disk since only the two exchanged ovals meet infinity, both are outer, and the determinant is negative at these points. The invariant host avoids infinity and its disk is compact affine. The mirror and sign arguments of 09-mirror therefore still apply, as do both local tail exclusions of 06-pockets. In the quotient by reflection the two infinity ovals give a single loop over the projective abscissa line, using the two positive roots above infinity. Indeed projection away from the center is defined on both disks, which are disjoint from the axis. The quotient has coordinates \((x,t=y^2)\) with the transition \((1/x,t/x^2)\). The disk projects into the complement of the mirror gap, hence its projection is a closed interval through infinity and its endpoints are simple folds by the cubic degree. The other three pairs give finite loops. Any inner pair would be in the compact host and is excluded as in 06-pockets. Thus all four loops use upper folds. Their left or right ends are strictly outside \([x_1,p_3]\) by the left-tail argument and the upper-birth test, applied to the right tail also for the first endpoint of the loop through infinity. The extra upper birth to the left of \(x_1\) in 06-pockets follows unchanged because the relevant axis oval and mirror middle disk avoid infinity.

Consequently the same nine sign tests on the projective exterior apply, with one interval between consecutive tests now passing through infinity inside a loop. In all cases the octic \(Z\) of 06-pockets is strictly negative throughout \([x_1,p_3]\) and has eight roots outside it. The elementary endpoint formulas there give \(s=-1\) and \(q_3<-b/3<1\).

Write \(a=-p_1,\ b_*=-p_2,\ A=a/(1+a),\ u=A-b_* /(1+b_*)\). In particular \(0\le u\le A\le1\). On the subinterval \([p_1,p_3]\) use
\[
 X=1-Az,\qquad w=X+z,\qquad x=X/w .
\]
This maps the positive half-line to the interval interior and gives
\[
 w^3L(x)=c z(1-u z),\qquad
 3\widetilde V'\widetilde W-2\widetilde V\widetilde W'
       =27w^8 Z(x)=\sum_{i=0}^8 z_i z^i ,
\]
where \(\widetilde V=w^4 V(x),\ \widetilde W=w^6 W(x)\) and the primes on tilded forms denote differentiation in \(z\). All eight roots in this variable are finite negative numbers. Thus every \(z_i<0\), and \(z_4^2>z_3z_5\) by Newton's inequalities. For the latter strict inequality alone, differentiate three times and use \((f')^2-ff''\ge0\) for that derivative \(f\), from the logarithmic derivative at zero. This gives \(z_4^2\ge5z_3z_5/4\).

The [exact check](../experiments/10-large-end.py) eliminates these signs for \(c\ge40\). Put \(q=q_3\), \(\delta=tq^2\), \(d=(t-1)q^3\), \(h=-b/3=q+(1-q)H\). Here \(3/4\le t\le3\) by the real-rooted cubic and choice of its largest root. Substitute \(u=AY\), \(t=(3+9T)/4\), \(c=40/(1-U)\) using independent unit variables \((A,Y,q,T,U,H)\). For the coefficients used, the degrees before fractional substitution are bounded by \((6,2,9,4,2,3)\). Clear \(4^4(1-U)^2\). The script directly expands in products of \(y^j(1-y)^{n-j}\) in each variable of degree bound \(n\), multiplying by powers of \(y+(1-y)\) as necessary. It checks a binary subdivision tree with the half-interval transformations of 06-pockets, using exact integers with a common positive scaling. At each leaf either a coefficient among \(z_0,z_1,z_4,z_6\) is nonnegative or both \(z_4-z_3,z_4-z_5\) are nonnegative. In the latter case three strictly negative coefficients would give \(z_4^2\le z_3z_5\), also impossible. From the repository root run
~~~sh
python3 work/2001-1/experiments/10-large-end.py
~~~
The checked tree has 52 leaves.

## Excluding the exchanged pair

The direct coefficient test of 06-pockets also works in this case, as it requires no upper bound on \(k\). Here is an independent smaller endpoint test after the same large coefficient exclusion.

**Candidate conclusion, 29 December 2026.** With reflection symmetry an affine total of thirteen cannot come from four transverse infinity points on two projective components exchanged by the reflection. This includes singular examples. This leaves open the possibility of two invariant components meeting infinity or one component meeting it four times, and the general nonsymmetric problem.

First take the smooth exchanged M-case above. Now normalize \(p_3=2\), write \(U=-L'(2)=4c\), and evaluate all of \(Q,w=Q',R,C,D,V,Z\) at 2 as in 06-pockets. Here \(w\) denotes the cubic derivative, no longer the denominator of the previous chart. Then \(20<U<160\) by \(k>5\) and the first certificate. Put
\[
 \ell=\frac1{2-p_1}+\frac1{2-p_2},\qquad
 \eta=\frac1{2-x_1}.
\]
We have \(\ell\ge2\eta,\ 0<\eta<1/2\). Also
\[
 2\ell+U/64\ge4\sqrt{k/U}+U/64
 >3(5/16)^{1/3}>2
\]
by applying AM–GM to two copies of \(2\sqrt{5/U}\) and one of \(U/64\).

Write
\[
 z_0=D(CD'-2DC'),\quad z_1=2VQ+CDR,\quad Z=z_0+Uz_1.
\]
These two symbols are endpoint terms, independent of the coefficient labels of the previous chart. Here \(z_0>0\) by the coefficient test in 06-pockets, or by expanding it with the substitutions in the script below in the unit cube Bernstein basis, where all coefficients are nonnegative and some positive. All three parameters are interior in the smooth case. Thus \(z_1<0\). From
\[
 Z=-2V(LQ)'+3V' LQ+B(CB'-2BC'),\qquad B=LR-D,
\]
differentiate to obtain \(Z'=Y(U)+2\ell U z_1\), where
\[
\begin{aligned}
 B_1&=-D'-Ru,\quad B_2=-D''+6u,\quad V_1=2CC'+3B_1,\\
 Y(u)&=-V_1uQ+4Vuw+C(B_1^2-DB_2)+3DC'B_1+12D^2
      =a_0+a_1u+a_2u^2 .
\end{aligned}
\]
In particular the last term is **positive** because \(-2B^2 C''=12D^2\). Here \(D'=18w-3Q,\ D''=216+6w,\ C'=3R+6,\ a_2=R(3Q+CR)\).

All octic roots are strictly outside \([x_1,2]\), so \(Z'/Z<8\eta\) by the logarithmic derivative. Since \(Z<0\), the preceding inequalities imply
\[
 Y(U)>(8\eta-2\ell)Z+2\ell z_0
      \ge 2Z+(2-U/64)z_0.
\]
We show this is impossible. Define
\[
 J(u)=128(z_0+uz_1)+(128-u)z_0-64Y(u),\qquad u_0=-z_0/z_1<160 .
\]
The [second exact check](../experiments/10-exchanged.py) establishes the following inequalities.
* The linear coefficient \(64(2z_1-a_1)-z_0\) is nonnegative.
* If \(z_0+160z_1<0\) then \(J(160)\ge0\).
* If \(z_0+20z_1<0\) then \(J(20)\ge0\).
* If \(z_0+160z_1<0<z_0+20z_1\) then \(z_1^2 J(u_0)\ge0\).

Consequently \(J\) is nonnegative at both ends of \([\max(20,u_0),160]\). At equality \(u_0=20\) this follows by continuity since \(z_0+20z_1\) is a nonzero polynomial in the parameters and the other guard is strict. A quadratic with nonnegative linear coefficient is either concave or nondecreasing on this range. Thus \(J(U)\ge0\), contradicting the strict inequality.

For the exact check put \(m=q_3=2(1-p),\ v=-q_1=(1-p)(1+3s_0),\ h=m+2pt_0\), with all parameters \(p,s_0,t_0\) between zero and one. Then \(\delta=m^2+v^2-mv,\ d=mv(v-m)\). The code follows the two unit-cube charts and exact integer half-interval formulas in 06-pockets, covering \((p,1-s_0)\) by \((P,PS)\) and \((PS,S)\). Each terminal cell verifies nonnegative coefficients for the test polynomial or for a polynomial whose nonnegativity negates one of the hypotheses. From the root run
~~~sh
python3 work/2001-1/experiments/10-exchanged.py
~~~
The slope, end, start and tangent tests take respectively 1, 23, 67, 153 nodes in the first chart and 1, 13, 9, 87 in the second.

Finally, if a singular example has the specified thirteen affine components, the two projective components through infinity give at most four affine pieces altogether by cutting the real normalization. Thus there must be at least nine compact components and eleven projective components. The initial node and matrix smoothing argument applies, preserving both infinity pairs. The proof of the discrete label restrictions still works because the unique invariant host is compact. The only failed interpolation case required **four** off-axis pairs of nodes. Here the exchanged infinity pair accounts for one of the four noninvariant pairs and cannot shrink, leaving at most three node pairs. Thus the second smoothing uses genuine even Hessians and gives the excluded smooth configuration.
