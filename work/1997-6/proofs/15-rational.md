# [1997-6](../../../catalog/1997/1997-6.json) · A rational oval with one positive special point

**29 December 2026 UTC. Candidate proof and independent audit.** This is a bounded-region construction for smooth functions on the plane with no assumption on the other components of the parabolic locus. I checked the English statement on p. 119 and comment on pp. 589–590 (scan 134, 603–604) and the corresponding 1995-3 comment on pp. 572–573. Aicardi's example supplies two positive and one negative special point. The polynomial obstruction in [Guadarrama-García, Corollary 1, p. 2 and §§7–8, pp. 11–12](https://arxiv.org/pdf/2510.04025v1) requires additional assumptions including connectedness of the full parabolic locus. This construction does not impose them. I use the lead and slot 13's boundary correction idea, the lead's order-six oval and his rational coefficient. My independent choices are the globally regular rational profile, uniform algebraic inequalities and effective constant below. No numerical sampling is needed.

## Formula

Write $v=y+x^2$, $P=1-v-3x^4$ and
$$
 R=1-x^6-(1-v)^2,\quad
 A=4[v(1-v)^2+x^2P^2],\quad B=4[(2-v)P^2+x^4(1-v)^2].
$$
For any $M\ge 10^{1100}$ put
$$
 D=A^2+B^2+R^2,\qquad F=\frac{vA+x^4B}{D},\qquad
 K(s)=\frac{s^2}{2(1+Ms+M^2s^2)},\qquad
 f=\frac{y^2}2+\frac{x^2y}2+\frac{x^4}6-FK(R).
$$
The oversized constant makes the estimates short. The rational function has degrees bounded independently of $M$. The open domain $R>0$ is a bounded disk with smooth connected boundary by the polynomial coordinate change $(x,y)\mapsto(x,v-1)$ and the equation $x^6+(v-1)^2=1$.

All estimates refer to $R\ge0$ unless stated otherwise. Here $0\le v\le2$, $|x|\le1$, $-1\le y\le2$, $x^6\le2v$, $0\le R\le 2v$, $A,B,F\ge0$. We have $D\ge 10^{-8}$. Indeed if $v\le .01$ then $x^4\le(.02)^{2/3}<.08$, $P>.7$, and $B>1$. If $v\ge.01$ and $|1-v|\ge.1$ then $A\ge.0004$. For $|1-v|<.1$ either $R\ge.1$ or $x^6>.89$, giving $|P|>2$ and $A>1$. Outside the disk $R^2>0$ suffices, and $1+t+t^2$ is positive on the real line. This proves global smoothness.

Let $H_0$ be the Hessian before the correction, $n=\nabla R$. Then
$$
 H_0=\begin{pmatrix}v+x^2&x\\x&1\end{pmatrix},\qquad
 \det H_0=v,\qquad n^T\operatorname{adj}(H_0)n=A.
$$
The central identity follows by canceling the terms in $(1-v)^2$ in $vB-x^4A$:
$$
 v-FA=\frac{vR^2+4BRP^2}{D}\ge0 .
$$
The matrix $H_*=H_0-FK''(R)nn^T$ has determinant $v-FAK''$. With $t=Ms\ge0$,
$$
 K''(s)=\frac{1-3t^2-t^3}{(1+t+t^2)^3},\qquad
 |K''|\le1,\quad 1-K''\ge\frac{t}{1+t}\ge\tfrac12\min(t,1).
$$
The middle inequality follows already from $K''\le1/(1+t)$. Also $K'=s(2+t)/(2(1+t+t^2)^2)$, so $0\le K'\le\min(s,M^{-1})$ and $0\le K\le s\min(s,M^{-1})/2$. Therefore
$$
 \det H_*\ge v-FA,\qquad \det H_*\ge\tfrac12v\min(MR,1).
$$

## Error estimates

The actual Hessian is $H_*+E$, with
$$
 E=-K'(R)(F\nabla^2R+n\otimes\nabla F+\nabla F\otimes n)-K(R)\nabla^2F.
