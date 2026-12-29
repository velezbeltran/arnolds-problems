# Independent audit of [1997-3](../../../catalog/1997/1997-3.json) · 2026-12-29

**Version reviewed.** [paper.tex](../paper.tex), SHA-256
`142ee1582489fe3a6f7aeb7952635b8d4e104ec2010f3086d014090419338c0d`.

**Verdict.** The polynomial disk example refutes the printed assertion.
The smooth surface theorem and the prescribed boundary values pass.
One bibliographic locator merits correction below. This review concerns
mathematical validity under the stated conventions, without a priority claim.

## The wording and possible interpretations

I checked the row in book/locations.csv and read the full entry on the
English scan, PDF page 133, printed page 118. The boundary is the only
place where nondegeneracy is required. The scan imposes no analytic,
genericity, sign, interior zero count or higher-dimensional extension
assumption. The coherent reading has $\alpha$ nonzero as an ambient
covector and zero on the boundary tangent line. An intrinsically
nonzero pullback would be incompatible with zero tangential values.
An ambient covector annihilating the entire tangent plane is zero.
Restricting the two-form to the one-dimensional boundary would make
the conclusion automatic on every surface. A global nonvanishing
hypothesis on $\alpha$ would already be impossible by the degree of
the normal map of a circle. The disk example also has a simple
interior zero, so requiring isolated simple zeros does not rescue
the assertion. If the boundary condition is strengthened to
$d\alpha\ne0$ there, the example still works.

## Disk calculation and checks for hidden obstructions

Before reading the paper I obtained the same family by taking
$\beta=x\,dy-y\,dx$ and $\alpha=F(s)\beta+G(s)ds$,
$s=x^2+y^2$. The equation becomes $(sF)'=sG$.
Taking $G=2-3s$ gives $sF=s^2-s^3$ with the smooth integration
constant zero. My initial normalization divided $\alpha$ by six,
which has no effect. At $s=1$, $G=-1$ while $F=0$.
There is no polar-coordinate singularity because $F=s(1-s)$.
The coefficient map of $\alpha$ has derivative $4\,\mathrm{Id}$ at
zero. At $s=2/3$ the normal coefficient vanishes but the tangential
one does not. Directly integrating $d\alpha$ gives
$\pi\int_0^1(4s-6s^2)ds=0$. Integrating $d\beta$ gives $2\pi$.
Thus neither singularities nor Stokes' theorem invalidate the example.

For $\eta=dz+\alpha+z\beta$ the only surviving terms in
$\eta\wedge d\eta$ are
$dz\wedge(d\alpha-\alpha\wedge\beta+z\,d\beta)$.
The plane is a regular zero surface and its circle has no tangency
points of the plane field with the surface, since $\alpha\ne0$ on
the circle. I checked the [Zelenko–Zhitomirskii paper](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf),
pp. 285–286, 289 and 294, including note 5. Its conjecture concerns a
related characteristic cycle under conditions (G1) and (G2). In fact
the simple transverse zero of the three-form gives regularity and the
only planar tangency has characteristic linear part
$(4y,-4x)$ for area $dx\wedge dy$, so its eigenvalues are
$\pm4i$, excluding a parabolic tangency. These extra checks are
unnecessary for the printed disk question.

## Arbitrary surfaces and collar check

For a connected smooth surface with nonempty boundary, its interior
is noncompact since it is a proper dense subset of a Hausdorff space.
It is connected by the collar homotopy equivalence. I checked
[May, A Concise Course in Algebraic Topology](https://math.uchicago.edu/~chicagotopology2/ConciseRevised.pdf),
chapter 20 §4, pp. 158–160, which gives the necessary vanishing of top
ordinary homology. For the interior inclusion the more precise locator
is **chapter 21 §4, pp. 169–170**. Chapter 21 §3 in the reviewed text
concerns boundaries and the Euler characteristic. No compact-support
cohomology is used. The universal coefficient and de Rham arguments
therefore apply also to noncompact surfaces. A nonzero top form at every
point would orient the surface, ruling out nonorientable examples.

With $D\gamma=d\gamma-\gamma\wedge\beta$ the right inverse is
$h\mapsto dh+h\beta$ since $D(dh+h\beta)=h\,d\beta$.
The formula for $\alpha$ hence solves the full equation on and off
the collar. Differentiating the leading factor $-t^2a/2$ gives
$-ta\,dt$, and $dt\wedge\iota_{\partial_t}\omega=\omega$
fixes the sign. Derivatives of $a,\omega$ and the product with
$\beta$ all contribute at least order two in $t$.
Thus $h=-ta+O(t^2)$ with smooth remainder, giving
$\alpha=a\,dt$ at $t=0$ even for nonconstant prescribed $a$.
The global cutoff supported in the collar is important on noncompact
boundaries and was present in the frozen version. A partition
subordinate to the collar and the interior gives precisely this.
The extension by zero is smooth. No restriction is imposed on zeros
of $\alpha$ away from the boundary.

The surface assertion in the scan could mean existence of examples
elsewhere or a universal contrast with every other surface. The
orientability distinction in the paper handles both readings for
connected surfaces. A disconnected reading would require the conditions
on every component, and closed compact components obstruct an exact
area form by Stokes. The theorem explicitly assumes connectedness.

## Follow-up check

On 29 December 2026 I reviewed the revised text at SHA-256
`9b0b3e7ca377fa3473e90107ebf6b22fa2468b5dea0e147a0e1c1df35e7dfd1f`.
The May locator now refers to both correct sections. The surface
theorem, polynomial and boundary conventions still pass. In the
three-dimensional comparison all planar three-forms vanish and
the terms independent of the transverse coordinate cancel by
\(d\alpha-\alpha\wedge\beta=0\), leaving precisely the displayed
degeneracy equation. The reference to additional genericity in the
related question does not change the hypotheses on the disk.
