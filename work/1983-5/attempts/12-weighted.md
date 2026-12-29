# [1983-5](../../../catalog/1983/1983-5.json) · A flexible inner polynomial

**29 December 2026. Candidate construction.** For every \(-4<\lambda<4\) I obtain a polynomial
\[
 G=Y^3/3+p_4(x)Y+q_6(x),\quad
 [x^4]p_4=-1,\quad [x^5]q_6'=\lambda
\]
with four maxima, six saddles and no minima. For every \(\lambda<-4\) the same method gives five maxima, five saddles and no minima. All ten points are distinct real Morse points. This addresses the small-scale input of [13-seven](13-seven.md), leaving the appropriate matching outer construction for eight maxima unresolved. A related unscaled input yields four maxima among eight real Morse points of a weighted degree-fifteen quintic.

Use first
\[
 p=-x((x-1)^2+.026),\qquad
 Q=2.61567655-8.18438995x+8.02702120x^2-1.72731065x^3-.73350954x^4.
\]
These decimals are exact. For \(Y^3/3+pY+\int Q\), the stationary branches in \(Y\) have reduced derivatives \(L=Q-p'\sqrt{-p}\) on the negative branch, \(U=Q+p'\sqrt{-p}\) on the positive one. At the following eight points \(L\) has signs \(+,-,+,-,+,-,+,-\), while \(U\) changes from positive at the first to negative at the last:
\[
 .06,\quad .76,\quad 1.27,\quad 1.66,\quad 1.89,\quad
 1.91,\quad 2.02,\quad 2.57 .
\]
Here is a rational sign check. The coefficients were located by a numerical search over fifth divided differences, followed by interpolation with a positive margin.

~~~python
from fractions import Fraction as F
def sign(x):
    return (x>0)-(x<0)
def pair(x):
    p = -x*((x-1)**2+F(26,1000))
    d = -((x-1)**2+F(26,1000))-2*x*(x-1)
    q = sum(c*x**i for i,c in enumerate(
        (261567655,-818438995,802702120,-172731065,-73350954)))/10**8
    n = q*q+p*d*d
    assert n and p<0
    return (sign(q),sign(q)) if n>0 else (-sign(d),sign(d))
a = [pair(F(x,100)) for x in (6,76,127,166,189,191,202,257)]
assert [l for l,u in a] == [1,-1]*4 and a[0][1]==1 and a[-1][1]==-1
~~~

Since \(LU=Q^2+p(p')^2\) has degree eight, the sample intervals already account for all zeros, counted with multiplicity even if both branches vanish at one abscissa. Each separate branch zero is simple. The negative branch has negative transverse second derivative, hence four maxima and three saddles by the Schur complement. The positive branch contributes one saddle. The leading terms of the unscaled quintic for \((3,5)\) are the weight-fifteen terms \(Y^3/3-(.73350954/5)x^5\); all other terms have smaller weight.

Now replace \(p\) by \(p_\epsilon=p(1+\epsilon x)\) and \(Q\) by \(Q_\epsilon=Q+\lambda\epsilon^{3/2}x^5\), for fixed \(\lambda\) and sufficiently small positive \(\epsilon\). The eight tests persist. For \(x<-1/\epsilon\) both branches exist, with common limiting reduced derivative \(Q_\epsilon(-1/\epsilon)<0\) at the right endpoint since its dominant term is \(-.73350954\epsilon^{-4}\). At either infinity the reduced derivatives are asymptotic to \((\lambda+4)\epsilon^{3/2}x^5\) and \((\lambda-4)\epsilon^{3/2}x^5\), respectively. For \(|\lambda|<4\) this adds a descending zero of \(U\) on the left interval and an ascending zero of \(L\) beyond the eight tests on the right, both saddles. For \(\lambda<-4\) both additional zeros are descending on the left interval, one on each branch, giving one maximum and one saddle. In either case the product has degree ten with leading coefficient \((\lambda^2-16)\epsilon^3\); thus the count is exhaustive and the same simplicity reasoning applies. Finally set the old \(Y\) to \(\sqrt\epsilon Y\) and divide by \(\epsilon^{3/2}\), giving the normalized coefficients promised above.
