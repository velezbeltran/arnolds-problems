# [1983-5](../../../catalog/1983/1983-5.json) · Eight maxima of a quintic

**29 December 2026. Candidate proof.** A real plane quintic can have eight isolated local maxima and all sixteen critical points finite, real and Morse. This attains the upper bound, also without assuming full reality. The construction uses rational coefficients and a sufficiently small positive rational parameter. It uses the weighted method of [13-seven](../attempts/13-seven.md), with different weights and two different input polynomials. I found the outer input by imposing four critical points in ratio coordinates, solving eight linear equations and testing the remaining parameter for definiteness. See [12-weighted](../attempts/12-weighted.md) for the construction and exact sample checks for the inner input. The principal remaining problem here is general odd degree.

## Outer input

For \(t=x/y\), put
\[
 F(x,y)=y^3/3+y^4 A(t)+y^5 B(t).
\]
Give the coefficients in order from constant to leading, all divided by \(D=169148900\):
\[
\begin{aligned}
 D A &: (123238620,\ 1456736600,\ 1479552695),\\
 D B &: (64761116,\ 1456736600,\ 13794102582,\
              2107455173,\ 4657688,\ -11840423).
\end{aligned}
\]
In particular \([t^5]B=-7/100\). With \(z=1/y\), the stationary equations in \((z,t)\) are
\[
 r=z^2+4Az+5B=0,\qquad h=zA'+B'=0
\]
since \(F_z=-z^{-6}r,\ F_t=z^{-5}h\). They hold exactly at the four pairs
\[
 (t,z)=(-8,-3),\ (0,-1),\ (1,-8),\ (2,-11).
\]
At such points the matrix of \(-z^6D^2_{z,t}F\) has entries
\[
 U=2z+4A,\quad V=-zA',\quad W=-z(zA''+B'')
\]
in upper-triangular order. Direct integer substitution gives \(U>0\), with the determinants \(UW-V^2\) lying in \((1318262,1318263),(58,59),(34,35),(215,216)\) respectively. These are four strict Morse maxima.

For an explicit count of the other points, put
\(N=B'^2-4AA'B'+5A'^2 B\).
Its degree is eight. Besides the four preceding roots it changes sign from positive to negative across \((-1000,-500)\) and from negative to positive across each of
\[
 (.11,.13),\quad(1.10,1.12),\quad(2.23,2.24).
\]
Hence all eight roots are simple. On the negative test interval \(A'\) and \(B'\) are negative, and on the positive test intervals both are positive, directly by dominance of the leading term on the former and of the positive terms on the latter. Each additional root therefore gives a critical point at \(z=-B'/A'\ne0\). Its scaled Hessian determinant is \(zN'/A'\), by differentiating \(r=N/A'^2\) along \(h=0\). It is negative for all four, so they are saddles.

An exact certificate for these substitutions follows. The signs of \(B'\) on the intervals also follow from bounding each monomial separately at both endpoints.

~~~python
from fractions import Fraction as Q
D = 169148900
A = [Q(i,D) for i in (123238620,1456736600,1479552695)]
B = [Q(i,D) for i in (64761116,1456736600,13794102582,
                       2107455173,4657688,-11840423)]
def diff(p):
    return [i*p[i] for i in range(1,len(p))]
def val(p,t):
    return sum(a*t**i for i,a in enumerate(p))
def data(t):
    return val(A,t),val(B,t),val(diff(A),t),val(diff(B),t)
for t,z,k in [(-8,-3,1318262),(0,-1,58),(1,-8,34),(2,-11,215)]:
    a,b,c,d = data(t)
    assert z*z+4*z*a+5*b == z*c+d == 0
    U,V = 2*z+4*a,-z*c
    W = -z*(z*val(diff(diff(A)),t)+val(diff(diff(B)),t))
    assert U>0 and k<U*W-V*V<k+1
for i,j,s in [(-100000,-50000,-1),(11,13,1),(110,112,1),(223,224,1)]:
    l,r = Q(i,100),Q(j,100)
    for t,k in [(l,-s),(r,s)]:
        a,b,c,d = data(t)
        assert k*(d*d-4*a*c*d+5*c*c*b)>0
    for p in (diff(A),diff(B)):
        assert sum(min(s*v*l**h,s*v*r**h) for h,v in enumerate(p))>0
~~~

## Gluing

Let \(P(x,y)= y^3/3+p(x)y+\int_0^x Q(t)\,dt\) with
\[
 p=-x((x-1)^2+.026),\quad
 Q=2.61567655-8.18438995x+8.02702120x^2-1.72731065x^3-.73350954x^4 .
\]
The first part of [12-weighted](../attempts/12-weighted.md) proves directly that \(P\) has four Morse maxima and four Morse saddles. For convenience the eight sample abscissas are \(.06,.76,1.27,1.66,1.89,1.91,2.02,2.57\). On them \(Q-p'\sqrt{-p}\) alternates starting positive, and \(Q+p'\sqrt{-p}\) is positive at the first and negative at the last. The product has degree eight, forcing all eight branch zeros to be simple.

Use weights \((3,5)\) for \((x,y)\), and put \(u=.35/.73350954\). Then
\(P_*(x,y)=u^{-9}P(u^2 x,u^3 y)\)
has highest-weight part
\[
 H=y^3/3-(7/100)x^5 .
\]
These are also the lowest-weight terms of \(F\). Both have weight fifteen. All terms in \(F-H\) have weight at least sixteen, since \(A\) has degree two. Form the ordinary degree-five polynomial
\[
 f_\epsilon(x,y)=F(x,y)-H(x,y)+
        \epsilon^{15}P_*(x/\epsilon^3,y/\epsilon^5).
\]
On fixed compact sets \(f_\epsilon\to F\), and on the inner scale
\(\epsilon^{-15}f_\epsilon(\epsilon^3 x,\epsilon^5 y)\to P_*(x,y)\),
with all derivatives. The eight outer Morse points lie away from the origin and the eight inner Morse points contract to it. By the implicit function theorem all persist in disjoint neighborhoods for sufficiently small positive \(\epsilon\). There can be no common factor of the two quartic partials, since removing a common factor would leave at most nine transverse intersections, and no transverse intersection can be on that factor. Bézout now excludes any further critical points, finite or at infinity. In particular the leading form is square-free. The construction has eight maxima and eight saddles.

For completeness, an arbitrary finite selection of strict local maxima survives as at least that many maxima under a sufficiently small generic perturbation by using disjoint disks with strict boundary gaps. For a Morse quintic with square-free leading form, let \(k\) be its number of real projective directions. The index of the gradient at infinity is \(1-k\le0\) since \(k\) is odd; in the radial frame \((5f_5,\partial_\theta f_5)\) there is one clockwise crossing of the positive vertical direction for each rising zero, and the frame adds one turn. Thus the number of extrema does not exceed the saddle count, and Bézout gives the upper bound eight. Our example must have \(k=1\).
