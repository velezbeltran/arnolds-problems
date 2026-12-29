# 1970-6 · Audit of the first-mode frequency band · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json), English pp. 9, 235.
Candidate proof review. The following SHA-256 hashes identify the drafts.

- [17-band.md](../attempts/17-band.md) 1b6b98a71e4d1e91ed1ae5f0bff0fae1280653101b925914a045d96cd1a25acf
- [17-unequal.md](../attempts/17-unequal.md) 7bbede5a322b9c80681e31c35e80b4855ed42b594dc38bb2c4689927f46a076a
- [paper.tex](../paper.tex) 8bd3f6b40a3aa867b1281675aa56e39165b5dcfb294eeebdb41c2dacbae4c939

**Verdict.** I found no gap in the polynomial upper bound for the
standard square torus with \(H=\cos x+c\cos y\), \(0<c<1\).
Using the paper's geometric implication, a smooth conjugate time occurs
strictly inside each interval in positive time of length at least
\(C c^{-5/2}(1+|\log(1-c)|)^4\), with an absolute \(C\).
The transport construction and sign checks below are independent of
the density lemma in the paper. I take its smooth connection and
Fredholm inputs as given. This argument leaves open the endpoint
\(c=1\) and the sharp order of growth. At general leading amplitude
divide the duration by its absolute value after normalizing phases and
ordering the two modes.

## Scales and gluing

Use the notation of 17-band. One can take \(L=1+|\log b|\),
\(N=\lceil C_0L^2/c\rceil\), \(\ell_j=4^{-j}\sqrt b/16\),
and \(\chi(H/b)\) for all \(0<c<1\). These changes have bounded
cost at small \(c\). Take \(\nu\) first using the box below, then
\(C_0\) large, \(D\) large, \(\alpha\) small depending on \(D\),
and the Taylor degree constant last. In particular \(\delta/\ell_N\)
is exponentially small in \(N\) and \(\eta/(c\delta^2)\) can be made
exponentially small with arbitrarily large fixed exponent by increasing
\(D\). Powers of \(L,1/c,1/b\) cost at most \(\exp(CN)\) independently
of \(D\). The small-order estimates are valid at both ends of the
open amplitude interval. Alternatively the compact remainder has a
finite cover by neighborhoods carrying fixed strict tests, since the
smooth index with a fixed test is continuous in \(c\).

The seam values \(H(0,y)\ge b,\ H(\pi,y)\le-b\) ensure the primitive
has the stated local formulas, even on the entire cutoff boxes by
\(\delta^2\ll b\). With \(u=x'/(s\delta),v=y'/\delta\), the two
transport coefficients and their first derivatives in \(u,v\) are
\(O(s)\). The removed piece of the primitive has size \(O(\delta/s)\)
through two scaled derivatives. Hence its transport derivative is
\(O(\delta)\) in scaled \(C^1\), giving the stated
\(O(\delta/\sqrt s)\) physical \(H^1\) error after integration on
area \(O(s\delta^2)\).

On the positive strip the two factors of \(\sin^2 x_h\) are
\(c(1+\cos y)+O(\eta)\) and \(2b+c(1-\cos y)+O(\eta)\).
This gives the uniform graph estimate on the truncated interval.
Near the omitted arc \(1-\cos x\le c\delta^2/8+2\eta\)
ensures a strict margin inside the cutoff. The opposite seam remains
at distance \(\gtrsim\sqrt b\). Integrating \(1/|\sin x_h|\) gives
\(O((N+L)/s)\) by splitting at \(|y|=\pi/2\). For \(|f|\) in time,
the singularity at \(x=0\) cancels and the other end costs at most
\(CL/c\), since \(\int_0^{\pi/2}(b+c y^2)^{-1/2}dy\lesssim L\).
Translation by \((\pi,\pi)\) gives the other strip in reversed time.

A scale-\(\ell_j\) bump lies where \(|\sin x|\asymp s\ell_j\),
has area \(O(s\ell_j^2)\), and before division by \(N\) its
size and derivative bounds are \(C/s,C/(c\ell_j)\).
The four branch supports stay separated, and the scales on each
branch have disjoint \(y\)-supports. The energy cutoffs equal one
on the truncated critical arcs wherever the corresponding \(y\)-bump
is present. Consequently the unweighted normalizing integral is
\(1/c\) in *either* orientation. For complex frequencies in the
closed disk the exponential differs from one by \(O(\alpha)\) on
these arcs, giving the nonzero denominator and \(|A|\le CL\).
At fixed \(y\), \(\partial_h x_h=-1/\sin x_h\) on the positive
graph. Differentiating the time integral costs at most a fixed
power of \((s b\delta)^{-1}\). This proves the required
\(\exp(CN)\) bound for \(A_h\) before applying the \(\eta\) cutoff.
On its support \(|A(H)-A(b)|\le 2\eta\sup|A_h|\), which cancels
the cutoff derivative. Thus the two parts of the squared correction
norm are bounded by
\[
 C L^2/(N s^3)+\exp(CN)\eta N/s .
\]
The first term is at most \(C/(C_0s)\) and the second is negligible
after choosing \(D\). This verifies (1) without a circular choice of
constants.

