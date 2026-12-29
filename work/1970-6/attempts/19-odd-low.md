# [1970-6](../../../catalog/1970/1970-6.json) · Explicit odd-sector bound near zero

29 December 2026. **Candidate partial estimate.** For $H=\cos x+\cos y$, $X=\{H,\cdot\}$, use the temporal form of [16-symmetric](16-symmetric.md), originating in [Le Brigant and Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). Take $0<\omega\le\pi/48$. The form is strictly positive on nonzero inversion-odd $H^1$ outputs with zero traces at regular resonances. It combines both odd angular classes on the torus. The argument uses the mixed boundary reduction and a corner wedge suggested by reviewer 18. The gap to the compact-frequency estimates remains.

## Normalization and symmetry

Let $p=\pi/2$, $s=(x+y)/2,t=(x-y)/2$, and
$$
 X=-\cos s\sin t\,\partial_s+\sin s\cos t\,\partial_t .
$$
In the square $(-p,p)^2$ put $a=\cos s\cos t$, $K=K(a)$ the quarter period and $g=p/K$. The time angle $\theta=g\tau$ starts at $t=0,s=\arccos a$. Use $e^{-in\theta}$, $B=(iX)^{-1}$ with eigenvalues $1/(ng)$ on odd harmonics, $R=p/\omega\ge24$. With $Q(h)=\|\nabla h\|^2-\|h\|^2$ the form is
$$
 Q(h)-\sum_{n\ {\rm odd}}\int \frac{y_n}{1-y_n}|h_n|^2\,d\mu,\qquad
 y_n=K/(nR),\qquad d\mu=Ka\,dK/(p^2 E),\qquad E=-aK_a.
$$
We normalize by total area. Here $E\in[\pi/4,1]$ and $K\le p-\log a$, by the period estimates in [16-diagonal](16-diagonal.md). In particular $d\mu/dK\le 2.5K e^{-K}$. Coarea on a quadrant gives $ds\,dt=|da|\,d\tau$.

The two reflections $s\mapsto\pi-s$, $t\mapsto\pi-t$ commute with $X$ on the torus, and their product is inversion. Split into their simultaneous eigenspaces, interchanging $s,t$ and conjugating as needed to take the signs $-,+$ respectively. The other square is then determined by reflection and has identical form. The antiunitary involution $h\mapsto\overline{h(-s,t)}$ preserves $iX$ and the form, so split into its fixed real subspace and $i$ times that subspace. The resonant traces are preserved by these decompositions. In the fixed subspace write $h=u+i v$ with $u$ even in $s$, odd in $t$, and $v$ odd in $s$, even in $t$, both real. All scalar norms are quadrant averages over $(0,p)^2$, and
$$
 D(h)=\|\nabla h\|^2=\frac{1}{2p^2}\int (|h_s|^2+|h_t|^2)\,ds\,dt .
$$
Both functions vanish on $s=p$. The real component has Dirichlet conditions there and at $t=0$, and the imaginary one at $s=0,p$. The remaining sides are free.

The normalized real null vector is $P=2\cos s\sin t$. Write $h=\alpha P+r$ with $r=u_0+i v$ orthogonal to $P$. On real remainders the gradient eigenvalues are $((2j+1)^2+(2k+1)^2)/2\ge5$ after deleting $(0,0)$. On imaginary remainders they are $2(j^2+k^2)$ with $j\ge1,k\ge0$. Only $q=i\sqrt2\sin(2s)$ has eigenvalue two, all others at least four. Normalize $Q(r)=1$ unless $r=0$, a case ruled out below by the first trace. Thus
$$
 D(r)\le2,\qquad \|r\|\le1,\qquad \|u_0\|\le\tfrac12\sqrt{Q(u_0)} .
$$

## Quantitative trace and weighted norms

On $K=R$ the first resonance demands $T_R(h)=0$, where
$$
 T_K(h)=K^{-1}\int_0^K(u\sin\theta+v\cos\theta)\,d\tau .
$$
Indeed $h_1=iT_K(h)$ by parity. We will use
$$
 T_R(P)\ge3.12/R,\qquad
 \alpha=-T_R(r)/T_R(P),\qquad
 \|\alpha\|_{Q^*}\le .87\sqrt R .                                      \tag{1}
$$
For the first inequality use $P=-2Xs$ and $\sin\theta=\cos(g(K-\tau))$. At fixed $s$ the remaining time equals $\int_0^s (\cos^2 w-a^2)^{-1/2}dw$. For $s\le\arccos\sqrt a$ it is bounded by $\operatorname{arsinh}(\tan s)/\sqrt{1-a}$. Its squared integral in $ds$ over the entire arc is at most $4/(1-a)+2R^2\sqrt a<4.1$ by $\int_0^\infty y^2\operatorname{sech} y\,dy\le4$, $a\le e^{p-R}$. Therefore $R T_R(P)\ge 2\arccos a-4.1g^2>3.12$.

