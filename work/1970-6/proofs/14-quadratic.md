# [1970-6](../../../catalog/1970/1970-6.json) · Improved universal upper coefficient

Checked `attempts/19-quadratic.md` at `3af2209ece71ce4ecbac686d0c5c81080b6cead3c7f1cb8facfdcfdf432e1a55`. **Pass.** Harmonic projection kills the bracket without exactness. The square-root graph norm and polar decomposition need no ellipticity of $M$. The comparison via resolvents and elliptic majorant has the stated symbol. The dyadic tail is uniform in $T$ and gives the factor $1+1/\sqrt2$.

The following Fourier argument replacing dyadic summation gives
$$
 \limsup N(T)/T^2\le\frac1{18\pi}\int|d\zeta|^2\,d\mu
$$
without periodicity of the flow. This is $32/3$ times the isometric coefficient.

Use 19-quadratic through (3) including the mesh. Set $q=U_t C u(t)$. For actual tests $q=(U_t|M|^{1/2}f)'$ has zero integral by the two endpoints. Thus the skew term is $\langle S\partial_t^{-1}q,q\rangle$ for the periodic time multiplier $T/(2\pi i n)$ at $n\ne0$, zero at zero. The primitive differs by a constant, which drops out in the pairing. Complexify, preserving real negative dimensions as complex dimensions. Let $P_n$ project to the negative spectrum of $S/(i n)$. On $(\ker M)^\perp$ one has $S^2=-I$, so $P_n,P_{-n}$ are complementary there. By conjugation $\|P_n v\|^2=\|v\|^2/2$ for every real $v$ there. Discarding the positive part leaves the lower bound $(1-\eta)\|u\|^2-\|Au\|^2$, with
$$
 (Au)_n=\sqrt{T/(2\pi |n|)}P_n\widehat q_n,\quad n\ne0
$$
in orthonormal Fourier modes.

Use real spatial singular bases $C v_j=\sqrt{\beta_j}w_j$ for positive $\beta_j$ and zero on the kernel. In scalar time columns $j$ and spatial rows $n$, blocks are $x_{nj}W_{nj}$ with
$$
 x_{nj}=\sqrt{T\beta_j/(2\pi |n|)},\qquad
 W_{nj}v=T^{-1/2}\int_0^T e^{-2\pi i nt/T}P_n U_t w_j\,v(t)\,dt .
$$
The full matrix $W$ is contractive by orthonormality of the columns $w_j$, unitarity, Parseval and projection. Each block has squared Hilbert–Schmidt norm $1/2$ by the real-vector identity, since $U_t$ preserves $(\ker M)^\perp$.

For $0<c<\sqrt{1-\eta}$ replace $x_{nj}$ by $\min(x_{nj},c^2/x_{nj})=c\exp(-|\log(x_{nj}/c)|)$. The resulting matrix $A_0$ has norm at most $c$. Indeed $\log(x_{nj}/c)$ separates as a row plus a column constant, and
$$
 e^{-|s|}=\int_{\mathbb R}e^{i\tau s}\frac{d\tau}{\pi(1+\tau^2)}
$$
expresses $A_0/c$ as an average of $W$ multiplied on each side by diagonal unitaries. First use finite rows and columns, then density. The remainder has finitely many nonzero blocks for fixed $T$. Summing the lower bound on its norm squared over an orthonormal basis of the image in $u$ of any $k$-dimensional negative space after the mesh gives
$$
 k(\sqrt{1-\eta}-c)^2\le\|A-A_0\|_{\rm HS}^2
 =\sum_{n\ge1}\sum_{j:\beta_j>0}(\sqrt{b_n\beta_j}-c^2/\sqrt{b_n\beta_j})_+^2,\quad b_n=T/(2\pi n).
$$
The two time signs cancel the half factor.

Write $L=\int|d\zeta|^2\,d\mu/(8\pi)$. The elliptic majorant gives $\limsup j\beta_j^2\le L$. For $L'>L$ omit finitely many initial indices, costing $O_{c,L'}(T\log(2+T))$ in total since $n=O(T)$ and each summand is bounded by $b_n\beta_j$. Bound the remaining decreasing $j$ sum by the integral on $0<j<\infty$ with $\beta_j$ replaced by $\sqrt{L'/j}$. Substituting $y=b_n\sqrt{L'/j}/c^2$ gives
$$
 \frac{2L'b_n^2}{c^2}\int_1^\infty (y-2+y^{-1})y^{-3}\,dy=\frac{2L'b_n^2}{3c^2}.
$$
Summing $b_n^2$ gives $T^2/24$. The mesh costs $O_\eta(T)$. Take a limsup then $L'\downarrow L$ and $\eta\downarrow0$, obtaining $\limsup N(T)/T^2\le2L/[72c^2(1-c)^2]$. Set $c=1/2$. For finite times use $L'=\sup_j j\beta_j^2$ without omitting terms, retaining the mesh and $\eta$. If $C=0$ use the mesh alone.
