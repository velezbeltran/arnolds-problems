[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate proof for a subsequence

## A collinear family of favorable vertices

For $N=2m+2$, $m=2^r$ or $14\cdot2^{r-1}$, $r\ge1$, I construct straight lines with exactly $m/2$ parallel pairs, otherwise simple, attaining

$$
\Delta=N(N-1)/6-1+m/2.
$$

This reaches the upper bound in [03-projective](03-projective.md) since $3\nmid m$. The construction applies to any even $m$ with the perfect seed specified below. The first missing step toward all sizes is to handle $3\mid m$, for which the seed cannot be perfect, as well as other seed sizes and $4\mid N$.

The input is Bartholdi, Blanc and Loisel, [Triangles in arrangements of lines and pseudo-lines](https://access.archive-ouverte.unige.ch/access/metadata/8c243162-2bbb-4c6f-a4db-ce49da802e9f/download), Proposition 3.1 and Remark 3.2, pp. 4–5, and the first seed in the proof of Theorem 1.3, pp. 8–9. I use their stated result for exactly their numerical parameters. The extra step is a new perturbation in the last round aligning opposite pairs so one can take their common transversal as the new infinity line. For comparison, Belev, Parpalak and Utkin, [Задача Арнольда](https://parpalak.com/download/arnold.pdf), §6.5, discuss a different construction at powers of two.

### Seed

Take a simple affine arrangement of $m+1$ lines with $(m^2-1)/3$ bounded triangular faces. Write the lines as $Y_0:y=0$ and $L_a:y=p_a(x-a)$, with $a=\tan(k\pi/m)$ for $0<|k|<m/2$ and two more intercepts $\pm h$, $0<h<1/(10m)$. Require $p_{-h}>0>p_h$. Every finite segment belongs to one bounded triangle by counting sides, since two bounded triangles cannot share a side. Indeed both would need the same other two lines at the ends and hence the same third vertex.

Start at $m=2$ with $p_{-h}=1$, $p_h=-1$, or at $m=14$ with the explicit 15 lines in the cited theorem for sufficiently small $h$. Choose $h$ small enough for the final target from the outset. To double the current index $q$ add the BBL lines

$$
y=\delta[(\sin\theta+e\cot(\theta/2))x+\cos\theta-1-e],
\quad\theta=(2i+1)\pi/q,\quad 0\le i<q,
$$

where $e=q^{-6}$ and $\delta=q^{-10}\min |p_a|$. BBL gives simplicity and $q^2$ more triangles, thus perfection. The additional intercepts $\tan(\theta/2)$ fill the required gaps exactly. The central slopes are unchanged. Iterate to reach $m$.

### Modified last doubling

Use $q=m$, write $s_i=\sin\theta_i$, $c_i=\cos\theta_i$, $\sigma_i=\operatorname{sgn}s_i$ and $Y=y/\delta$. Instead of the BBL lines take

$$
 M_i:\quad Y+1=(1+\lambda^2 c_i)[(s_i+\lambda\sigma_i)x+c_i]+\lambda^3x .
$$

Here choose positive $\lambda$ sufficiently small, then positive $\delta$ sufficiently small. These formulas specify real algebraic choices, for example use $\lambda=t$, $\delta=t^4$ for all small positive rational $t$. Projectivize, including the old infinity $W$ as an arrangement line. The new infinity is $H:Y+1=\lambda^3x$. Each $M_i,M_{i+m/2}$ pair meets on $H$ at abscissa $-c_i/(s_i+\lambda\sigma_i)$. These $m/2$ abscissae are distinct by their limits. No other pairs lie on $H$ for small parameters. Indeed the other lines meet it at infinity ($W$), $\lambda^{-3}$ ($Y_0$), and $a+O(\delta)$ ($L_a$). Each nonzero limiting pair abscissa is an old noncentral intercept but moves by order $\lambda$, and the possible zero one lies between the two central intercepts.

### Why the modified arrangement is still perfect before changing charts

Compare the oriented triple determinants of affine line equations, including $W$, to those of the BBL last round. Equal signs guarantee the same bounded triangles. For example they prescribe the slope order and order of intersections on every line, hence the triples with three finite empty sides.

First in the BBL last round decrease $\delta$ toward zero at fixed $e=m^{-6}$. No determinant changes sign. In scaled coordinates the moving old lines are $x=a+\delta Y/p_a$. To check this, intersections of an old line with $M_i$ have abscissae within $3/m^9$ of $a$, by BBL (6), a bound improving as $\delta$ decreases by the explicit intersection formula. Two old lines other than the central pair meet at absolute height $|y|>\min|p_a|/m$ by (5), hence away from all these intersections. The central pair meets above zero while each central intersection with an $M_i$ is below zero. No slope tie is possible with old lines. Intersections $M_i\cap M_j$ have abscissa zero, absolute abscissa $>m^5$, or distance between $3/m^8$ and $1/m^2$ from a noncentral intercept, by BBL cases 3a–c and (8). The zero intersections have negative height, thus miss the central lines by their slope signs. All other abscissae are separated from every $L_a\cap M_i$. The $Y_0$ intersections are fixed and distinct.

Now compare in the limit $\delta\to0$ where $L_a$ are vertical. Determinants involving only old lines, $W$ and $Y_0$ agree at every positive $\delta$. Those with two vertical limits and one new line are nonzero with fixed signs. Each new slope has sign $\sigma_i$ and the $Y_0$ intersections retain their original order relative to one another and the old intercepts. This handles triples with $Y_0$ or with $W$ except for ordering the new slopes.

For triples of new lines the corresponding dual points $(s_i,c_i)$ initially lie on a circle. Every absolute oriented area determinant is half the product of the three chord lengths, at least $(4/m)^3/2$. The BBL change translates the second coordinates equally and perturbs the first by less than $m e$, changing the determinant by at most $6me$. Thus the signs agree with those for the modified lines by continuity.

It remains to compare pairs of new lines at each $a$ and at infinity. The unperturbed difference at $x=a$ is
$$(s_i-s_j)a+c_i-c_j.$$
If the slopes are different its unique root is $x_*=\tan((\theta_i+\theta_j)/2)$, either zero or a noncentral intercept. BBL moves nonzero roots by less than $1/m^2$ without changing the slope difference sign by (7)–(8). The modified lines preserve strict comparisons for small $\lambda$ and keep zero roots exactly. If the slopes initially agree, the BBL root is beyond all old intercepts, and the order at zero is unchanged. Therefore we need compare only ties at $x_*$ or at infinity.

* Opposite signs of $s_i,s_j$ give different slopes. At nonzero $x_*$ the BBL correction to the difference has sign of $(\cot(\theta_i/2)-\cot(\theta_j/2))x_*$, exactly that of the leading modified correction $(\sigma_i-\sigma_j)x_*$. Zero is not an old intercept.
* Equal signs of $s_i,s_j$ permit assuming $\theta_i<\theta_j$ in the same half circle. For $\gamma=(\theta_i+\theta_j)/2$ compare the linear forms at $(x,z)=(\sin\gamma,\cos\gamma)$ in homogeneous coordinates. This treats infinity too. The common initial value of $s x+c z$ is $\cos((\theta_i-\theta_j)/2)>0$. The BBL difference has sign $\sin\gamma$ by strict decrease of cotangent. The modified difference has sign $c_i-c_j$, again the sign of $\sin\gamma$, since the first order shifts are identical and the common shifted value stays positive.

The smallest order of a nonzero comparison needed here is $\lambda^2$, so $\delta=\lambda^4$ suffices with fixed seed. This proves the desired preservation.

### Colors

Before changing charts the affine arrangement is perfect. At a vertex interior along one line (finite segments on both sides), the two bounded triangles there lie in opposite sectors, so that vertex is interior on both lines. Otherwise the vertex is extreme on both, with one bounded triangle and opposite it a wedge between rays. No line can enter this wedge without crossing a boundary ray because a pointed wedge contains no entire line. Hence the wedge becomes a triangle on adding $W$. These triangles and bounded triangles cover each edge exactly once, including the edges on $W$ since each ray is used once and two triangles cannot share a projective edge for $N>3$ (the same other two lines would have to meet on both sides along empty arcs). Thus all triangles have the same color, say black, by propagation across opposite sectors along the connected arrangement. Their number is $N(N-1)/3$, giving projective difference $N(N-1)/6-1$ by Euler.

At each pair on $H$ with nonzero limiting abscissa the two lines and corresponding $L_a$ bound a tiny triangle. Indeed in scaled coordinates its vertices coalesce at $(a,-1)$, where no other line passes in the limit. For a possible zero abscissa the same argument uses $L_h$ and sufficiently small $h$. More explicitly at $\lambda=\delta=0$ the two lines are $Y+1=\pm x$ with other new lines separated there, and the triangle to the right with base $x=h$ misses $x=-h$ and every other line for small $h$. In each case $H$ goes into this triangle since its slope is strictly between those of the two lines and their third side is nearly vertical. Both adjacent intervals of $H$ are black.

Each interval of $H$ splits a single projective face into two. Indeed the closure of a face lifts to opposite pointed polyhedral cones, each having a compact convex polygon section, so no face is cut twice. Counting interval ends, each singleton contributes one end of each color and each pair contributes two black ends. The affine difference therefore gains exactly $m/2$, as claimed.
