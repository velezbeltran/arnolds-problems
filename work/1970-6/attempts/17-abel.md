# One logarithm via a corrected primitive · 1970-6 · 2026-12-29

**Candidate proof for audit.** Use the hypotheses, notation, index
reference and smoothing argument of [17-dynamic.md](17-dynamic.md).
The proposed improvement for fixed positive integers $m,n$ and skew
cells as $c\downarrow0$ is

$$T_{\rm first}=O_{m,n}(c^{-1/2}(1+|\log c|)).$$

Here the correction at every other transport inversion will be a function
of $Y$, independent of the orbit parameter $d$. This is essential for
its physical $H^1$ cost. The remaining question is whether a logarithm
is necessary. The first step requiring independent audit is stability
of the integral transform at the edge of the complex disk below.

## A model operator

Use $\theta=\arcsin Y$, $z=\sin^2\theta$, and
$B=\sqrt{d+z}\partial_\theta$ at fixed $d$. On unsigned branches
$A=\sqrt{1-cR^2} B$ with the usual sign swap. For the moment use $B$
alone. Let $p$ be as in the previous note and fix $0<D<1/16$ so small
that $p(z)=0$ on $z\le4D$. Start with
$$
 H_0(d,Y)=\int_{Y_0}^Y p(s^2)\frac{ds}{\sqrt{d+s^2}},\qquad
 H_1(d,\theta)=-\int_\theta^{\pi/2}
       H_0(d,\sin q)\frac{dq}{\sqrt{d+\sin^2 q}}.
$$
Thus $BH_0=\cos\theta\,p(z)$ and $BH_1=H_0$.
For $|d|<2D$ the expressions extend analytically, using zero lower
endpoint for $H_0$ and ignoring the identically zero integrands where
$s^2$ or $\sin^2 q$ is below $4D$. In particular $H_1/\cos\theta$
is analytic there with uniform first derivatives in $\theta$ on
$|d|\le 3D/2$.

At each odd $j$ put $V=H_j/\cos\theta$ and seek $h_j(z)$ and
$U=H_{j+2}$ with
$$B^2U=\cos\theta(V-h_j),\quad H_{j+1}=BU,\quad
 U(\pi/2)=0,\quad BU(\arcsin Y_0)=0.$$
The lower condition allows sign changes for even terms and the upper one
for odd terms. We give a bounded linear construction iterating on the same
complex disk. All constants may depend on the fixed $D$ and $p$.

## Correcting the Abel integral

Fix $1/2<\alpha<1$. Require $V$ analytic in $d$ on $|d|<D$ with values
in $C[0,1]$ in $z$, real on the real segment, with expansion at $-D$
$$
 V(d)=v_0+\delta v_1+E(d),\quad \delta=d+D,\quad
 \|E(d)\|_\infty\le M|\delta|^{1+\alpha}.
$$
Include in $M$ the supremum and Lipschitz bounds in $\theta$ of
$V(d),v_0,v_1$, uniformly on this disk. The initial $V$ has these
properties. Define $W(x,s)=V(-x,s)$ for $0\le x<D$, and
$v_0(s)+(D-x)v_1(s)$ for $D\le x\le1$.
Cauchy's formula on radii $(D-x)/2$ at $-x$ applied to $E$ shows that
$W_x$ is continuous and bounded by $CM$ and that
$|W_{xx}|\le CM|D-x|^{\alpha-1}$ off $D$.

Write
$$
 \mathcal A f(x)=\int_0^x\frac{f(s)\,ds}{\sqrt{s(x-s)}},\quad
 b(x)=\mathcal A[W(x,\cdot)](x),\quad
 h_j(z)=\frac{\sqrt z}{\pi}\partial_z
      \int_0^z\frac{b(x)\,dx}{\sqrt{z-x}} .
$$
Use continuous limits at zero. The Abel identity
$\int_s^z dx/\sqrt{(x-s)(z-x)}=\pi$ gives $\mathcal A h_j=b$ by two
successive integrations (the inner primitive vanishes at zero).
More explicitly, reversing integrations, substituting $x=s+t(z-s)$,
then differentiating gives
$$
 h_j(z)=W(z,z)+\frac{\sqrt z}{\pi}
 \int_0^z\frac{ds}{\sqrt s}\int_0^1
 \frac{t W_x(s+t(z-s),s)}{\sqrt{t(1-t)}}\,dt .
$$
Hence $\|h_j(\sin^2\theta)\|_{\rm Lip}\le CM$. Indeed the diagonal
term has this bound, and the second term has bounded $z$ derivative.
For the latter, the endpoint and prefactor contribute $O(M)$.
The differentiated integral is bounded by $CM$ times
$\int_0^z|D-x|^{\alpha-1}dx/\sqrt{z-x}$ after reversing the substitution.
This is uniformly bounded by Hölder's inequality with
$2<p_*<1/(1-\alpha)$ for the first factor. The calculation also
justifies differentiation weakly by absolute integrability.

Put
$$
 q(d,x,s)=\frac{V(d,s)-W(x,s)}{d+x},\qquad
 Q(d,x)=\mathcal A[q(d,x,\cdot)](x),