The arc solution vanishes on open collars of both endpoints. At the
far endpoint this uses the entire weighted integral (2), including its
phase. Extending it by zero is smooth for *all* nearby energies, whether
each graph closes separately, both graphs belong to one cap orbit, or
the level contains a saddle. No derivative of an infinite return time
is taken. On a regular orbit the integrating factor gives exactly
\(i\omega/(1-e^{-i\omega P})\) for the backward flow integral.
Its limit is \(1/P\). At zero frequency (2) gives zero average for
\(e_0-f\) on every overlapping orbit, including a cap consisting of
both truncated arcs and the omitted pieces. This independently checks
agreement at zero. The smooth dependence of \(P\) at each center
follows from the integral in \(k^2\), which is smooth past zero.

For (3), in the middle the denominator estimate near \(y=\pi\)
costs at most \(C(1+|\log\eta|)/s\) in travel time, and near zero
the other factor costs \(CL/s\). For caps the substitution in the
draft gives \(dy/|\sin x|=d\theta/(s\sqrt{1-k^2\sin^2\theta}
\sqrt{1-ck^2\cos^2\theta})\). Only one factor can be small on
each half interval. Away from the saddle collars energy derivatives
cost powers of \((b c\eta)^{-1}\). The scaled flow derivative matrix
has off-diagonal entries \(s\cos y,-s\cos x\), so its growth over
a period is bounded by \(\exp(C_DN)\), also after changing frames.
With \(\alpha\) small, \(|\omega|P\) stays strictly below the first
nonzero pole on a slightly larger disk. The preceding formulas bound
the function and one spatial derivative holomorphically there. The
transport equation supplies the \(H^1\) bound on \(Xg_\omega\) in
(4). Higher spatial smoothness of individual Taylor coefficients
follows by differentiating the finite chart formulas at fixed \(c\).

## Sign and endpoints