$$
Here are details of crude bounds using maximum entry norms. The sum of absolute polynomial coefficients weighted by $2^{\text{total degree}}$ is submultiplicative and bounds absolute values on $|x|,|y|\le2$. In this norm $v,1-v,2-v,P,R$ are bounded respectively by $6,7,8,55,114$. Thus $A,B\le10^5$ in this norm, $D\le10^{11}$ and $C=vA+x^4B\le10^7$. Degrees of $C,D$ are at most 20. Taking derivatives of order at most two costs a factor at most $20^2$, so $D$ and its derivatives are bounded by $10^{14}$, those of $C$ by $10^{10}$ and those of $R$ by $10^5$. Since $D\ge10^{-8}$, reciprocal differentiation bounds $D^{-1}$ and its first and second derivatives by $10^8,10^{30},10^{53}$ respectively. Thus $|F|\le10^{15}$ and $|\nabla^2F|\le10^{64}$.

Both $C$ and its gradient vanish at the origin. The coordinate bounds $|x|\le2v^{1/6}$ and $|y|\le v+x^2\le 6v^{1/6}$, followed by the mean value bound in the coordinate box, give $|C|,|\nabla C|\le10^{11}v^{1/6}$. Thus $|F|,|\nabla F|\le10^{43}v^{1/6}$. Put $L=\min(R,M^{-1})$. Using $K(R)\le vL$ and $v\le2v^{1/6}$ gives
$$
 |H_*|\le10^{26},\qquad |E|\le10^{66}v^{1/6}L,\qquad
 |\det\nabla^2 f-\det H_*|\le10^{135}v^{1/6}L .
$$
For the last estimate expand the two by two determinant, bounding the four mixed terms and the two quadratic terms separately.

If $v\le10^{-900}$, the central identity gives $v-FA\ge10^{-11} R$ by $B>1, P>.7, D\le10^{11}$. The error is at most $10^{-15}R$. Otherwise $\det H_*\ge\tfrac1210^{-900}\min(MR,1)$, whereas the error is at most $2\cdot10^{135}M^{-1}\min(MR,1)$. In either case the determinant is bounded below by a positive constant times $R$ throughout the disk. At $R=0$ the correction has $K=K'=0$ and $K''=1$, giving determinant zero by the identity. The lower bound and $\nabla R\ne0$ prove regularity along the entire oval by the inward directional derivative. At the origin the Hessian is $\operatorname{diag}(0,1)$ since $F(0)=0$. Thus by connectedness the Hessian is positive definite inside.

## Tangencies and sign

On the boundary the correction to the Hessian is $-Fnn^T$ and hence does not change its evaluation on any tangent vector. There $H_0$ is positive definite except at $v=0$, the single origin. The origin has vertical normal $n=(0,2)$, so its horizontal tangent is the kernel of the corrected Hessian. It is the sole special point.

To check the lifted sign, let $p=dy/dx$ and $Q=f_{xx}+2pf_{xy}+p^2 f_{yy}$. Give $x,p$ weight one and $y$ weight two. Then $A$ starts at weight two, $F$ at least at weight four and $K(R)$ at weight four. The correction has weight at least eight and contributes only weight at least six to $Q$. Thus
$$
 Q=y+2x^2+2xp+p^2+\text{terms of weight at least six}.
$$
The lifted surface $Q=0$ has coordinates $(x,p)$ since $Q_y(0)=1$. The contact equation $dy=p\,dx$ induces the field $(Q_p,-Q_x-pQ_y)$ there with linearization
$$
 \begin{pmatrix}2&2\\-4&-3\end{pmatrix}.
$$
Its trace is $-1$ and determinant two, so the singularity is a nondegenerate focus of index $+1$, using exactly the convention of the book.

These checks are local to a compact neighborhood of the disk. Regularity and the unique nondegenerate lifted singularity persist under sufficiently small $C^4$ perturbation on that neighborhood. Indeed the regular oval continues as a unique normal graph in a fixed thin collar, with positive determinant on its inner side and throughout the remaining compact interior. Away from the focus the kernel stays transverse along the compact remainder of the oval. Near the focus the field depends continuously in $C^1$ on the perturbed function on a smaller chart, so the unique simple zero persists by the implicit function theorem and no others enter there. Thus any dense generic class in the smooth topology can meet this open family. No global genericity is claimed for the individual rational expression.