$$
removing the singularity at $d=-x$ for $x<D$. Set
$$
 J(d,z)=\frac1{2\pi}\int_0^z\frac{Q(d,x)\,dx}{\sqrt{z-x}},
 \qquad U(d,\theta)=-\int_\theta^{\pi/2}J(d,\sin^2 a)\,da.
$$
To check the equation, write $2\pi(d+z)J$ as the sum of the Abel
integral with kernel $(z-x)^{-1/2}$ of $\mathcal A V(d)-b$ and
$\int_0^z\sqrt{z-x}\,Q(d,x)dx$. Differentiating yields
$$
 (d+z)J_z+J/2=(V-h_j)/(2\sqrt z).
$$
This is exactly the required equation since $U_\theta=J$. The lower
condition follows from $J(d,0)=0$ or $\sqrt{d+z}=0$. In particular
at $d=0$ the bounded extension excludes any additional constant of
integration. On $|d|\le D/2$ the functions $q,q_x$ are uniformly
bounded by $CM$, by analytic divided differences for $x\le3D/4$
and the bound for $W_x$ elsewhere. Reversing the integrals in $J$
gives
$$
 J=\frac1{2\pi}\int_0^z\frac{ds}{\sqrt s}\int_0^1
       \frac{q(d,s+t(z-s),s)}{\sqrt{t(1-t)}}\,dt .
$$
Thus $J$ has bounded $\theta$ derivative there, and the $d$ derivative
is bounded by the same divided difference argument. The physical even
primitive $RJ$ therefore has bounded first derivatives in $R,v$.

## Stability at the disk boundary

We show that $V_{\rm next}=U/\cos\theta$ satisfies all the same
requirements with constant $CM$. Put $t=x-D$ and $e_x=E(-x)$ for
$t<0$, $e_x=0$ otherwise. Then
$$
 q=v_1+\frac{E(d)-e_x}{\delta+t},\quad
 q_0=v_1-e_x/t,\quad q_1=e_x/t^2
$$
give the function and its formal constant and linear coefficients
for $t\ne0$. We have $|q|+|q_0|\le CM$ and
$|q_1|\le CM |t|^{\alpha-1}$. For the divided difference, if
$|\delta+t|<|t|/2$ then $t<0$ since $\Re\delta>0$ and Cauchy's
formula in a disk of radius $3|t|/4$ around $-x$ bounds the quotient
by $CM |t|^\alpha$. Otherwise use $|\delta|\le3|\delta+t|$.
These bounds give holomorphy of the integrated functions inside the
disk by dominated integration and uniform bounds $CM$ for $J,J_0,J_1$
obtained from $q,q_0,q_1$, by the same Hölder estimate as above.
Consequently $U/\cos\theta$ and its proposed coefficients are bounded
by $CM$ and Lipschitz away from $\pi/2$. Near $\pi/2$ use
$$
 U_{\theta\theta}=\cos\theta
       \frac{V-h_j-\sin\theta\,J}{d+z}.
$$
The two coefficient identities hold also, by
$tq_0=v_0-W$ and $tq_1+q_0=v_1$, repeating the differentiation
for $J$. Thus the second derivatives for $U,U_0,U_1$ are
$O(M\cos\theta)$ near $\pi/2$. Integrating to their zero endpoint
gives the same Lipschitz bound after dividing by $\cos\theta$.

For the expansion remainder, reverse the outer integrations to write
$$
 V_{\rm next}=-\frac1{4\pi}\int_0^1 K(z,x)Q(d,x)\,dx,\qquad
 K(z,x)=\frac1{\sqrt{1-z}}\int_{\max(z,x)}^1
    \frac{ds}{\sqrt{s(1-s)(s-x)}} .
$$
The nonnegative $K$ has uniformly bounded integral in $x$ by Fubini,
and uniformly bounded $C^{1/2}$ norm in $x$ on $[D/2,3D/2]$.
For $z>2D$ the integrand is smooth in $x$ with the remaining
$(1-s)^{-1/2}$ integrable at the upper end. For $z\le2D$ substitute
$s=x+(1-x)u$, giving weight $[u(1-u)]^{-1/2}$ times a uniformly smooth
function of $x$, and Lipschitz lower endpoint $(z-x)_+/(1-x)$.
Also $\mathcal A$ maps bounded functions to uniformly $1/2$-Hölder
functions on this subinterval. Split at $s=D/4$, differentiating
the kernel below that point and using the $L^1$ difference of the
translated inverse square root kernels above it, bounded by four
times the square root of the translation length.

It suffices to take $\epsilon=|\delta|<D/8$. For $|t|\le2\epsilon$
the divided difference argument gives
$$
 |q-q_0-\delta q_1|\le CM(\epsilon^\alpha+
                 \epsilon |t|^{\alpha-1}).
$$
Integration against $K$ after $\mathcal A$ thus costs
$O(M\epsilon^{1+\alpha})$. Elsewhere the exact remainder is
$$
 \frac{E(d)}{\delta+t}-\frac{\delta^2 e_x}{t^2(\delta+t)} .
