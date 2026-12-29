# Spatial pulse estimates · 1970-6 · 2026-12-29

**Candidate lemma for the first eigenvalue near shear.** This supplies
spatial estimates for the construction of reviewer 18 in
[18-pulse.md](18-pulse.md). The questions of inversion in time and
of the index sign belong to the other argument. The first step for
independent audit here is the angular derivative bound in the narrow
layer at the end of a rotating arc.

Let $\varepsilon=\sqrt c$ be small and $L\ge1/\varepsilon$.
Use the scaled field
$X=(\sin u/\varepsilon)\partial_v-\varepsilon\sin v\,\partial_u$
in the chart near $u=0$, going from $v=0$ in $0\le v\le\pi$
with $0\le u\le2\pi/3$ up to a turn $u=0$ or a crossing $v=\pi$.
Allow a slightly larger upper bound $3\pi/4$ to include previous
points on the same arc. Let $s$ be elapsed time, $T$ the endpoint
time, $T=\infty$ on the separatrix. Take a smooth even cutoff $p$
equal to one near zero and vanishing for $|s|\ge1$. For real
$\omega$ set
$$
 P(s)=p(s/L)\operatorname{sinc}^2(2\omega s),\quad
 J(s)=\int_0^s\sin v(t)\sin(\omega t)\,dt,\quad
 b=(P-1)\sin v+P'J/\sin(\omega s).
