# [1970-6](../../../catalog/1970/1970-6.json) · Independent density check

29 December 2026 UTC. Read [19-infinite](../attempts/19-infinite.md)
at SHA-256 prefix `3cd67f30168a53b3` and
[19-density](../attempts/19-density.md) at `b41734b253868e00`.
I found no material gap in the off-stagnation assertion for smooth
global stationary streams on closed oriented Riemannian surfaces.

* The local distribution agrees across sections at fixed height.
  For transport over long segments normal flow is on each starting
  point separately for the same height interval. Injectivity at any
  fixed transported height and compactness of the segment allow finite
  overlap chains. There is no cumulative Euler-time derivative bound.
  The weighted term at radius $v/\delta$ costs at most constant times
  the squared amplitude because $v/\delta^2\le1$.
* The splitting near nonzero trace is valid in one nondegenerate
  direction. A nonperiodic orbit cannot revisit the finitely many
  boundary contacts of the selected rectangle. The terminal regular
  branch can be followed from a rational section. Countably many
  compact graph conditions and closed intervals of agreement cover
  the support. Baire applies in the relatively closed support within
  the open transverse interval. Equality before the designated endpoint
  is harmless up to the first $s$ cutoff.
* In the splitting chart $l/D^2\le s^{1/5}$, so third derivatives
  give the required control even on fixed multiples of the window.
  The squared gradient cost is $O(D)$ at bounded scaled profile and
  the weighted cost $O(D\sqrt s)$. The remaining zero-trace argument
  uses $v/\delta^2\le s^{7/20}$ for contraction.
* The planar Taylor counts incur $O(s^{-2/(m+1)})$ and $O(d^{-6/m})$
  squares. Removing common factors preserves all simple gradient zeros.
  The marked polynomial arcs and midpoint paths suffice even if
  critical components of the original stream have positive area.
* The shrinking local dual norms follow from extension in the
  unweighted product $L^2$ after embedding, regardless of integrability
  of the weight. For the mirror application the odd norm of the
  rotation derivatives vanishes to first order in distance to the
  mirror in the sense of an upper bound. Hence the derivative of the
  collar cutoff times the function costs vanishing Dirichlet energy.
  The separate argument excluding nonzero trace at an accumulation
  point uses smoothness, reflection and the local bounded-potential
  cylinder estimate of [19-mirror](../attempts/19-mirror.md).

For the torus consequence [17-essential](../attempts/17-essential.md)
also uses finiteness to exclude an identically zero translation
derivative. Zero capacity suffices since the translation orbit through
a critical point would contain a nontrivial arc, which has positive
capacity by the local trace inequality. The spherical variance extension
uses that critical values are null and the capacity-zero set itself is
area-null. I have not re-audited the general fixed-start index theorem
or external literature here.