For an elementary dual norm bound put $w=p-s$, $z=p-t$. In the half arc $w\le z$ set
$$
 x=\log(p/z),\quad \rho=w/z=\arcsin(a/\sin z)/z,\quad
 L=d\tau/dx=z/\sqrt{\sin^2 z-a^2},\quad
 \arcsin\sqrt a\le z\le p.
$$
The other half interchanges $w,z$ and sine and cosine weights. At fixed $x$ join the two segments $(yz,z),(z,yz)$ in $(w,z)$ coordinates, taking $y$ from zero to one and back to zero. The starting value is zero. Integrating the squared derivatives with respect to path parameter $y$ on both segments and then in $dx$ costs at most $2p^2 D(h)$ by the Jacobian $z^2$. The two evaluations at $y=\rho$ are integrations of the path derivative over lengths $\rho$ and $2-\rho$, with overlap $\rho$. Thus the sum of the squared dual lengths for the real and imaginary weighted evaluations is $2+2\rho\sin(2\theta)$. Cauchy–Schwarz gives
$$
 |T_R(h)|^2\le \frac{2p^2D(h)}{R^2}
            \int_0^{R/2} L(2+2\rho)\,d\tau
 \le \frac{2p^2(R+1.66)}{R^2}D(h).
$$
Indeed $\int L\,d\tau\le R/2+(1-\log 2)/(1-a)+aR$ by $1/\sqrt{1-a}\le1+a$ here and $\int_0^p(z-\sin z)/\sin^2 z\,dz=1-\log2$. Also
$\int L\rho\,d\tau\le a(1-a)^{-3/2}\int_{\arcsin\sqrt a}^p\csc^3 z\,dz<.51$.
For example split at $.1$, using $\sin z\ge .998z$ below $.1$ and $\sin z>.099$ above. These trace calculations apply to $H^1$ functions by approximation and the interior trace theorem.

To replace $D$ by $Q$ in the dual estimate use the spectral bounds. The squared dual norm costs at most $4/3$ of the Dirichlet dual norm squared plus $|T_R(q)|^2/3$, where the extra term corrects $1- (4/3)/2$ on the exceptional eigenvalue. Since $\int_0^K\sin(2s)\,d\tau=2a\tan(\arccos a)\le2$, one has $|T_R(q)|\le2\sqrt2/R$. These estimates yield (1).

The same path inequality gives for $K\ge4.5$ the orbit average
$$
 \overline{|r|^2}\le16D(r)/K
$$
because the sum of both path lengths is two and $4p^2\max L\le4p^3/\sqrt{1-a}<16$. Integrate the tails of $K^2$ using the density bound to obtain
$$
 \|Kr\|^2\le 4.5^2+160(4.5+1)e^{-4.5}<31 .
$$
Also $BP=2i s$ and
$$
 \|BP\|^2<3.30,\qquad \|KBP\|<7.4,\qquad \|K^2BP\|<55 .
$$
The last follows from $|BP|\le\pi$ and $2.5\int_0^\infty K^5 e^{-K}dK=300$. For the middle bound use $K\le p+\ell(s)+\ell(t)$ with $\ell(s)=\log\sec s$. The cosine expansion $\ell=\log2+\sum_{j\ge1}(-1)^j\cos(2js)/j$ in $L^2$, obtained by radial limits of the logarithm series, gives mean $\log2$, variance $p^2/3$ and mean $s^2\ell(s)$ equal to $(p^2/3)\log2+\sum j^{-3}/2$. Use $\sum j^{-3}<1.21$ by summing through five and the integral test, and $s^2\ell(s)^2\le p^2\ell(s)^2$. Expanding the square gives the claimed bound.

## Leading cross term

Let $\beta(r)=\operatorname{Re}\langle BP,r\rangle$. The squared dual norm on the $Q$ space is at most $2+(3.30-2)/7<1.48^2$ since $\beta(q)=\sqrt2$ and all other contributing eigenvalues are at least eight. Crucially
$$
 \langle\alpha,\beta\rangle_{Q^*}\le0 .
$$
Indeed the Riesz representative of $\beta$ is $i b(s)$ with
$$
 b=-2s+2p\sin(\sqrt2s)/\sin(\sqrt2p)\ge0 .
$$
This solves $-b''/2-b=2s$ with zero Dirichlet data and is positive by concavity of the sine on the indicated interval. Hence $T_R(i b)\ge0$ and (1) proves the sign.

