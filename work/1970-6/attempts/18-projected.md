# [1970-6](../../../catalog/1970/1970-6.json) · Projecting the shifted gradient

29 December 2026. **Candidate certificate for review.** I extend [18-shift](18-shift.md) to \(.33\le\omega\le.49\) in the same symmetric triple and the same character, \(n=-1\bmod 6\) on the hexagon and \(n=1\bmod 3\) on each triangle. This uses the full cells, with no Green boundary term. The inputs are [17-deltoid](17-deltoid.md), [17-reduced](17-reduced.md), [20-position](20-position.md) and [18-deltoid](18-deltoid.md). Use the notation of 18-shift throughout. In particular \(\mu=1/\Omega\), and primes denote differentiation in \(x=|H+1|\).

## Projecting one angular coefficient

Normalize derivatives to \((\sqrt B\,w',\Omega w_\theta/\sqrt B)\). The metric matrix \(M\) from 17-deltoid has determinant one and satisfies
\[
 M_{11}=u=1-\delta X,\qquad M\ge D=\operatorname{diag}(d,1),\qquad d=R/B
\]
where \(d\) here replaces the letter used differently in 17-deltoid. Put \(a=\sqrt{1-m},\ v_0=\operatorname{AGM}(1,a),\ P=d\log v_0/d\log a\). Then \(\langle X\rangle=1-P\) by the elliptic derivative formula in 17-deltoid. For \(0<t<1\),
\[
 \det(M-tD)=1+t^2d-t(u+d M_{22})\ge(1-t)(1-td)
\]
by expanding \(\det(M-D)\ge0\). The average inverse of \(M-tD\) is diagonal since the mixed term changes sign by reflection around the angle origin. This follows also by the physical axis reflection reversing flow and preserving \(x\).
Set
\[
 L=1-td,\qquad C=(1-d)P,\qquad G=\delta(1-P).
\]
The two average inverse entries are bounded above by
\[
 \frac{(L-C)/d,\quad L-G}{(1-t)L}
\]
respectively, since \(dM_{22}\le1+d-u\) and \(\delta\le1-d\) by \(u\ge d\). Apply matrix Cauchy to the normalized derivative vector against a single angular exponential times any constant vector. Its \(M-tD\) energy controls the projected vector in the inverse of the average inverse metric. Add back \(tD\) on every order. For one selected order \(n\) this gives the enhanced diagonal
\[
 R_\#=R\left(1+\frac{(1-t)C}{L-C}\right),\qquad
 T_\#=T\left(1+\frac{(1-t)G}{L-G}\right)                    \tag{1}
\]
with \(tD_j\) for all other orders. The member selected may differ between cells.

## Costs and gains

Apply the constant shift \(w=h-\beta\bar Z\) in the gradient on every cell. The area cost per \(|\beta|^2\) is \(8\pi/\sqrt3<14.52\) by periodicity. Select the first order \(-1\) on the hexagon and \(1\) on each triangle, using the following bounds.

| Frequency | Hexagon | Triangle |
|---|---:|---:|
| [.33,.40] | .65 | .38 |
| [.40,.49] | .70 | .42 |

| Frequency | Hexagon \(t,p\) | Triangle \(t,p\) | Hexagon gain | Triangle cost each |
|---|---|---|---:|---:|
| [.33,.34] | .78, .575 | .45, .34 | 15.72 | .156 |
| [.34,.40] | .82, .65 | .54, .38 | 15.73 | .069 |
| [.40,.49] | .87, .70 | .60, .42 | 16.28 | 0 |

Here \(p\) means that the unshifted integrated potential \(V_j\) for each remaining order is bounded by \(p\) times its integrated diagonal energy \(D_j\). Thus for coefficient \(v=h_j,\ f=f_j=(\bar Z)_j\),
\[
 \int[tD_j(v-\beta f)-V_j |v|^2]\,d\mu
 \ \ge\ -\frac{tp}{t-p}|\beta|^2\int D_j(f)\,d\mu
\]
by completing the square. The positive orders \(j\ge5\) on the hexagon and \(j\ge4\) on the triangles use 17-reduced with its sharper small interval check. For the negative orders see below. By 20-position the total charge, inclusive of the triangle first orders whose estimate follows, is bounded per \(|\beta|^2\) by
\[
 14.52 + .194\left.\frac{tp}{t-p}\right|_{\rm hex}
   + .286\left.\frac{tp}{t-p}\right|_{\rm tri}
   +2\cdot\text{triangle cost each}.
\]
This gives upper bounds \(15.655,\ 15.634,\ 15.616\), respectively, all strictly less than the hexagonal gain. The first hexagonal order supplies this gain with a specific \(\beta\) exactly as in 18-shift. When \(\beta=0\), the retained scalar margins and \(t>p\) give strict positivity unless \(h=0\).

### Negative orders and the hexagonal first order

In the last two checks of [18-deltoid.py](../experiments/18-deltoid.py) the scalar flux test of 18-deltoid uses the potential divided by \(p\). On the hexagon \(j\le-7\), take \(C=2\), angular square at least 49, \(p=.575\), potential at most 1. On the triangles \(j\le-5\), take \(C=3.45+5.8x\), angular square at least 25, \(p=.34\), potential at most 1. For \(j=-2\) the code first checks \(p=.38,\ C=2.05+.8x\), and for \(j=-1\) in the other character \(p=1,\ C=.8+.4x\), using \(\omega=.33,.32\) respectively. These take 27 hexagonal and 101 triangular boxes.

For \(j=-2\), [18-negative2.py](../experiments/18-negative2.py) checks the stronger triangle bound \(p=.34\) and also the hexagon bound \(p=1\) for the other character, both at \(\omega=.33\). Start with constant \(C=1\) for the hexagon, \(C=2\) for the triangle when \(|r-1|\le10^{-9}\). Continue by pieces linear in \(x\). Each endpoint is proposed via an interval midpoint Euler step aiming for
\[
 A=4T-V_{-2}/p+C Y+xC'-C^2 x^2/R=.003,\qquad Y=1-x\Omega'/\Omega .
\]
Each accepted piece is checked for \(A>0\) by its endpoint hull and enclosed slope. After \(C\) becomes negative, jump up to zero and check the rest with \(C=0\). The jump adds a nonnegative internal flux for the sign in 18-deltoid. The run accepted 8124 and 30503 pieces after the initial interval, respectively.

On the hexagon for \(j=-1\), [18-shift.py](../experiments/18-shift.py) uses exactly the test and choice of \(\beta\) from 18-shift, replacing the potentials by their values at the low end of the frequency band. Use (1) for \(R,T\) in the scalar test. The program uses the raw diagonal instead at the two extreme intervals and where a denominator in (1) cannot be verified positive at current resolution. This only weakens the estimate since those coefficients enter without differentiation. In these runs \(c=.35\) at the saddle and the first interval has \(r\)-length \(10^{-6}\) except in the .33 run where the length is \(10^{-9}\). The choices at the other end are unchanged. The three new runs give, in increasing frequency order, 19180, 17951 and 5761 intervals from the saddle, 6057, 6057 and 1863 from the center. The integer lower bounds on the gain in units of \(10^{-36}\) are

```
15725201325223643543076436154541103403
15733098091704697366547662370737260293
16289639796604371180701969545759377025
```

## Triangle first order

Let \(v=h_1,\ f=f_1\), so up to a fixed phase \(f=\sqrt3/\cosh\tau\), \(\tau=\pi K(1-m)/(3K(m))\) by 20-position. On \(\Omega\le\omega\) the potential is nonpositive and the shifted term can be discarded. On the complementary cap put \(U=\Omega'/\Omega\), and use the abbreviations \(R_*,T_*=R_\#,T_\#\). Upon expansion and integration by parts, the integrand with measure \(\mu\,dx\) becomes
\[
 R_*|v'|^2+(T_*-V_1)|v|^2
 -2\operatorname{Re}(\bar v\beta b)+|\beta|^2 J ,
\quad b=T_*f-(\mu R_*f')'/\mu,\quad
 J=T_*|f|^2+R_*|f'|^2 .
\]
In the first two terms complete the square against \(v'-Fv/R_*\), where
\[
 F=K_0+R_*\Omega'/(\Omega-\omega).
\]
The boundary terms vanish by the simple resonant zero of \(\Omega-\omega\) and the zero trace of \(v\) there, since \(|v(x)|^2=o(|x-x_{\rm res}|)\) for local \(H^1\). At the center take a subsequence on which \(v\to0\) using finite angular energy. Here \(F\) stays bounded and \(R_* f'=O(r)\) as follows from the formulas below. The residual coefficient is
\[
 D=T_*-K_0^2/R_*-K_0'+K_0U-Q/(1-\omega/\Omega),
 \qquad Q=1+(R_*U)'+2K_0U .
\]
The certificate checks \(Q\le0,\ D>0\) and bounds the triangle cost per \(|\beta|^2\) by an upper sum for
\[
 \int_{\Omega>\omega} (|b|^2/D-J)\mu\,dx .                         \tag{2}
\]
This also gives strict positivity in the absence of any shift for this triangle character, for instance in the case of hexagonal \(n=2\bmod6\).

### Verification of (2)

Run [18-tricap.py](../experiments/18-tricap.py) with Python 3, as for the other scripts without optimization flags. The three sets of coefficients of \(10^4 K_0\) in the basis of Chebyshev polynomials \(T_0,\ldots,T_6\) of \(4x-1\) are

```
-5887 -2474 1308 -633 263 -103 37
-5764 -2522 1199 -580 237 -94 31
-5650 -2474 1015 -490 173 -64 12
```

Use \(x=(1-r^2)/2,\ \dot u=r\partial_r u=-r^2 u'\). For stable interval evaluation set \(h_0=B/r^2=(3-r)(1+r)/4,\ z=1-m\), and
\[
 g=\dot m/m=3+3r/(3-r)-r/(1+r),\qquad
 \dot v_0/v_0=-Pmg/(2z),\qquad
 \dot P=g(1-2P-mP^2/z)/2.
\]
These follow by differentiating \(m\) and \(P=(E/K-z)/m\). Then
\[
 U=1/(2h_0)+4rP/(x(9-r^2)),\quad
 d=(1+r(2+r(1+r)U)^2/3)^{-1},\quad
 \delta=r/h_0
\]
by the formulas for \(R\) and \(\Omega\) of 17-deltoid. Write \(\widehat R=R_*/r^2,\ \widehat T=r^2T_*\). Let
\[
 A_0=-\dot\tau=\frac{(3-r)^2(1+r)v_0^2}{6x(3+r)},\qquad
 L_1=r^2 f'/f=-A_0\tanh\tau
\]
using the elliptic quotient derivative in 20-position. Direct differentiation gives
\[
\begin{aligned}
 Q&=1-2\widehat R U-\dot{(\widehat R U)}+2K_0U,\\
 r^2D&=\widehat T-K_0^2/\widehat R+r^2(-K_0'+K_0U-Q/(1-\omega/\Omega)),\\
 r^2b/f&=\widehat T+\dot{(\widehat R L_1)}-\widehat R L_1(L_1-r^2U),\\
 r^2J/|f|^2&=\widehat T+\widehat R L_1^2 .
\end{aligned}
\]
The interval code uses the largest possible \(1-\omega/\Omega\) on a box meeting the cap to lower bound \(r^2D\). It omits any negative contribution on a box not definitely inside the cap. Thus the resulting integrand only provides an upper bound in (2). Multiply by \(|\Delta(r^2)|/2\) to form the sum. The computation ends at \(r=.983\) since \(\Omega<.33\) is checked there and \(\Omega\) is decreasing in \(r\).

Use the same hyperbolic cosine bound as 18-shift except on intervals next to the center with \(r\le.01\). There \(m\le r^3\) and
\[
 K(1-m)\ge\int_0^1 (m+s^2)^{-1/2}ds\ge\log(2/\sqrt m),
 \qquad K(m)\le\pi/(2\sqrt{1-m})
\]
by distance \(s\) from the endpoint \(\pi/2\). Hence \(\tau\ge\log(1/r)\), since \((1-r^3)\cdot(2\log 2/3+\log(1/r))\ge\log(1/r)\) in this range. This gives \(|f|^2/r^2\le12,\ 1-2r^2\le\tanh\tau\le1\). All interval and AGM operations are inherited from the previous checks. The three runs accepted 49663, 18758 and 2374 intervals in order of increasing frequency, giving upper bounds .156, .069 and 0.

The sensitive points for independent review are the projection of the mixed metric, use of the two distinct fractions \(p,t\) for shifted orders, and cap integration at a moving resonance. These estimates concern a single character and several auxiliary cell bounds. The other characters and the low frequencies require their own arguments.


## Other triangle characters

All triangle orders \(n\ge2\) satisfy the unshifted strict scalar comparison at every \(\omega\ge0\). Use (3) of [17-deltoid](17-deltoid.md) with that note's triangle parameters, \(\gamma=1\), and
\[
             1000 C_0=2490+256(u-1)+1850(u-1)^2 .
\]
For \(n=2\), [18-triangle.py](../experiments/18-triangle.py) checks \(D>0,\ J>0,\ 4DJ>\min(0,G)^2\) in the notation of 17-deltoid, so the required quadratic is positive for every \(\xi\ge0\). Increasing \(n\) increases \(D\) without affecting \(G,J\). The check took 667 intervals. The endpoint and resonance arguments carry over directly. For \(n=0\) there is no potential. Thus on the three triangle characters at \(.33\le\omega\le.49\), the one allowing \(n=1\) uses the projection and cap argument just proved. The other two use only the original diagonal and the negative-order checks. In particular the triangle character \(n=-1\bmod3\) paired with the positive first hexagonal character is covered down to \(.32\), since every negative triangle order of magnitude at least two already has the unshifted full comparison at every frequency by 18-deltoid.
