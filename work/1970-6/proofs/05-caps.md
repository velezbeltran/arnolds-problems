# 1970-6 · Independent hostile review of the stagnant cap extension

29 December 2026 UTC. I read all 934 lines of `caps.tex`, SHA-256
`e2d4cba52579399f954b6bc5bd062e5af68af76bff0f43cbc159c583fdea7579`.
**No material obstruction found** for smooth steady fields on closed
oriented surfaces with smooth cap interfaces. The final construction
needs a minor metric specification noted below. I treated the cited
foundational theorems as inputs. This is an internal audit and
establishes no priority or general classification.

## Index and cap signs

* Subtracting the pressure action gives both minus signs in the index.
  I checked the smooth Jacobi evolution, differential normalization and
  Fredholm hypothesis for $s>2$ on closed surfaces against [Ebin,
  Misiołek and Preston, Theorem 1 and (2.3)–(2.5)](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf).
  Dense inclusion induces onto between finite-dimensional cokernels.
  Index zero and opposite nesting of the kernels then force smooth
  kernels. Inverse Jacobi evolution on intervals missing conjugate
  times is used only at the strong Sobolev level. Wronskian pairing
  requires only the weak inner product. Zero extension of a vanishing
  field is temporally $H^1$ and polarization indeed forces zero
  derivative jump. The real envelope cross term integrates to zero.
  Translating its negative real or imaginary test gives bounded gaps
  per field without any uniformity in profiles.
