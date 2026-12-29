# [1983-5](../../../catalog/1983/1983-5.json) · Simultaneous sextic count with a sharp plane section

**29 December 2026. Candidate strengthening of [13-sextic](13-sextic.md) and [15-sextic](15-sextic.md).** The ambient and planar counts can be **52 and 13 maxima** simultaneously with all 125 and 25 critical points real Morse. By the [planar lift](15-planar-lift.md) this gives 195 maxima in four variables with all 625 critical points real Morse, followed by the recurrence $U_{n+1}=3U_n+3U_{n-1}$. This concerns a lower bound, without a claim of sharpness in dimensions three and higher.

Use the construction of [13-sextic](13-sextic.md) up to the end of “Prescribing the top form via a plane”, with $G$ fixed and $M$ sufficiently large. The following replaces the entire smoothing argument. Write
$$
 C=\{H=L-M=0\},\quad t=X/M,\quad u=L-M,\quad v=H,\qquad h_M(t)=G(t,0,0)
$$
where $G$ in the last expression is in coordinates $(t,u,v)$. These coordinates are valid near all of $C$ since $X\ne0$ there. Use
$$
 Q=H(L-M)+\delta^2 X/M,\qquad F=-Q^2+\lambda\delta^4 G.
$$
Choose $\lambda$ large and positive, **then** $\delta$ small and positive. The restriction to $L=M$ divided by $\lambda\delta^4$ is $G|_{L=M}-t^2/\lambda$. It retains the 25 Morse points and 13 maxima of the selected plane height. We also require that
$$
 K(t)=-t^2+\lambda h_M(t)
$$
retain, near the twelve simple stationary points of $h_M$, twelve simple stationary points with $t\ne0$. This needs only increasing $\lambda$ before fixing it. We count the ambient critical points as follows.

1. Away from $C$, each of the 62 and 25 selected Morse points on the two smooth sheets persists with one additional negative direction. Use $Q$ as normal coordinate near that point for all small $\delta$, solve the normal equation $-2Q+\lambda\delta^4 G_Q=0$ smoothly, then divide the reduced height by $\lambda\delta^4$ to recover the original sheet restriction in the smooth limit. This contributes $32+13$ maxima.

2. At each of the twelve stationary points $t_0$ of $h_M$ put $u=\delta U$, $v=\delta V$. Write $W=UV+t$ and solve for $V=(W-t)/U$ near a nonzero $U$. Then
$$
 F/\delta^4=-W^2+\lambda G(t,\delta U,\delta(W-t)/U).
$$
The $W$ equation gives a smooth critical branch $W=O(\delta)$ with negative second derivative. After eliminating $W$ and dividing by $\lambda$ we have
$$
 h_M(t)+\delta\left[G_u(t,0,0)U-G_v(t,0,0)t/U\right]+O(\delta^2)
$$
smoothly. At $t_0$, the two coefficients $G_u,G_v$ are $\alpha,\gamma$ from the earlier proof. Since $-\alpha\gamma t_0>0$, the bracket has two nonzero simple stationary points of opposite types. Taking the $t$ derivative and the $U$ derivative divided by $\delta$ gives a triangular nonsingular limiting system. These 24 points persist, with seven maxima by the restricted $t$ types.

3. The smaller scale $u=\delta^2 U$, $v=\delta^2 V$ recovers twelve additional points. On fixed neighborhoods
$$
 F/\delta^4=K(t)+\delta^2\left[-2t UV+\lambda G_u(t,0,0)U+\lambda G_v(t,0,0)V\right]+O(\delta^4).
$$
At each selected stationary point of $K$ the bracket has a unique nondegenerate saddle in $U,V$ because $t\ne0$. The $t$ equation and the other two equations divided by $\delta^2$ have an invertible block triangular limit. The points are Morse and none is a maximum. They are distinct from those in step 2 since there $U=u/\delta$ tends to a nonzero number. Large constants depending on $\lambda$ cause no problem since it was fixed first.

4. At $X=Y=0$ and $3L^2-2ML+1=0$ the product $H(L-M)$ has two Morse stationary points away from zero level with indefinite Hessian. These persist for $F$ by its limit $-[H(L-M)]^2$ and contribute no maxima.

This gives $62+25+24+12+2=125$ real Morse points and $32+13+7=52$ maxima. A simultaneous arbitrarily small generic perturbation of the sextic preserves both finite lists and makes both complex leading hypersurfaces smooth. The latter conditions are open dense since the sum of the sixth powers in adapted coordinates satisfies them. Bézout then excludes further critical points in either space.
