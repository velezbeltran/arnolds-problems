# [1970-6](../../../catalog/1970/1970-6.json) · Removing every critical-level obstruction away from stagnation

Candidate proof, extending [19-infinite](19-infinite.md). On any smooth closed oriented surface let \(X=J\nabla H\) be smooth and steady, \(Z=\{X=0\}\), \(L=X\cdot\nabla\). Write \(v=|X|\), \(\zeta=\Delta H\), so \(L\zeta=0\). Let \(w\) be any measurable weight with
\(1\le w\le C(1+1/v)\) off \(Z\), taking \(w=1\) on \(Z\). Write
\[
       \|u\|_*^2=\int |\nabla u|^2+w|u|^2\,dA .
\]

**Claim.** If a continuous functional \(T\) in this norm annihilates \(LC^\infty\) and vanishes on tests in all open annuli of regular orbit circles, then \(T=0\) on smooth tests supported off \(Z\). Consequently every smooth test supported off \(Z\) lies in the weighted closure of \(LC^\infty\) plus the smooth first integrals of finite weighted norm. Indeed a smooth test in a small annulus splits into its time average and a smooth time primitive of the remainder.

The critical set can have positive area or be infinitely degenerate. The conclusion concerns tests off this set. An arbitrary \(H^{-1}\) functional supported on \(Z\) need not vanish there. No quantitative inverse and no analogue at nonzero temporal frequency is asserted.

## Two smoothness counts

In a compact coordinate patch the critical values of a smooth scalar function of one or two variables meet \(O_\alpha(s^{-\alpha})\) grid intervals of length \(s\), for every \(\alpha>0\). The number of critical points with smallest Hessian singular value at least \(d\) is \(O_\alpha(d^{-\alpha})\). The bounds are for small positive \(s,d\), with constants depending on the fixed smooth function on a larger patch.

The one-dimensional proof is the repeated Rolle argument of 19-infinite. Here are details in dimension two. Subdivide into squares of side \(r\) and use on each a Taylor polynomial \(P\) of fixed degree \(m\) with errors \(O_m(r^{m+1-j})\) through derivative orders \(j=0,1,2\). For the first count take \(r=s^{1/(m+1)}\). All critical points in that square lie in the box-constrained polynomial set \(|P_x|,|P_y|\le C_m r^m\). This is a union of boundedly many pieces each having connecting paths inside the set of length \(O_m(r)\). Thus within each piece \(P\) varies by \(O_m(s)\), and the same holds for the original critical values. Taking \(m\) large gives the estimate.

For the elementary piece bound include the four sides of the square and factor the nonconstant boundary polynomials over the reals, ignoring repetitions. Mark the vertical lines from vertical factors and those through intersections of distinct factors, singular points and horizontal or vertical tangencies of every nonstraight factor. There are boundedly many by polynomial degree and Bézout, since an irreducible nonstraight factor with real arcs has no common factor with a nonzero lower-degree partial derivative. More explicitly one can factor over the complex numbers first, treating points common to a nonreal factor and its distinct conjugate as isolated exceptional points. Ignore constant equations, retaining the corresponding truth values. On the intervening open strips the real arcs in the square are disjoint monotone graphs or straight graphs, by implicit continuation and the marked boundary crossings. Each has length at most \(2r\). The same length bound up to a fixed factor holds for the midpoint graph between consecutive arcs. Between two consecutive graphs connect points by vertical segments and this midpoint graph. The graphs themselves and the marked vertical lines subdivided at polynomial roots supply the remaining pieces. Signs are fixed on each piece.

For the second count take \(r=d^{3/m}\) with \(m>6\). The gradient of \(P\) has a simple zero within \(O_m(d^2)\) of each indicated critical point in the square. Indeed its residual is \(O_m(d^3)\), its linearization there is invertible with inverse norm \(O(1/d)\), and the second derivatives of the gradient are uniformly bounded on the slightly enlarged square. The contraction obtained by subtracting the inverse linearization times the gradient maps the ball of radius a sufficiently large constant times \(d^2\) into itself. The original critical points are separated by \(\gtrsim d\) by Taylor expansion. Thus these zeros are distinct. There are at most \((m-1)^2\) simple zeros by Bézout, removing any common polynomial factor first, since a common factor vanishing at a zero rules out simplicity. Summing over squares proves the second count. Metric and coordinate Hessians are comparable at critical points on compact charts.

## Local representation

In a flow box with height \(h\) and time \(t\), \(T\) is a distribution \(b\) on height applied to the time integral of a test, by the compact primitive for zero-integral tests. Along any finite regular segment these distributions agree on a small common height interval by flow-box overlaps. Every orbit in support is nonclosed and accumulates at \(Z\), as in 19-infinite. The local dual norms on balls of radii tending to zero tend to zero uniformly on the surface. Indeed the weighted space embeds isometrically as \(u\mapsto(\nabla u,\sqrt w\,u)\) in a product of \(L^2\) spaces. Extend \(T\) to that product and use absolute continuity of the squared integral of its representing vector.

