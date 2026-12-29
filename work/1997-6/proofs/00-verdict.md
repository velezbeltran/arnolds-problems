# [1997-6](../../../catalog/1997/1997-6.json) · Verification record

29 December 2026 UTC. **Candidate answer to both questions.** The [article](../paper.tex)
answers yes to existence and no to the proposed inequality. In the
one-letter example the only special point is a focus of index $+1$.
Two reviewers outside the team checked the nine-page version
`d6f8786d08fa4d5d` against pp. 119 and 589–590. See
[reader 04](04-integrated.md) and [reader 08](08-integrated.md).
Two more checked the extension to the entire plane in
`ed510c8298d696c48d6c9767bf5a0a0441060a6fddb9ea0d9775e4b95dcde860`.
See [reader 03](03-global.md) and [reader 05](05-global.md).
These reviews concern the proofs in the paper. They do not certify
priority or constitute external refereeing.

## Which question is being answered?

I checked the printed statement, sign definition and construction
credited to F. Aicardi. The boundary of a positive determinant region
is the object to be connected. The book's own example allows other
parabolic curves. The estimate for a polynomial graph with an entire
connected parabolic set and a proper gradient does not prohibit one
chosen boundary with these properties. The last part of the article
goes further. It constructs a smooth graph with just that one oval in
the plane and an indefinite Hessian everywhere outside it. The
gradient is bounded, so the assumption of properness fails.
The rational and polynomial examples in the earlier sections can
have additional curves. The distinction is also needed when reading
[Guadarrama-García, Corollary 1](https://arxiv.org/pdf/2510.04025v1#page=2).
The inequality in the book already had a counterexample.
The [source audit](14-sources.md) compares the antecedents including
[Panov, Russian p. 276](https://www.mathnet.ru/eng/tm647).

## Coordinator checks

* For the unbounded starter $f_0=y^2/2+x^2y/2+x^4/6$, the determinant
  is $y+x^2$. Using $z=dy/dx+x$ gives $z^2=-(y+x^2)$ on the
  asymptotic surface. The minus sign is essential. The linearization
  in $(x,z)$ has rows $(0,2)$ and $(-1,-1)$, with determinant two
  and discriminant minus seven. In Section 2's slope coordinates
  the same trace and determinant result.
* In Section 3, $A$ is the tangential Hessian. Since
  $v(2-v)-P^6=R$, substitution gives $vB-P^4 A=4RL^2$.
  The denominator is strictly positive at the common zeros of
  $v,A$ on the curve since $W$ is nonzero there. The correction is
  of order at least six at each contact. I checked the derivatives
  of the rational profile and both uniform lower estimates separately.
  The small loss near a contact is proportional to $R$, because
  $F$ and its gradient vanish there. Elsewhere the positive term
  is proportional to $\min(R/\epsilon,1)$ and has uniform coefficient.
  This proves a strict crossing and keeps the disk positive definite.
* Stability requires control of second derivatives of the determinant
  to track the kernel relative to the tangent and preserve its simple
  coincidences. The stated fourth-order control suffices. Stability of
  the selected compact disk and genericity everywhere use separate
  arguments. The derivative constraints on fourth jets have three
  independent real conditions in each bad case, and the local
  polynomial perturbations span all fourth jets where the multiplier
  is nonzero.
* For a prescribed smooth boundary I recomputed the determinant of
  each local patch. The inequalities $|P_w'|\le|x|$ and $P_w''\le1$
  give the sign in the central strip. The vertical transition is
  supported only on the upper side of the disk in the narrow
  rectangle. The determinant quotient extends smoothly by zero
  along each contact arc, including the endpoints. A strictly
  positive inward derivative remains after correcting the collar.
* The winding calculation concerns a proper gradient only for the
  added obstruction. The degree of the oriented image of the outer
  level circle is negative, and the complex trace-free term controls
  the winding of its velocity. Thus the signed count is at most
  $-2$ in that case. Compact-open stability of the disk alone does
  not prove a global absence of other parabolic curves.
* In Appendix A I expanded the factored determinant, including the
  cross term $2ba'd$ in $K''$. At the central tangency,
  $A=(d'+B(0)a'')/b=(1-k)d'/b$, since either $B(0)=1$ or $a''=0$
  there. The three choices $k=0,3,10$ give a saddle, focus and node,
  respectively. The change of sign for the saddle remains strict
  when $B$ decreases, since $1/B\ge1/b$ dominates the bounded term
  $|B'|/b$ on that shoulder. The $G''$ correction is supported away
  from the parabolic graph and dominates the transition of $a$.
  The cutoff in $X$ introduces mixed terms of order
  $\sqrt{1-\zeta}$, absorbed by the positive $(1-\zeta)C/b$ term
  with a loss of order $b$. I checked the radial substitution by
  applying two derivatives to $x\widetilde F(1/x,y/(\lambda x))$.
  The compact rectangular estimate includes $X=0$. Thus it controls
  the whole unbounded sector. The finitely many rotated sectors can
  be made disjoint by one common sufficiently small $\lambda$.
  Every ray crosses the resulting graph exactly once.

No blocking defect emerged. Separate extensions, including the
[simultaneous rational construction](00-many-disks.md), are
supplementary to this verdict.
