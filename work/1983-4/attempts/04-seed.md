[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate proof of grid-compatible seeds

## A circle perturbation of the cubic

Use the notation of [01-angular-grid](01-angular-grid.md), with $f(q)=1+\lfloor q(q-3)/6\rfloor$. For even $m\ge4$, the seed
$$
 F_m=y\prod_{a\in A_m}(x-a-b_a y)
$$
in the [team paper](../paper.tex) can be chosen to have signed excess $\omega f(m+1)$ for every sufficiently small $h>0$, where $\omega=(-1)^{m/2}$. This concerns ordinary real straight lines.

Indeed, let $i=0,\ldots,m$, $t_i=i\pi/m$, and take rows
$$
 (\cos t_i,\sin t_i,-\sin(3t_i-\pi/m)-\delta).
$$
First fix sufficiently small $\delta>0$. For $i<j<k$ the determinant at $\delta=0$ is
$$
 4\sin(t_j-t_i)\sin(t_k-t_i)\sin(t_k-t_j)
 \sin((i+j+k-1)\pi/m).
$$
This follows from the usual angular identity by rotating every normal through $-\pi/(3m)$, preserving determinants. The coefficient of $\delta$ is strictly negative, since the three ordered normals on the unit circle form a positively oriented triangle, including when both endpoints occur. Write $s=i+j+k$. A zero from the last sine occurs only for $s=m+1,2m+1$, and a zero from the first three sines requires $i=0,k=m$, hence $m+1\le s\le2m-1$. Thus the determinant is negative exactly for $m+1\le s\le2m+1$. These are precisely the ordered triple signs in the angular construction at $q=m+1$ and $0<\varepsilon<1/3$.

Now tilt just the two endpoint normals inward to angles $\arctan h$ and $\pi-\arctan h$, keeping the offsets fixed. For small $h>0$ all triple signs persist, all ordered pair minors of the normals become positive and all second coefficients are positive. The vertical sweep in the angular argument therefore gives the same signed count $f(m+1)$.

In homogeneous coordinates substitute $(x,-z,y)$ into these rows. Translate in the $z$ coordinate to make the row of index $m/2$ a multiple of $z$, then normalize the other rows to have $x$ coefficient one. Their $z$ coefficients are exactly $-a$ with $a\in A_m$. Adjoin $y=0$ and take $z=0$ as infinity. This is a change of chart on the same complement, since $y=0$ was the previous infinity line and the product of all $m+2$ factors has even degree. Thus $|S(F_m)|=f(m+1)$. The $b_a$ are distinct by simplicity, including triples with $z=0$, and a shear $x\mapsto x+cy$ makes them nonzero without changing abscissas on $y=0$. Negating all $b_a$ reverses $S(F_m)$ by the substitution $y\mapsto-y$, so the required orientation exists.

Applying the aligned step of the team paper once gives, for $n=2m+2$,
$$
 M(n)\ge m(m+2)/2+f(m+1)=n^2/6-n/4+O(1).
$$
Each preliminary regular doubling from index $m$ to $2m$ preserves the additive shortfall from $(m+2)(m+1)/6-1$, with the arbitrary choice of a sufficiently small $h$ made at the beginning. The same seed without doubling gives an odd affine bound of $f(m+1)$, weaker than using a projective angular example with one more line.

## Priority and status

[Füredi and Palásti](https://doi.org/10.1090/S0002-9939-1984-0760946-2), Proc. AMS **92** (1984) pp. 561–566, §2 Example 1 and §7 Property 5, give a closely related angular arrangement and its actual black count $(q^2+e)/3$, with $e=0$ if $3\mid q$ and $e=2$ otherwise. Their affine imbalance is $f(q)-2$ if $3\mid q$ and $f(q)$ otherwise. Their half-step angular shift differs from the smaller shift in the above proof. The [2012 report](https://parpalak.com/download/arnold.pdf), abstract, already attributes a linear-error asymptotic to Chekanov. The point here is the precise compatibility with the prescribed tangent grid. Independent scrutiny of the combined argument and priority remains appropriate. This construction does not prove optimality.

## A balanced construction when $4\mid n$

Let $n=2q$ with $q\ge4$ even. Start with the $q$ lines of the angular construction, with generic infinity. In the old projective plane let that infinity become $y=0$ and rotate the normals in the old affine chart $y=1$ so that the $q$ lines meet $y=0$ at
$$
 [\sin(k\pi/q):0:\cos(k\pi/q)],\qquad k=0,\dots,q-1.
$$
By translation in the old chart, the line with $k=q/2$ can be made $z=0$. Now take $z=1$ and write the $q-1$ remaining lines as
$$
 L_k=x-a_k-b_k y,\qquad a_k=\tan(k\pi/q).
$$
If needed, translate in the old chart parallel to the line $z=0$ to ensure each $b_k\ne0$. Simplicity including $z=0$ ensures they are distinct. The signed excess for this product of $q-1$ factors has magnitude $f(q)$ since the original projective excess is unchanged when an input line becomes infinity. Denote its sign by $\tau$.

Set $y=\rho Y$, $\theta_i=2\pi i/q+\alpha$ and add the $q$ lines
$$
 Y=M_i(x)=x\sin\theta_i+\cos\theta_i,\qquad 0\le i<q.
$$
Here $0<|\alpha|<\pi/q$, with sign chosen below, and $\rho>0$ is sufficiently small after fixing $\alpha$. Put $A(x)=\prod_{k\ne q/2}(x-a_k)$. Since $A$ and $\operatorname{Im}(1+ix)^q$ have the same $q-1$ distinct roots and degree, for a fixed $c\ne0$ we have
$$
 A(\tan u)=c\sin(qu)/\cos^q u.
$$

For $i<j$, put $u=(\theta_i+\theta_j)/2$. The two new lines cross at $x=\tan u$, $Y=\cos((\theta_i-\theta_j)/2)/\cos u$. The cosine in the denominator never vanishes and $A(x)$ has sign $(-1)^{i+j}\operatorname{sgn}(c\sin(q\alpha))$ there. Thus all pair abscissas avoid the old limiting lines. At that crossing
$$
 Y-M_\ell(x)=2\sin((\theta_\ell-\theta_i)/2)\sin((\theta_\ell-\theta_j)/2)/\cos u.
$$
Hence no three new lines concur and the remaining new factors have sign $(-1)^{j-i-1}$. All old pair crossings are away from $y=0$, hence escape to unbounded height as $\rho\to0$. This also proves simplicity for small $\rho$, since the new slopes are finite and distinct and all mixed crossings have bounded height.

In the vertical sweep of the $2q-1$ lines, the old crossings retain their contribution because all $q$ new factors have the same sign at each such crossing. Along each old line the $q$ mixed crossings contribute alternating signs, as the remaining new factors change product sign at each consecutive step and the other old factors keep their signs. They cancel. Each new pair contributes $\operatorname{sgn}(c\sin(q\alpha))$ by the preceding two signs and the minus in the sweep formula. Choose $\alpha$ so this is $\tau$. Thus after reinstating $z=0$ we have projective excess of magnitude $f(q)+\binom q2$.

Use $Y=0$ as final infinity. Every pair $i,i+q/2$ of new lines meets it at one double hit, all other hits including that with $z=0$ are simple. The sign of the product of the new factors away from the hits on $Y=0$ is $(-1)^{q/2}$ by antipodality. At the double hit the old factors have sign $(-1)^{i+i+q/2}\tau$, so both adjacent intervals have sign $\tau$. Hence the affine gain equals $q/2$. We obtain
$$
 M(2q)\ge q^2/2+f(q).
$$
For odd $q\ge5$, the earlier construction with $m=q-1$ gives $(q^2-1)/2+f(q)$. Together these give
$$
 M(2q)\ge\lfloor q^2/2\rfloor+1+\lfloor q(q-3)/6\rfloor
 = (2q)^2/6-(2q)/4+O(1).
$$
No assertion of sharpness is intended. The argument uses only the signed counts and the doubling step, without the optimality of any seed.

## Transfer of the regular step to one balanced step

Let $p\ge2$ be even, $q=2p+2$, and suppose a suitable orientation at index $p$ has signed count $(-1)^{p/2} B$, $B\ge0$. Assume that the seed can be chosen for arbitrarily small $h$. Then
$$
 M(2q)\ge q^2/2 + B + p(p+1)/2 .
$$
In particular the improvement over $q^2/2+f(q)$ can grow linearly in $q$ for these residues. When $4\mid p$ we can take $B=f(p/2+1)+(p/2)(p/2+1)/2$ by one preliminary regular step if $p/2\ge4$, improving by $p/3+O(1)$.

To see this, apply a regular step of the team paper, obtaining a projective arrangement of $q$ lines and absolute excess $B+p(p+1)/2$. Along the distinguished axis, using $x=\tan t$ modulo $\pi$, the other hits are at $k\pi/(2p)$ for $1\le k\le2p-1$ including the infinity line, together with $\pm\arctan h$. Take $\arctan h<\pi/q$, choose
$$
 0<\gamma<\min(\arctan h,\pi/q-\arctan h,\pi/(p q)),
$$
and replace the axis as a reference transversal by a very slightly tilted line through the axis point with $t=\pi/2+2\gamma$. Parametrize this transversal by the same abscissa $x$. Its $q$ hits with the arrangement now **strictly interlace** the columns $\gamma+j\pi/q$. Indeed before tilting the $k$th grid angle exceeds $k\pi/q$ by $k\pi/(p q)$. For $1\le k\le p$ it lies in the gap after column $k$, and for $p<k<2p$ after column $k+1$. The two near-zero hits occupy gaps $q-1$ and $0$, while the axis itself hits in gap $p+1$. All inequalities are strict and persist after tilting. The transversal becomes the reference $y=0$ in the balanced proof, keeping $z=0$ as the old infinity. A shear parallel to $y=0$ ensures all old $b_k$ are nonzero.

Only the signs of $A$ at the columns matter in that proof. With one root per gap including the old infinity root, the signs of $A(\tan(\gamma+j\pi/q))$ alternate, since the finite product has odd degree and changes sign also across infinity. Taking $\alpha=\gamma$ or $\gamma+\pi/q$ gives the same set of columns but reverses which parity of $i+j$ belongs to a given column, so we can realize either desired sign. All other arguments still apply. This only proves one balanced step from this seed, because a further step would need a new interlacing verification.

## A stronger seed for twice an odd index

For odd $p\ge3$ there is a seed at index $2p$ with
$$
 |S(F_{2p})|=f(p+1)+p(p+1)/2.
$$
This is also true for even $p\ge4$ by the regular step applied to the first construction. Thus $M(4p+2)\ge (2p)(2p+2)/2+f(p+1)+p(p+1)/2=(4p+2)^2/6-(4p+2)/12+O(1)$ for all $p\ge3$. Taking the corresponding projective arrangement with one input line as infinity gives $M(4p+1)\ge(4p+1)^2/6+O(1)$, by omitting the final gain of $p$ in the change of chart.

### The desired grid

In the projective model the goal is $2p+2$ lines, one of which is a distinguished line $W$. The other $2p+1$ must meet $W$ at angular parameters
$$
 t=\pm\arctan h,\qquad k\pi/(2p)\quad(1\le k\le2p-1)
$$
modulo $\pi$, where $x=\tan t$ on $W$. Indeed the hit with $t=\pi/2$ then supplies the infinity line of $F_{2p}$. A choice of homogeneous coordinates on $W$ extends to the plane, taking that line to infinity by choosing the third coordinate off $W$ suitably. Simplicity supplies distinct slope parameters, and a shear makes them nonzero. As before reflection gives either sign.

Call the $p+1$ lines with the two exceptional hits and the even indices $A$. Use the construction with the constant offset above at index $p$, stopping **before** adjoining the old infinity. That determinant and sweep argument did not require even $p$. Thus the $p+1$ lines are simple with projective excess $f(p+1)$, because $p+1$ is even and the old infinity has only simple hits. Their hits on this former infinity $W$ have exactly the prescribed parameters (using a projective parameter change to convert normals to points).

Take the $A$ line at $t_0=\arctan h$ as temporary infinity and $W$ as the axis $Y=0$. Choose an abscissa on it
$$
 x=-\cot(t-t_0).
$$
The $p$ remaining $A$ lines may be written $x-a_k-\rho b_k Y$, with $b_k$ distinct and nonzero by simplicity and a shear. The positive scale $\rho$ will be chosen last.
The normalized old sign is positive. In the original angular coordinates, parametrize $W$ by $(\sin t,-\cos t,0)$. The vector
$$
 (\sin t,-\cos t,0)/\sin(t-t_0)
 =(\cos t_0,\sin t_0,0)+x(-\sin t_0,\cos t_0,0)
$$
has value one under the old row at $t_0$, and the coefficient of $x$ under every remaining row at $t_i$ is $\sin(t_i-t_0)>0$. Extending this chart, normalization divides by positive constants. Thus the signed affine excess of the $p$ old rows is $+f(p+1)$.

As $h\downarrow0$ the finite $a_k$ tend to $-\cot(k\pi/p)$ for $1\le k<p$, with one extra $a_p=\cot(2t_0)\to+\infty$. The $p$ odd-index hits are
$$
 x_i=-\cot((i-1/2)\pi/p-t_0),\qquad 1\le i\le p.
$$
They lie in increasing order in the gaps after $i-1$ old hits.

### New lines and signs

Take $W$ together with the $p$ graphs
$$
 Y=(x-x_i)/d_i,\qquad d_i=1+x_i^2+\varepsilon.
$$
Choose $\varepsilon>0$ small before $h$. For $i<j$ the crossing is at
$$
 x_{ij}=\frac{x_i x_j-1-\varepsilon}{x_i+x_j}.
$$
At $h=0$, $\varepsilon=0$ and $s=i+j\ne p+1$, this equals $-\cot((s-1)\pi/p)$. The sign of $x_i+x_j$ is that of $s-(p+1)$. Hence for $s<p+1$ the $\varepsilon$ term moves the crossing to the right of old hit $s-1$, and for $s>p+1$ to the left of hit $s-p-1$. These are strict for small fixed $\varepsilon$ followed by small $h$. When $s=p+1$, for $h>0$ small we have $x_i+x_j<0$ and the unperturbed value at $\varepsilon=0$ is exactly $\cot(2t_0)=a_p$, by cotangent addition. Hence the crossing is strictly to the right of $a_p$. In all cases it lies in the gap after $s-1\pmod{p+1}$ old hits, taking representatives $0,\ldots,p$. This also shows that the new slopes are distinct for small $h$.

At a crossing of two graphs with ordinate $Y$ the polynomial
$$
 Y(1+t^2+\varepsilon)+t-x=Y(t-x_i)(t-x_j)
$$
computes, upon evaluation at $t=x_\ell$, the remaining graph factors times their positive denominators. Thus there are no triple crossings and, including the axis $Y$, the product of the other new factors has sign $(-1)^{j-i-1}$ since $p-1$ is even. At the crossing with the axis of graph $i$ the remaining new factors have sign $(-1)^{i-1}$. For small $\rho$ the old product has sign $(-1)^{p-g}$ at a new crossing in gap $g$. The sweep minus sign therefore gives $+1$ at every new crossing.

All old pair crossings escape to unbounded height as $\rho\to0$, whereas the new crossings stay away from the limiting vertical lines. Hence the combined arrangement is simple for small $\rho$. The $p+1$ mixed contributions per old line cancel by alternation, and old pair contributions are unchanged, exactly as in the balanced proof. This proves the claimed formula after changing charts. The parameters are chosen in the order $\varepsilon,h$, the old angular offsets as needed for that $h$, and finally $\rho$. Equivalently the old angular constant offset can be fixed before $h$.