For a global stream the possible support heights lie in the critical values, so the first count applies.

## Nonzero vorticity at the limiting critical set

If there is support with \(\zeta\ne0\), work first on an open height interval in an initial box where this remains true. Every orbit in support accumulates at a critical point with nonzero Hessian. Such points admit countably many local splitting charts
\[
                    \pm H=g(x)+y^2
\]
covering them, by solving for a critical point in the nondegenerate transverse direction, Taylor expansion and absorption of the smooth positive quadratic factor. Change the sign of height locally as necessary. At an accumulation point \(p=(z,0)\) the orbit has a branch approaching it in one of the forms
\[
    y=\pm\sqrt{h-g(x)},\qquad x_0\le x<z,\qquad
    g(x)<h,\quad g(z)=h,\quad g'(z)=0 ,
\]
allowing reversal of \(x\). To see this, take a smaller rectangle about \(p\) with the height \(h\) absent on the horizontal sides. The regular level branches reaching a vertical side are finite in number. A component confined to the rectangle without reaching its boundary is the whole regular orbit if met, and projects onto a single interval where \(g<h\), possibly with regular turns at its endpoints. Thus accumulation at \(p\) requires a branch of the indicated type. The initial section \(x_0\) can be taken rational in the chosen coordinates.

Pass to a smaller open interval meeting support so that one fixed regular section in such a chart carries the same distribution, with the following property for **every** support height there:
\[
    g(x)\le h\quad(x_0\le x\le z),\quad
    g(z)=h,\quad g'(z)=0,\quad h-g(x_0)\ge c>0. \tag{3}
\]
Here \(z\) may vary in a fixed compact subinterval of the chart. Indeed for each point of support the finite continuation from the initial section to this new one identifies the distributions on an open interval. Take countably many rational closed subintervals contained in such intervals of agreement, fixing the chart, rational section, branch sign and a compact rational rectangle inside which the displayed arc lies. The condition that there exists \(z\) with (3) and the entire nonnegative square-root graph in this rectangle is closed by compactness; take rational \(c>0\). These countably many closed sets cover the support. Baire on the relatively closed support in the original open interval gives the desired smaller interval. Equality at earlier points in (3) causes no problem. We need the graph only up to the first height cutoff.

Fix a support height \(h_0\) and small \(s>0\). Let \(a\) be the first point after \(x_0\) with \(h_0-g(a)=s\). Put
\[
        D=\max(s^{1/10},\sqrt{|g''(a)|}),\qquad l=\sqrt{s}/D.
\]
We have \(0\le g'(a)\lesssim D\sqrt{s}\). Indeed on \(|x-a|\le l\) the second derivative is \(O(D^2)\) by \(l/D^2=o(1)\) and bounded third derivatives. If \(z-a\le l\) use \(g'(z)=0\); otherwise use \(g(a+l)\le h_0\) in Taylor's formula. Thus on \(|x-a|\le c_1 l\), for sufficiently small fixed \(c_1\), \(h_0-g(x)\) is comparable to \(s\). The same holds there for heights \(|h-h_0|<c_2s\) with small fixed \(c_2\). Such heights reach this window on the same branch from \(x_0\), since \(h_0-g\ge s\) up to \(a\). All constants are uniform after restriction to the preceding compact rectangles and to a compact height subinterval.