$$
Use removable values in the last product. For rotations add the
endpoint correction with $d=T-s$, $\chi(d)=\chi_0(d/\varepsilon)$,
where $\chi_0$ is smooth even, one near zero and supported in
$(-\kappa,\kappa)$ for a sufficiently small absolute $\kappa$:
$$
 \Delta b=-b(T)\left(\chi(d)\cos(\omega d)
                   +\chi'(d)\frac{\sin(\omega d)}{2\omega}\right).
$$
Then with $M=C(1+|\omega|L)^C$,
$$
 \|b+\Delta b\|_\infty\le M L^{-2},\qquad
 \|b+\Delta b\|_{H^1}^2\le
 M\left(\frac1{\varepsilon L^4}+\frac1{L^3}\right).
 \tag{1}
$$
The extension is even in $u$, odd in $v$, and the correction is zero
on librations. The estimates are local to the chart, unchanged by a
smooth invariant partition with uniformly bounded first derivatives,
and apply also after the half-period translation with appropriate
signs. Moreover $\sin v+b+\Delta b=0$ for $s\ge L$.

## Temporal factors and orbit charts

Write $K=J/\omega$ using the entire kernel
$\sin(\omega t)/\omega$ and
$D(s)=\omega P'(s)/\sin(\omega s)$. Direct differentiation gives
$$
 |P-1|\le M s^2/L^2,\quad |P'|\le M s/L^2,\quad
 |D|\le M/L^2,\quad |D'|\le M/L^3.
 \tag{2}
$$
In detail, write $z=s/L$, $a=\omega L$.
Then $L^2 D$ equals
$$
 \frac{p'(z)}z\operatorname{sinc}(az)\cos^2(az)
 +4p(z)a^2\cos(az)\operatorname{sinc}'(2az)/(az).
$$
Here the second term uses the derivative of $\operatorname{sinc}^2(2az)$
and $\operatorname{sinc}(2az)=\operatorname{sinc}(az)\cos(az)$.
The apparent poles are removable and all needed real argument derivatives
have polynomial bounds. Both $D$ and $P$ vanish for $s\ge L$.

Put $R=\sin(u/2)/\varepsilon$, $Y=\cos(v/2)$,
$F=\sqrt{1-\varepsilon^2R^2}\sqrt{1-Y^2}$,
$E=R^2-Y^2$. Then
$$
 \dot R=-FY,\qquad \dot Y=-FR,\qquad
 \dot v=2R\sqrt{1-\varepsilon^2R^2},\qquad \dot E=0 .
$$
Area is comparable to $\varepsilon\,dR\,dv$, and a spatial derivative
costs at most $C(\varepsilon^{-1}|\partial_R|+|\partial_v|)$.
We record bounds for $s,K$ in these coordinates.

* For $E\ge1/16$ let $A=\sqrt{1+E}\asymp R$. Integrate
  $ds/dv=1/(2R\sqrt{1-\varepsilon^2R^2})$ at fixed $E$,
  with $R^2=E+\cos^2(v/2)$. The integrand is $O(1/A)$ and its
  $E$ derivative is $O(A^{-3})$. Hence
  $|s|+|s_v|\le C/A$, $|s_R|\le C/A^2$ in $(R,v)$.
  Since the kernel is bounded by $t$ and its time derivative by
  one, the same calculation gives $|K|+|K_v|\le C/A^2$ and
  $|K_R|\le C/A^3$.
* For $E\le-1/16$ write $R=a\cos\theta$,
  $\sin(v/2)=a\sin\theta$, $a=\sqrt{1+E}$. The speed
  $\dot\theta=Y\sqrt{1-\varepsilon^2R^2}$ is smooth and bounded
  below. Integration from $\theta=0$ gives $s$ bounded with
  bounded $a,\theta$ derivatives and $K,K_\theta=O(a)$,
  $K_a=O(1)$. In particular the apparent angle singularity at
  the center costs at most $O(1/a)$ in the first derivatives of
  $s$, while $\sin v=O(a)$.
* For $|E|\le1/16$, $R+Y\ge1/2$ both $R,Y$ are bounded below
  and one may integrate as in the first chart with bounded constants.
  On $R+Y\le1/2$ take $\xi=-\log(R+Y)$, so
  $R=(e^{-\xi}+Ee^\xi)/2$, $Y=(e^{-\xi}-Ee^\xi)/2$ and
  $\dot\xi=F$. At fixed $\xi$, $|\partial_E F|\le C$.
  Integrating from $\xi=\log 2$ with smooth initial data from the
  previous chart gives $s\asymp 1+\xi$, $s_\xi=O(1)$,
  $s_E=O(1+\xi)$. The initial section is smooth in $E$ since
  $R+Y$ decreases with nonzero speed there. For $K$, integrate
  $\sin v\,\sin(\omega s)/(\omega F)$, which has size at most
  $C(1+\xi)e^{-\xi}$ and $E$ derivative at most
  $C(1+\xi)e^\xi$, using $|\partial_E Y|=e^\xi/2$.
  This proves
  $$
  |K|\le C,\quad |\nabla_{R,v} K|\le C(1+\xi),\quad
  |\nabla_{R,v}s|\le Ce^\xi .
  $$
  Indeed $|\nabla_{R,v}E|\le Ce^{-\xi}$ and
  $|\nabla_{R,v}\xi|\le Ce^\xi$.

## Main pulse

Use $b=(P-1)\sin v+D K$.
In the large $R$ chart the bounds above yield
$|b|+|b_v|\le M/(L^2 A^2)$ and $|b_R|\le M/(L^2 A^3)$.
In the center chart $b=O(Ma/L^2)$ with bounded scaled gradient
$O(M/L^2)$, including the remaining region away from the saddle
with $a$ replaced by a constant. In the logarithmic chart,
$$
 |b|\le M/L^2,\qquad
 |\nabla_{R,v} b|
 \le M\left((1+\xi)^2/L^2+
      \mathbf 1_{s\le L}\,e^\xi/L^3\right).
$$
The first bound uses $\sin v=O(e^{-\xi})$.
At fixed $\xi$ the measure $dR\,dv$ after integration over the other
coordinate is at most $C e^{-2\xi}d\xi$ in this chart. Since
$s\le L$ implies $\xi\le CL$, squaring and integrating the displayed
estimate costs at most $M/L^4$ in scaled coordinates. This proves
the main pulse estimate with cost $M/(\varepsilon L^4)$ in physical
$H^1$. These estimates concern the open arc before gluing.

## Endpoint correction

On a rotation put $r=\sqrt E$ and use coordinates $(r,Y)$ near
$Y=0$. For $d\le\kappa\varepsilon$,
$$
 Y\le C\varepsilon r,\quad R\asymp r,\qquad
 d=\int_0^Y
 \frac{dz}{\sqrt{r^2+z^2}\sqrt{1-\varepsilon^2(r^2+z^2)}
                          \sqrt{1-z^2}} .
$$
Indeed $d\ge\operatorname{arsinh}(Y/r)$, hence the first bound.
Choosing $\kappa$ small keeps $Y\le1/2$, since
$\varepsilon r\le1$. This neighborhood never reaches $s=0$.
At fixed $Y$, $|d_r|\le C Y/r^2\le C\varepsilon/r$
and $|d_Y|_r\le C/r$. Also
$|\partial_u r|\le C/\varepsilon$,
$|\partial_v r|\le C\varepsilon$ there. Thus
$|\nabla_{u,v} d|\le C/r$. Physical area is bounded by
$C\varepsilon\,dr\,dY$, with integrated thickness
$C\varepsilon^2 r\,dr$.

Write $b_T(r)=b(T)$ at $R=r,Y=0$. It vanishes for $T\ge L$.
The main pulse estimates at that endpoint give
$$
 |b_T|+r|b_T'|\le
 \frac{M}{L^2(1+r^2)}\mathbf 1_{T\le L},
$$
since $r=e^{-\xi}$ at the logarithmic endpoint and its exponential
decay absorbs polynomial factors in $\xi$. Furthermore $T\le L$
forces $r\ge e^{-CL}$ for small $r$. The bracket in $\Delta b$ is
bounded by $M$ with $d$ derivative bounded by $M/\varepsilon$.
It follows that
$$
 |\nabla_{u,v}\Delta b|\le
 \frac{M}{\varepsilon r L^2(1+r^2)}\mathbf 1_{T\le L}.
$$
Integrating its square against the thickness estimate costs at most
$$
 \frac{M}{L^4}\int_{e^{-CL}}^\infty\frac{dr}{r(1+r^2)^2}
 \le M/L^3 .
$$
This proves (1). At $v=\pi$ the corrected pulse vanishes, permitting
odd reflection, and at $v=0$ it vanishes by the initial values.
At a turning point of a libration the even extension in $u$ has
matching traces. The correction vanishes in a neighborhood of the
separatrix for each fixed $L$ since $T\to\infty$. Across the open
separatrix arcs the main formula is continuous by the graph charts.
Piecewise gradients are the weak gradients by integration by parts
off shrinking disks about the centers and saddles, using boundedness.
This proof does not require second spatial derivatives of the pulse.