Write $A=.87\sqrt R$, $d=(4/3)\omega^2(3.30)A^2$ and $x=1.48\omega A$. Decomposing the Riesz vector of $\beta$ parallel and orthogonal to that of $\alpha$, the parallel cross contribution is nonpositive. The largest eigenvalue of the remaining two-dimensional bound gives
$$
 2\omega\alpha\beta+(4/3)\omega^2\alpha^2\|BP\|^2
 \le (d+\sqrt{d^2+4x^2})/2 <.619 .                             \tag{2}
$$
All numerical bounds here and below use $p<1.571$, $R\ge24$.

## Remainder estimates

Split $y/(1-y)=y+y^2/(1-y)$. The linear term on the full square contributes $2\omega\alpha\beta$ and the remainder $\omega\langle Br,r\rangle$ since $\operatorname{Re}\langle BP,P\rangle=0$. As $B$ exchanges the real and imaginary parity spaces and $\omega B$ has orbit norm $K/R$,
$$
 |\omega\langle Br,r\rangle|
 \le 2\|Kv\|\|u_0\|/R\le \sqrt{31}/R<.233 .
$$
We use the sharper bound $\sqrt{31}/(2R)<.117$ from applying the weighted norm estimate to $i v$ with its own $Q$ norm and $\sqrt{Q(i v)Q(u_0)}\le1/2$.

On $K\le R/2$ use $y^2/(1-y)=(y^2+y^3)/(1-y^2)$ with $|y|\le1/2$. The even part on $\alpha P$ is covered by (2), and the odd one on it vanishes. To bound the remainder quadratic in $r$, the same weighted norm estimate above gives $\|Ku_0\|^2\le12 Q(u_0)$ by $\|u_0\|^2\le Q(u_0)/4$, $D(u_0)\le 5Q(u_0)/4$. Thus the even and odd parts together cost at most
$$
 \frac4{3R^2}\left(12 Q(u_0)+31 Q(iv)+\sqrt{12\cdot31 Q(u_0) Q(iv)}\right)
 \le\frac{4\cdot36}{3R^2}<.084 ,
$$
using $K/R\le1/2$ on the odd mixed term and $4(36-12)(36-31)>12\cdot31$. For the mixed term the even part only pairs with $u_0$ and the odd part only with $iv$. Using the $KBP$ and $K^2BP$ bounds it costs at most
$$
 \frac{4\omega A}{3R}\left(7.4\sqrt{Q(u_0)}+\frac{110}{R}\sqrt{Q(iv)}\right)
 \le \frac{4\omega A}{3R}\sqrt{7.4^2+(110/R)^2}<.135 .             \tag{3}
$$

For $K\ge R/2$ use $\overline{|P|^2}\le4/K$ by integrating $P^2 d\tau=4\cos s\sin t\,|ds|$. Hence $\overline{|h|^2}\le(2A+\sqrt{32})^2/K\le9R/K$. For $n<0$ the positive multiplier $y_n^2/(1-y_n)$ is at most $K/R$. For $n>0$ drop the favorable side $K>nR$. For $K\le3nR/4$ use the bound $4$, and for $3nR/4<K<nR$ the bound $nR/(nR-K)$. Write $N=nR$, $\delta=e^{-N}$. Outside the intervals $N-\delta<K<N$ for each respective order, the positive tail costs at most
$$
 22.5 R \left[
 (4.5+1/R)e^{-R/2}
 +\sum_{n\ge1} N\big(e^{-3N/4}+N e^{1-N}\big)
 \right]<.016 .
$$
Indeed split the last interval at $N-1$ and integrate the simple pole up to $N-\delta$. The displayed bound follows at $R=24$ by geometric majoration of each series by twice its first term.

Finally, on each short interval use $h_n(N)=0$, $|h_n(K)|^2/(N-K)\le\int_K^N|h_n'|^2$. The ratio of the maximal and minimal measure density there is at most 2 by $E\in[\pi/4,1]$, $(\log a)'=-1/E$. The radial axis coefficient of [16-axis](16-axis.md) is at least $K^2/3$ there. Thus all such intervals together cost at most
$$
 \sup_{N\ge R}\frac{6N e^{-N}}{(N-1)^2}D(h)
 \le \frac{6R e^{-R}}{(R-1)^2}(A^2+2)<.001 ,
$$
by orthogonality to the real null vector. These arguments bound the adverse part even if the favorable sum diverges.

The total subtracted correction is bounded above by $.619+.117+.084+.135+.016+.001=.972<1=Q(h)$. All estimates are analytic. The decimal constants are rational upper bounds. This calculation still needs independent checking, particularly the signs and the tight sum in (2)–(3).