$$
The second term costs the same after integrating
$CM\epsilon^2 |t|^{\alpha-2}$ near $D$ and using integrability of
$K$ elsewhere. In the first term replace $1/(\delta+t)$ by
$1/t+O(\epsilon/t^2)$. The error has the desired bound. In the
symmetric annulus $2\epsilon<|t|<D/2$, subtract the value at $x=D$
of $K(z,x)\mathcal A[E(d)](x)$ against $1/t$. The constant cancels
and the remaining numerator is $O(M\epsilon^{1+\alpha}|t|^{1/2})$.
This gives the required uniform expansion and closes the iteration.

## Physical layer and time dependence

For real $|d|\ge D/2$ use the ordinary integrals for $B$, with lower
endpoint $\arcsin Y_0$ for even indices and upper endpoint $\pi/2$ for
odd indices, subtracting $\cos\theta\,h_j(z)$ from each odd source.
They match the corrected formulas at $|d|=D/2$ by the equations and
boundary conditions. For $d\le-D/2$ set $a=\sqrt{1+d}$,
$R=a\sin\beta,\cos\theta=a\cos\beta$. Here $B=Y\partial_\beta$,
$Y\ge\sqrt{D/2}$ and $|\partial_a\theta|\le1/Y$. Thus the correction
has size $C^{j+1}a$ and $a$ derivative bounded by $C^{j+1}$.
Induction by integration over $\beta$ gives
$|H_j|+|\partial_\beta H_j|+a|\partial_a H_j|\le C^{j+1}a$
after enlarging $C$. For $d\ge D/2$, $R$ is comparable to
$N=\sqrt{1+d}$. Since $1/R$ and its $d$ derivative are $O(N^{-1})$
and $O(N^{-3})$, and the correction is independent of $d$, integration
over $\theta$ gives
$$
 |H_j|+|\partial_\theta H_j|+N^2|\partial_d H_j|\le C^{j+1}/N .
$$
All Lipschitz derivative estimates can be taken almost everywhere.
The signs, trace matching and norm conversion from the earlier note
now give for the signed model functions $G_j$
$$
 c^{-1/4}\|\chi G_j\|_2+c^{1/4}\|\chi G_j\|_{H^1}\le C^{j+1}.
$$

For the true initial primitive change $p(s^2)$ in $H_0$ to
$p(s^2+\xi(\sqrt{c(d+s^2)}))$ where $\xi$ is smooth even,
zero for $|X|\le\delta_0$, equal to $X^2$ for $|X|\ge2\delta_0$
and with $|\xi'(X)|\le C|X|$. Denote the signed result by $G_0^*$.
Choose $\delta_0>0$ fixed sufficiently small so
$h_0^*=AG_0^*=F p(Y^2+\xi(X))$ still has strictly negative output
form by $H^1$ convergence as $\delta_0\downarrow0$.
The model and true primitives agree where $|X|\le\delta_0$.
Elsewhere their physical $H^1$ cost is $O(\sqrt c)$ by the tail
bound, valid also for the changed integrand since its extra
$d$ derivative costs $O(c)=O(N^{-2})$ on the physical domain.
In particular $\|G_0^*-\chi G_0\|_{H^1}=O(\sqrt c)$ for sufficiently
small $c$.

Write $h_j=0$ for even indices in the correction convention only.
For $j\ge1$ on the layer,
$$
 G_{j-1}-AG_j=(1-\sqrt{1-cR^2})G_{j-1}+F h_{j-1}(z).
$$
The first term times $\chi$ has physical $H^1$ norm
$O(C^{j+1}\sqrt c)$. Indeed the factor is $O(cR^2)$ with $r$
derivative $O(cR)$, and the model is bounded with bounded first
derivatives in $r,v$ for bounded $R$. On the tail its size and
$v$ derivative are $O(C^{j+1}/R)$ and its $r$ derivative
$O(C^{j+1}/R^2)$. Use $|\partial_u r|\le1/(2\sqrt c)$.
The corrected second term times $\chi$ has physical $H^1$ norm
$O(C^{j+1})$ because $\theta=\arcsin|\sin(v/2)|$ is Lipschitz.

Finally use $k=\lceil 2+|\log c|\rceil$, $\rho=b\sqrt c\,T=Lk$,
and the normalized sine power $a(s)$ of the earlier note in
$$
 b\sqrt c\,g=aG_0^*+
 \sum_{j=1}^{k-1}(-1)^j\rho^{-j}a^{(j)}\chi G_j .
$$
Collecting equal derivatives and using $\|a^{(j)}\|_2\le(\pi k)^j$
gives
$$
 \|(\partial_t+b\sqrt c A)g-a h_0^*\|_{L^2_s H^1}
 \le C\left(\sqrt c+\sum_{j=1}^{k-1}(C'/L)^j
                       +c^{-1/4}(C'/L)^k\right).
$$
Also $\|g_t\|_{L^2_sL^2}=O(c^{1/4})$ for fixed large $L$.
Take $L$ first sufficiently large for the strict output margin and
then $c$ sufficiently small. The index is negative, and the spatial
mollification argument applies because each transport derivative
belongs to $H^1$. This proves the proposed bound subject to audit.