Using the real part of the Hermitian pairing in
[Le Brigant and Preston, §2.3, Proposition 1, (6), p. 6](https://arxiv.org/pdf/2304.05674v3)
means summing the indices of the two real components. Cyclic integration
gives \(Q(h)+(h,g_t)\) since \(\Delta H=-H\).
By skew symmetry,
\((Xf,i\omega g)=-(f,i\omega Xg)=\omega^2(f,e-g)\)
for real \(\omega\), because \(Xg=Xf+i\omega(e-g)\) and \(f,Xf\)
are real. This verifies (5), including the sign of its mixed term.

The two thin energy strips have area \(O(\sqrt\eta)\) by slicing.
There the bounds for \(f,e,g\) are at most \(CL/c\), so the part
inside the parentheses of (5) is \(o(1/s)\). On the complementary
invariant region the conditional time average is orthogonal since
area decomposes as \(dh\,d\tau\), summed over components. After
removing averages the inverse multiplier for the correction is
\(\omega/(2\pi j/P+\omega)\), \(j\ne0\), of absolute value at
most \(C_D\alpha\). On the positive cap the orbit average of \(f\)
vanishes by reflection. On the box in lines 228–229,
\(H-b\ge c(1/2+1/\sqrt2)\) and \(f\ge1/(2s)\), giving
\(\|F\|^2\ge 1/(64\pi s)\) with normalized area.
The mean parts of (5) give exactly \(\|\Pi e\|^2\), the others
\(-\|F\|^2+2(F,E)+(E-F,v)\). Thus the correction is small relative
to \(\|F\|^2\) first by \(\nu\), then by \(C_D\alpha\). No upper
bound of order \(1/s\) on \(\|F\|^2\) is needed. The zero
polarization with \(\sin y\) makes the residual \(Q\) cost quadratic.
Since \(\delta=o(r_0)\) at both ends, strict negativity holds with a
fixed margin times \(r_0^2/s\) on the whole real band.

The Taylor error in (4) times the norm bound is
\(O(2^{-k}\exp(2C_DN))\), dominated by the margin for
\(k=\lceil C_4N\rceil\) sufficiently large since
\(r_0^2/s=\alpha^2 s/N^2\). The frequencies are exactly
\(3r_0/8+(k+2-2j)\pi/T\), \(0\le j\le k+2\), including both
band endpoints. Their differences give time orthogonality. The
derivative multiplier \(i^{-j}\partial_t^j\) gives \(\omega^j\)
and the carrier has order \(k+2\) zeros at both endpoints. A real
component therefore gives strict negativity. For fixed \(c\) only
finitely many spatial coefficients are used. Approximation of the
temporal factors in \(H^1_0\) by compact smooth functions preserves
the index by continuity in \(L^2_tH^1\) of \(h\) and \(L^2\) of \(g_t\).
The Wronskian and nested-kernel argument in paper.tex lines 324–398
applies inside a compact interval containing the support. Steadiness
allows time translation. Finally \(T=8\pi(k+2)/r_0\lesssim
N^2/s\lesssim c^{-5/2}L^4\).

## Earlier exponential estimate

I also find the separate 17-unequal argument consistent. At the lower
collar \(J_+-J_-=\pi\int S_h^{-1}dy\) gives \(M=\pi\), and at the
upper collar \(M=0\). The smooth quotient at either endpoint comes
from \(\arccos(t)/\sqrt{1-t^2}\) at \(1\) or its reflected negative.
In the positive chart the integration segment stays in the domain
because \(h>-b/2\) implies \(h-c>-1\). The opposite chart is the
translated case. At the seam the full extended integral is flat
at the limiting energy by its identically zero middle-side values.
This matches all jets after substitution of \(H\). The resulting
two-factor sign follows from \(\|Xz\|_2\ge\|f\|_2-\|e\|_2\);
its exponential duration is weaker than the band bound above.

## Added odd pulse estimate

The subsequent [17-band.md](../attempts/17-band.md) revision
7a4f35cd708e2831da89c28c794d0e7a22b3fbfb65c8d4e13b9389f001b06257
has the same first 315 lines and adds a \(C c^{-3/2}\) estimate at the
small-\(c\) end. **Pass with a time-origin clarification.** Centering
\(\tau\) at \(y=0\) is appropriate for the quotient. In the primitive
formula (lines 135–136) still integrate from the *initial endpoint*
of the truncated arc. In centered coordinates this lower limit is
\(\tau_-(h)<0\). Starting at the midpoint instead would not ensure the
necessary vanishing on both collars. One can simply return to elapsed
time after computing the quotient, since translating time multiplies
both moments by the same nonzero factor.

On the positive graph, \(f\) is even in \(y\) while the centered
\(\tau\) and the pulse are odd. The negative graph reverses both
\(f\) and \(\tau\) while retaining the pulse, so both moments change
sign, also for complex frequencies. The translated strip has the same
symmetries in local coordinates since its primitive equals \(x'/c\)
times an even cutoff there. On all active annuli the graph has
\(|x_h|\lesssim s\ell_j<\ell_j\) for sufficiently small \(c\),
\(|\tau|\asymp j/s\asymp N/s\), and the time measure through a bump
is comparable to \(1/s\). Thus \(\int|\tau B_*|\asymp N/s^3\)
on an arc with no cancellation. The error in the linear approximation
to its moment is at most \(C\alpha|\omega|\int|\tau B_*|\).
Dividing by \(\omega\) leaves a nonvanishing holomorphic function,
with energy derivative bounded using
\((e^{i\omega\tau}-1)/\omega=i\tau\int_0^1 e^{ir\omega\tau}dr\).
The numerator is \(O(s^{-2})\), hence \(|\omega A|\lesssim s/N\)
and on the real band \(|A|\lesssim1/\alpha\).

The larger support at each scale has area \(O(\ell_j^2)\), so the
squared \(H^1\) cost of the main term on the band is
\(O(1/(\alpha^2s^2 N))\). For the difference term apply the earlier
energy-cutoff cancellation to \(\omega A\) before dividing by the
band lower bound \(\alpha s/(4N)\). The resulting polynomial factors
in \(N,1/s\) are absorbed by the strip area. With fixed \(D\) large
and then \(\alpha\) small, \(N=\lceil C_0/s\rceil\) with sufficiently
large \(C_0\) gives the required \(\nu^2/s\) bound. The disjoint
supports near the two saddles persist even without the main energy
cutoff since all active scales are exponentially small.

At frequency zero only \(i\omega e_\omega\) must be holomorphic.
Every regular orbit is individually invariant under \(y\mapsto-y\)
as an unoriented orbit with time measure. Thus the pulse with its
energy-dependent coefficient has zero mean for \(\omega\ne0\), as
does its regularized version at zero by continuity. In the regular
formula the pulse term may use the difference exponential, whose
quotient by \(\omega\) is holomorphic with polynomial period cost.
The arc formula has no division by frequency. Consequently \(g_\omega\)
and \(Xg_\omega\) satisfy the required holomorphic bounds, matching
on the overlap by continuation from nonzero frequencies. The sign
calculation only uses real frequencies separated from zero, and the
same endpoint argument now costs \(O(N^2/s)=O(c^{-3/2})\).

Revision 29846ddab4515662237f81b10e340600505aee483eb686fb9d5b071156980c16
explicitly confines centered time to the quotient and restores elapsed
time in the primitive. **Pass** for this revision.
