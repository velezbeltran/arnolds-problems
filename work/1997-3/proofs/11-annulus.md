# [1997-3](../../../catalog/1997/1997-3.json) · The annulus with arbitrary data

**29 December 2026 UTC. Candidate strengthening of the surface example, separate from the paper.** On a compact smooth annulus, fix *any* smooth real one-form $\beta$ with $d\beta$ nowhere zero and prescribe a smooth nonzero conormal along both boundary circles. Then $d\alpha=\alpha\wedge\beta$ has a solution with those boundary values and with $\alpha$ nowhere zero on the entire annulus. The two boundary signs are independent. The proof also covers a zero period of $\beta$ on either boundary circle. The [manuscript](../paper.tex) does not impose interior nonvanishing. For motivation and the Euler-characteristic restriction in this stronger problem see [15-surfaces](15-surfaces.md). The boundary correction uses the two moment conditions in [12-analytic](../attempts/12-analytic.md).

Write the annulus as $[0,1]\times\mathbb R/(2\pi\mathbb Z)$ in $(u,v)$, choosing the direction of $v$ so $d\beta=A(u,v)\,du\wedge dv$ with $A>0$. Set
$$
 m(u)=\frac1{2\pi}\int_0^{2\pi} A(u,v)\,dv,\qquad
 s=a+\int_0^u m(w)\,dw,\qquad
 \theta=\frac1{m(u)}\int_0^v A(u,w)\,dw
$$
where $2\pi a$ is the period of $\beta$ at $u=0$ in increasing $v$. These give annular coordinates $a\le s\le b$, $b>a$, since $\theta$ increases by $2\pi$ on each circuit. Then $d\beta=ds\wedge d\theta$ and $\beta-s\,d\theta=dH$ since this difference is closed with zero period on the generator. Solve for $\beta_0=s\,d\theta$ with boundary covectors multiplied by $e^H$. Multiplication of the resulting solution by $e^{-H}$ solves the original equation with the original boundary values.

Write $\alpha=f\,ds+g\,d\theta$ in this gauge. The equation becomes
$$
 \partial_sg=\partial_\theta f+s f.
$$
The requested data are $g=0$ and $f=F_e(\theta)$ at each endpoint $e=a,b$, with $F_e$ of constant nonzero sign. First build a radial solution with the correct two signs. Let $P$ have simple roots at the nonzero endpoints, a double root at an endpoint equal to zero, and no other roots. If $0$ lies in the interior choose $h$ linear with derivative $-P'(0)/P(0)$, otherwise take $h=0$. Then $g=P e^h$ and $f=g'/s$ are smooth and at each endpoint $f$ is nonzero, including when the endpoint is zero. To reverse just one relative sign, multiply $P$ by $s-c$ for any interior $c\ne0$ and recompute $h$ by the same rule. This reverses one endpoint sign, and $f$ is nonzero at the new root. Change the global sign if necessary. In all cases $f,g$ never vanish simultaneously.

For each endpoint choose a short disjoint collar where $f$ is bounded away from zero. Change $f$ there by $U(s,\theta)=\chi_\delta(s)(F_e(\theta)-f(e))$ with a cutoff between zero and one, supported within distance $\delta$ of that endpoint and equal to one near it. For sufficiently small $\delta$, $f+U$ keeps its strict sign, by uniform continuity and the positive minimum of $|F_e|$. Now add to $U$ two fixed smooth bump functions in the collar away from the endpoint multiplied by smooth functions of $\theta$, so the corrected $U$ satisfies
$$
 \int U\,ds=\int sU\,ds=0
$$
at each $\theta$. Use nonnegative unit-integral bumps with disjoint ordered supports. Their mean positions differ, so the two coefficients are uniquely determined and $O(\delta)$ uniformly. The sign of $f+U$ therefore stays fixed throughout the collar. Replace $g$ there by
$$
 g(s)+\int_e^s (\partial_\theta U(w,\theta)+w U(w,\theta))\,dw.
$$
Both moment conditions imply that this correction vanishes identically beyond its support toward the interior. Thus the new solution glues smoothly, has the prescribed data, and never vanishes. The correction can be done independently at both ends.