For a smooth test \(\beta\) supported in this height window,
\[
     |b(\beta)|\lesssim \sqrt D\,
     (\|\beta\|_\infty+s\|\beta'\|_\infty)\,\|T\|_{\rm window}. \tag{4}
\]
In fact the positive time density in the \(x\)-coordinate is \(B(x,y)/(2|y|)\) with \(B\) the smooth positive area density in this chart. Use as a physical test \(\beta(h)(2|y|/B)\) times an \(x\)-bump of integral one on scale \(c_1 l\), on the selected branch only. It extends smoothly by zero. Its time integral is exactly \(\beta\). Writing \(A=\|\beta\|_\infty+s\|\beta'\|_\infty\), its size is \(O(DA)\), its gradient \(O(DA/\sqrt{s})\) by \(|g'|\lesssim D\sqrt s\) and bounded \(D\), and its support area \(O(s/D)\). Since \(v\gtrsim\sqrt s\) there, these give (4). The window is contained in a ball of radius \(O(l+\sqrt{s})=o(1)\).

Use a smooth partition on the height grid of mesh a small fixed multiple of \(s\). Each piece meeting support can be estimated with (4) at a support point of the piece. For a fixed smooth test \(A\) is uniformly bounded after partition. By the first smoothness count the total from \(D=s^{1/10}\) tends to zero. Otherwise there is a zero \(p\) of \(g'\) within \(O(l)\) of \(a\): the second derivative is comparable in magnitude to \(D^2\) and has constant sign on any fixed multiple of \(l\) for small \(s\). Hence \(|g''(p)|\asymp D^2\) and \(|g(p)-h_0|\lesssim s\). Each such \(p\) accounts for only boundedly many grid pieces. The sum of \(\sqrt D\) over the remaining pieces is therefore uniformly bounded by the second count in one dimension, since \(\sum_p |g''(p)|^{1/4}<\infty\) over the nondegenerate critical points of \(g\). The shrinking local dual norms now show \(b=0\) in the selected interval, a contradiction.

## Remaining zero-vorticity levels

We now have \(\zeta=0\) along every trajectory in support. Apply the controlled transport proof of [19-infinite](19-infinite.md), (2), on any compact transverse subinterval of the initial box. Its proof uses only the regular segment, smooth Hessian bounds, and \(w\lesssim1+1/v\). Explicitly, follow a support orbit to the first point at which
\[
           \sigma=v^2/\delta=s,\qquad \delta=d+\sqrt v,\quad
           d=\|\nabla^2H\|.
\]
On the preceding segment normal flow by \(\nabla H/v^2\) transports a common height interval of width \(cs\) since the gradient stays comparable within a ball of radius a small constant times \(v/\delta\) around each point. At the last point a normalized time bump with height profile \(\beta\) costs \(O(\delta(\|\beta\|_\infty+s\|\beta'\|_\infty))\) in weighted norm and is supported in a ball of radius \(O(\sqrt v)\). These radii tend uniformly to zero since \(v^2=s\delta\).

Again partition in height. The sum of costs for \(\delta\le s^{1/10}\) tends to zero by the first count. Otherwise \(v/\delta^2\le s^{7/20}\) and the trace-free Hessian has two absolute eigenvalues \(d\asymp\delta\). The contraction argument in 19-infinite gives a nondegenerate critical point \(p\) within \(O(v/d)\), with both absolute eigenvalues comparable to \(\delta\) and \(|H(p)-h_0|\lesssim s\). Thus each such point accounts for boundedly many pieces, and the sum of \(\delta\) is uniformly bounded by the second count in two dimensions. The uniform decay of the local dual norms proves vanishing in the initial box. This completes the proof.

## Consequences and scope

The proof treats an arbitrary smooth steady stream. For the sphere, if \(Z\) has zero \(H^1\) capacity, the unweighted closure is all of \(H^1\), by cutoff. Thus the nonpositive vorticity-derivative criterion in [19-sphere-variance](19-sphere-variance.md) extends from finite \(Z\) to arbitrary such \(Z\), including countably many points. More generally all the rotation-variance tests there with \(q_+\in L^p,\ p>1\) still apply with this capacity hypothesis. For a flat torus the same extension applies to the essential-circle criterion of [17-essential](17-essential.md), with one detail beyond unweighted density. The nonzero translation derivative in §1 there follows because a translation symmetry through a critical point would place an embedded arc in the critical set, of positive capacity by the local trace inequality. Countable sets have zero capacity here by logarithmic cutoffs on individual points with summable \(H^1\) costs, taking a finite subcover for compact sets.

Even with positive capacity, if one rotation stream \(f=b\cdot x\) on the sphere is constant on \(Z\) and \(Lf\ne0\), the slow test works when \(q\le0\). Indeed approximate \(f\) minus that constant by smooth functions supported away from \(Z\) in \(H^1\). The error from differentiating a cutoff at distance \(\epsilon\) is bounded by a constant on the shrinking collar since \(f\) is Lipschitz, and the derivative of \(f\) vanishes almost everywhere on its constant set. Lipschitz distance cutoffs followed by smoothing off \(Z\) suffice. The unweighted density then gives smooth \(z,b_0\) with \(Lb_0=0\) and \(f+b_0-Lz\) arbitrarily small in \(H^1\). Apply §3 of 17-essential with \(Lf\) the rotation derivative and \(\Delta Lf=Mf\). The latter identity still holds after adding \(b_0\): \(Mb_0=0\) on the regular set by collinearity, and on stagnant interiors since \(\zeta=0\) there, hence globally by continuity. If \(Lf=0\) for a nonzero axis \(b\) the flow is zonal and the independent zonal proof applies for nonconstant streams.

The unrestricted spherical zero-momentum question is still unresolved. This note does not establish that an arbitrary sign-changing \(q\) gives a negative test. It isolates the spatial approximation issue for test outputs supported away from stagnation even when the critical values are not discrete.

*29 December 2026.*
