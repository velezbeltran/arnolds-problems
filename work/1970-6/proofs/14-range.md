# [1970-6](../../../catalog/1970/1970-6.json) · Review and sharp equivalent for the analytic family

Reviewed `attempts/00-weyl.md`, SHA-256 `fe9a077a7a5e36734e691b05f996f56eb8ac3c11de17b777e55623db528463d8`, using the separately reviewed `19-weyl.md` at `8329664582a2`. **Pass.** The two times become one after moving the base point and angle because the squared transport factor and the angular Jacobian cancel the two inverse stretches. The fiber integral has diagonal entries $2\pi/(1+h)$ and $2\pi h/(1+h)$ in a determinant-one eigenframe. The inverse-metric term is precisely the squared norm at the transported point. Reversal preserves the trace and produces the required factor two. The resulting compact formula has the stated normalization.

The constraint $-A_s+B_\theta=2s$ gives the correct mean $R$ via either polar limit. In Cartesian pole coordinates $D=R^{5/2}f(s)$ implies $(A-R)/R^2=u f(s)$ and $B/R=v[(5/2)R'f+Rf']$. The metric difference is analytic and vanishes at the poles using $R\,d\theta=u\,dv-v\,du$ and $ds=0$ at the poles. The relative speed estimate has a continuous extension there. The bounds on $F'$ and $F/R$ hold on the indicated regions. The caps cost $O(m^{-2})$, and $R/(1+mR|\cos(ms)|)\le1/(1+m|\cos(ms)|)$ gives the claimed integrated upper estimate. The interior-period lower estimate and the continuous-amplitude argument cover the open endpoint and all intermediate values. No uniform assertion as $a\to0$ is needed.

## Additional candidate refinement

For fixed $0<a<1/2$ I obtain the equivalent
$$
 C\sim\frac{(1-a^2)^{3/2}}{6\pi^2a}\,\frac{\log^2 m}{m}.
$$
Here $C$ is the coefficient in the original counting law. Use all notation of `00-weyl.md`. Average the weight $A_1$ with $A_2$ by swapping the two independent angles. With $X=1+e\cos p\cos q$, the exact formula becomes
$$
 C=\frac1{24}\int_{-1}^1 R J(b,e)\,ds,\qquad
 J(b,e)=\mathbb E_{p,q}
 \frac{X(X^2-e^2\sin^2 p\sin^2 q)}
 {X^2+b^2\sin^2 q(\cos p+e\cos q)^2}.
$$
Indeed $(A_1+A_2)/(2R)=X$ and $A_1 A_2/R^2=X^2-e^2\sin^2p\sin^2q$.

Write $L=b|\sin q|$. For $L\ge1$, averaging in $p$ gives
$$
 \frac{H(q,e)}L + O_a\left(\frac{\log(2+L)}{L^2}\right),\qquad
 H(q,e)=\left.\frac{X^2-e^2(1-u^2)\sin^2 q}{\sqrt{1-u^2}}\right|_{u=-e\cos q},\quad X=1+eu\cos q.
$$
To check uniformity, $u=\cos p$ has density $1/(\pi\sqrt{1-u^2})$. Outside $|u+e\cos q|\le1/4$ the integral costs $O_a(L^{-2})$. Inside, freeze all smooth numerator and density factors and $X$ in the denominator at $u=-e\cos q$. With $w=u+e\cos q$, the resulting integrand error is bounded by $O_a(|w|/(1+L^2w^2))$ since $X\ge1-a$. Integrate and extend the frozen kernel to the full line, using $\int_{\mathbb R}(X^2+L^2 w^2)^{-1}dw=\pi/(XL)$.

For $b\ge2$ the part $L<1$ costs $O_a(1/b)$ in the original bounded integrand. The displayed error on $L\ge1$ also averages to $O_a(1/b)$ by comparison with distance from $\pi\mathbb Z$. At both zeros of $\sin q$ the function $H$ is $(1-e^2)^{3/2}$, with bounded first derivative. Replacing it by this constant costs $O_a(1/b)$. Thus
$$
 J(b,e)=\frac{2}{\pi}(1-e^2)^{3/2}\frac{\log b}{b}+O_a(1/b).
$$

Fix a closed interior interval $I=[-1+\delta,1-\delta]$. Uniformly there $F=R+O_\delta(1/m)$, so with $x=|\cos(ms)|$,
$$
 b=a m R x+O_a(1),\qquad
 (1-e^2)^{3/2}=(1-a^2)^{3/2}+O_{a,\delta}(x^2+1/m).
$$
On $mx\ge K_{a,\delta}$ with a sufficiently large fixed threshold this gives
$$
 R J=\frac{2(1-a^2)^{3/2}}{\pi a}\frac{\log(mx)}{mx}
  +O_{a,\delta}\left(\frac1{mx}+
  (x^2+1/m)\frac{\log(mx)}{mx}\right).
$$
The complementary set costs $O_{a,\delta}(1/m)$ and the error integrates to $O_{a,\delta}(\log m/m)$ by periodicity. Over a full period the leading kernel with the cutoff has average
$$
 \frac{2}{\pi m}\int_{K_{a,\delta}/m}^1
 \frac{\log(mx)}{x\sqrt{1-x^2}}\,dx
 =\frac{\log^2 m}{\pi m}+O_{a,\delta}(\log m/m)
$$
by replacing $(1-x^2)^{-1/2}$ by one, whose difference is integrable against $dx/x$. Partial periods cost $O_{a,\delta}(1/m)$ since the cutoff kernel is bounded.

For the excluded intervals use the upper bound of `00-weyl.md`. On $R\ge1/m$ it gives $RJ\ll_a \log(2+m)/(1+m|\cos(ms)|)$, so their total cost is $O_a((\delta+1/m)\log^2m/m)$ by enclosing each in whole periods. The very small caps still contribute $O(m^{-2})$. Taking $m\to\infty$ at fixed $\delta$ and then $\delta\downarrow0$ multiplies the interior average by $2/24$, giving the stated equivalent.