* For $w=\omega-m\Omega$ the cross term of the norm with area
  density is $4mw\Omega\Re(f'\bar f)$. Extracting the bulk square
  leaves $2(\omega^2-m^2\Omega^2)\Re(f'\bar f)$ and the Hessian
  gives the missing $-2m^2\Omega\Omega'|f|^2$. At $m=0$ the
  included boundary difference restores $\omega^2\int r|f'|^2$.
  Cap constants may be adjusted independently. With positive
  frequency and nonnegative speed the unweighted negative-mode
  energy pays $k(|a_{-k}|^2-|b_{-k}|^2)$ as needed. A matched inner
  cap pays the entire inner charge with either sign.
* Absorbing a stationary collar preserves matching by uniqueness of
  Laurent coefficients. The converse uses continuous holomorphic
  gluing across a smooth curve by Morera. On the auxiliary sphere
  the cutoff Laplacian has zero total flux. Its Poisson correction
  leaves a single holomorphic pole and a smooth closed antiholomorphic
  differential, zero by exactness and compactness. Degree one gives
  a coordinate, so vanishing of all tail coefficients would imply
  matching. The conjugate expansion gives exactly the stated strict
  deficit. After finite truncation either sign of the record
  frequencies works upon reversal. The opposite crossing exists for
  sufficiently small frequencies and the negative first order costs
  nothing outside its transition. Even nontangent or multiple
  crossings admit the $O(\epsilon)$ cost by bounded first derivative
  at fixed frequency. Cap smoothing uses only bounded gradients.

## Trace operators and width quantifiers

Dirichlet equivalence with lower constant $c>0$ gives
$(1+c)\|v\|^2\le(1-c)\|u\|^2$ for holomorphic traces.
The split is closed and signed orthogonality proves that the
positive range is onto. On $(A^*w,w)$ antiholomorphic energy
equals $\langle(I-AA^*)w,w\rangle$, verifying the trace identity.
At negative order the minimum radial energy has diagonal
$(1+D_k^2)/(1-D_k^2)$ and off-diagonal $-2D_k/(1-D_k^2)$.
The reversed outer orientation makes this the pair $(v,x)$.
This leaves precisely $+P$ on $u$ and $-P$ on $y$. The three
innovation variables are free recursively and the covariance
terms telescope. Setting them zero and $u=e_1$ forces preservation
of the first line. Compressing the output then removes the first
input column too, so the compressed covariance is $I-K_0K_0^*$.
Since $P^{-1}-I/2=Q^{-1}/2$ on the complement, the operator test
follows including the equality case $R=\sqrt3$.

A negative relaxed trial can be truncated in the original traces.
Two end bumps realize it to arbitrary accuracy, shrinking transitions
after selecting bump widths and only then adding the positive flat
background. This proves failure for some positive speed. The
two trace examples indeed give off-axis and diagonal images
respectively.

For the thin conclusion the boundary argument traverses once,
strictly increasingly. The limiting radial filling has zero area by
uniform convergence into finitely many rays. Thus the outer
coefficient $R^2(1+E+\sum |c_n|^2)$ falls below two by taking $N$
large then $d$ near one. The inner contribution divided by $c^2$
is minus two. Both caps and the truncation may be fixed independently
of the strictly positive profile. First and last positive-order
crossings tend to the ends for each such profile separately.

For the broad conclusion the fractions $p,s$ are common to all
orders at each frequency, essential for nondiagonal cap energies.
The plateau length exceeds $.30$ even at equality. I obtained the
following checks.

* First-order weighted Cauchy uses $e^{-t}f$ and the final value.
  The positive case includes $a=17/20$ in the weighted comparison.
  Negative-order plateau bounds at $1/2,3/4,17/20$ are
  $5993/11250,30823/61250,846463/1711250$, strictly below
  $8/15,200/391,1/2$. Above two the shortened end lengths give
  $a\Omega\ge\sqrt a$ in the middle. The scaled error
  $1/[4(1+\sqrt2)^2]+.0216$ is below $.1$ at two and decreases.
* For higher negative orders the determinant after subtracting
  $n|A|^2$ is $\alpha^2 n^2-\alpha n^2\coth(nl)+e(n-e)$,
  positive by $e\le\alpha$ and $\alpha(1-1/n^2)\ge3$.
  For positive orders the short outer interval uses
  $a\le2e^{64y}$, giving $na\Omega\le.01$. The free left
  condition is $f'=f$. Before weighting, the coefficient is at
  least $(n^2-1)h/[1+(n+1)h]\ge n(n-1)h/(1+nh)$.
  The small-order comparison is bounded below by
  $2\sqrt{.29792}-.07448>1$. The large-order lower bound exceeds
  one at 18 and increases. No parameter endpoint was lost.

## Global curvature criterion

I checked the extrinsic signs against [Khesin, Lenells, Misiołek
and Preston, (5.2)](https://arxiv.org/pdf/1109.1816#page=16).
Pairing the normal acceleration with $\nabla_Y Y$ gives the
positive Hessian integral by parts. The other projection is
minimized by adding a solenoidal field. Differentiating the local
test along $X$ costs no frequency factor since $XH=0$. Also
$\nabla^2P(X,X)=|\nabla P|^2-(Xv)^2-vX^2v$. The speed is thus
convex on complete regular trajectories, hence constant there.

I treated the component argument independently of [Preston,
Theorems 3.3 and 5.3](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf).
The bracket gives $T(Nv)=0$ and vorticity then $T\kappa=0$.
Compact positive levels allow uniform short normal continuation.
A nonperiodic strip overlaps by area at distinct radial values
in every small strip. Rolle applied separately to the two row
functions makes both derivatives zero at the center. That component
is closed as well as open and integration gives zero divergence.
In the periodic case a normal tube of a regular limit orbit permits
return along a bounded regular segment. A first return has constant
stretch one and preserves orientation. Otherwise finite area would
force shrinking loops at an infinite end, impossible by two-sided
Jacobi comparison and the local velocity estimate. The pole
derivative follows by injectivity of short outgoing rays. A regular
immersed limiting circle needs no injectivity for the boundary term.

The entries of $B$ follow from $P'=vb$ and $vb'+Kv^2=b(v'-b)$.
This confirms both mixed signs and $A^2y^2$. A closed form on a
dual transversal supplies nonzero flux on a nonseparating row,
forcing $b=0$ there by arbitrary tangential row tests. For a
separating row the flux vanishes for every global solenoidal field.
The stream calculation gives $-2y(AD_r^\circ-CD^\circ)$ under
area integration. The boundary factor $b$ vanishes at regular
immersed ends and the other two factors are $O(\phi)$ at poles.
Stagnant density points have zero velocity derivative and hence
zero pressure Hessian almost everywhere.

The mean projection is attained by a smooth field since fluxes
factor through finite-dimensional cohomology and $|v'|,|b|$ are
bounded by the gradient norm. Compact fluctuations admit angular
primitives, preserving all means even after cutting a twisted
component. The gain is $(2t-A^2t^2)|F-A^2y_0^\circ|^2$ for
$t=\chi/(A^2+\delta)$, increasing on $0\le A^2t\le1$, including
divergence on $A=0,F\ne0$. Baseline component integrals sum
absolutely by the original smooth formula. Monotone convergence
and local first-harmonic bumps thus detect every positive-measure
failure of condition 2. Conformal time gives the positive terminal
boundary term and $m^2-Q^2-\partial_\tau Q$ in the bulk, with
sphere sufficiency under the stipulated common bounded extension.

## Final examples

For the signed speed the two regular intervals use the same $Q=1$
in fixed polar orientation, so the zero-circle terms cancel.
The cosine costs $\pi$ on a matched disk and admits the strict
improvement $\int\eta$ on the altered disk. The compact signed
test is local to the filled disk and survives increasing genus.

I recommended making the metric Euclidean on an entire concentric
subdisk containing both moving supports **and the taper region**,
except for the determinant-one modification. Prescribing only the
two neighborhoods need not ensure area preservation of the
variable-angle rotation in the taper. The requisite choice is
available and makes the isotopy immediate.
