# [1970-6](../../../catalog/1970/1970-6.json) · Odd band kernel and trace audit

**29 December 2026 UTC. Candidate verification.** I checked the analytic and arithmetic passage from [19-low-gradient](../attempts/19-low-gradient.md) to [20-trace](../attempts/20-trace.md) for $3.9269\le R\le24$. The signs, scaling, damped bound and two leading profiles pass this audit. This result uses the sharp frame of [16-axis](../attempts/16-axis.md) and the independent flux comparisons in [18-tail](../attempts/18-tail.md). I checked the interfaces to these inputs, without re-certifying all their underlying inequalities. This is a band check, subject to the stated binary64 model, not an unconditional claim on conjugacy in [the book problem and comment](15-diagonal.md).

| File | SHA-256 prefix |
|---|---|
| attempts/19-low-gradient.md | 965ac15013ef7104 |
| attempts/20-trace.md | 55356ca29bc818a6 |
| attempts/18-tail.md | d95b788486010c3f |
| experiments/19-damped.py | 1683fd6aad489a95 |
| experiments/19-low-gradient.py | 026f71cc9c08756c |
| experiments/20-trace.py | e51730d51b6b92fc |

## Signs and geometry

Use the quadrant convention of [19-odd-low](../attempts/19-odd-low.md). The positive time direction starts at $t=0$ with $Xt>0$, $Xs=-\cos s\sin t$. With angular mode $e^{-ij\theta}$ the coefficient of $u+iv$ is the mean against $e^{ij\theta}$. First reflect in $t$ (angle changes sign), then use central inversion. For odd $j$ this gives precisely $i T_j$ with $T_j$ the quadrant mean of $u\sin j\theta+v\cos j\theta$. Thus for $-j$ the real-component row reverses while the imaginary-component row stays fixed. The off-diagonal matrix blocks require the **positive minus negative** coefficient, as implemented.

Writing $t_*$ for the elliptic parameter, [DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2) gives $t=2\sum_{j>0,\,odd}\operatorname{sech}(jt_*)\sin(j\theta)/j$ by integrating $Xt=k\operatorname{cn}(\tau,k)$. The coordinate $s$ is its shift by $\pi/2$. Consequently $P=-2Xs$ and $XP=\sin(2s)$ give coefficients for $P,q$ equal to
$$
 \sin(j\pi/2)\,2g\operatorname{sech}(jt_*)\,(1,\sqrt2 jg).
$$
Both signs reverse at $j=3$. The factor $1/2$ from orthogonality and the $\sqrt2$ for the exceptional spatial mode agree with the script. The radial density follows from $d\mu=(K/p^2)|da|$, $da/dt_*=a(1-a^2)/g^2$. For $u_*=\log t_*$ this gives $(t_*/p)B^2(A^4-B^4)$ in the notation of `radial`. There is no further factor of $a$.

At fixed $z$ the trace path begins on $s=p$ where both components vanish. Its free-end reproducing kernel has derivative jump $-1$, zero value at zero and Neumann data at $2z$. Writing $w=2z-y$, one has
$$
 G(y,y)+G(w,w)=\tanh(2kz)/k,\quad
 2G(y,w)=\sinh(2ky)/(k\cosh(2kz)).
$$
The two observations interchange $\theta$ and $\pi/2-\theta$, so the cross factor is $+\sin(2\theta)$. The two path rectangles in variable length have unit Jacobian and disjoint interiors. They use the full mass on their swept portion only. The missing corner $p-s,p-t<z_0$ can be included on the bounding side. Physical Dirichlet normalization thus gives the factor $2p^2/R^2$ and mass penalty $k^2/2$. The retained squared dual coefficients subtract in the physical energy, independently of the path decomposition.

For $a=\operatorname{sech}^2 U$, $\sin z=\operatorname{sech}(U-x)$ and $Y=a\cosh(U-x)$, the diagonal occurs at $x=0$ and $d\tau/dx=-(1-Y^2)^{-1/2}$. Hence
$$
 \sin(2\theta)=\cos\left((2p/R)\int_0^x(1-Y^2)^{-1/2}\,dw\right)
 \le\cos(2px/R).
$$
The integral uses $Y=Y(w)$ and the argument stays between zero and $\pi/2$. The interval code takes the higher frequency-denominator endpoint $h$ and the left spatial endpoint for this bound. With $C=\cosh(U-x)$ the factor $dz/(\sin^2 z-a^2)$ becomes $C\,dx/(1-Y^2)$. In each panel $Cz$ decreases with $C$, while $Cy$ is bounded by $D$ using the monotone ratio $\cosh((U-x)_+)/\cosh U$. Substituting the upper $y/z$ bound and the lower $z$ bound in $S(2ky)/\cosh(2kz)$ is valid since $S(dv)/\cosh v$ is the mean over $0<t<1$ of $\cosh(tdv)/\cosh v$, decreasing for $0\le d\le1$. Whole final boxes and nonnegative clipped weights overbound the integral. This also works at zero damping.

## Arithmetic, tails and matrix inputs

The kernel series and bisection in [19-damped.py](../experiments/19-damped.py) are consistent with the stated margins. In particular the first omitted cosh term at $.5$ is below $3\cdot10^{-28}$, and $4.01$ per doubling over seven doublings takes $10^{-14}$ plus the local errors to less than $2\cdot10^{-10}$. The final AGM ratio gap is at most $1.4\cdot10^{-12}$ by three iterations of $x\mapsto x^2/8$ after $26/128$. The comparison uncertainty in $K$ stays below $2\cdot10^{-8}$ and $dK/dU>1$ in the bracket. The $10^{-7}$ endpoint padding covers it. The arctangent and arcsine branches use small arguments with no subtractive loss near small $z$. The hyperbolic arguments are bounded by $20\pi<64$. Since $D\le C_-z_-$, the angular absolute error is absorbed in the leading term even when the true weight vanishes. Under the stated rounding assumptions the final factor $1.000005$ suffices.

For the first collar the product kernel of the integration operator with its adjoint has the stated $\sqrt{z/y}\,e^{by/2}S(bz/2)$ factor on $z\le y$. Integrating its squared majorant gives bounds $.041488,.045456,.060592$ at $b=.31,.55,1.22$. At $K=3.73,4,4.465,8$ the upper estimates of $K^2/R_{\rm axis}$ are below $2.271,2.182,2.090,2.001$. This validates the lowered actual payments relative to the profile costs. In the other residue class the third-order weights of 18 are bounded above by $.10 K^3/3.35$, and the $7,11,\ldots$ weights agree. The two angular residue classes are orthogonal on full orbits, so these costs do not add on the same gradient. The profile split uses the larger Young factor $3$ or $15$ as appropriate. The rational [profile check](../experiments/19-low-gradient.py) returned $234897,727179$ in millionths. The $j=1$ term uses log length bounded by $.0513$ and the $j\ge3$ sum uses full intersecting boxes. Applying $z^k e^{-.92z}\le k!/.92^k$ gives a constant below $2,915,702$ in the stated coarse tail. The two tail costs are below $.000708$ and $.000000337$. The sum remains below one.

Subtracting the gradient cost on the orthogonal remainder restores $.15J$ on both exceptional vectors. Removing $.006$ and $.016$ therefore gives precisely $.144,.284$. Scaling by $\sqrt J$ gives the script's high-dual subtraction with factors $J/(J+k^2/2)$. The rank-one error allowance follows by completing the square in the trace discrepancy. The $K$-ordered envelope switches in the code are in the correct directions because $K$ decreases with $u_*$. The first-order upper switch at $.95s$ can exceed $.95r$, but $.95s<.966r$ suffices for $Y=110$. For the switch at $40r/39$ the displaced cap $-39.99$ remains an upper bound. At $K=4$ switching the third order slightly early is safe since $4/(3r-4)<3.55/r$. The discarded corrections outside the tabulated interval are nonpositive. The sampled arguments, cosine interpolation, block ordering and positive-minus-negative off-diagonal agree with the analytic rows. The revised arithmetic text covers the last retained harmonic $mt_*<60$, length at most $11088$ in the Gram products and the resonance chord perturbation using $M_2d<3800$ from the accepted chord budget. These repairs do not require changing the computed matrix.

I reran [20-trace.py](../experiments/20-trace.py) on one thread. The 314 accepted intervals grouped as $65,75,40,40,20,16,25,19,14$, with projection residuals below $2\cdot10^{-14}$. As independent floating cross-checks, I compared the leading entries of `profiles` to the signed analytic coefficients at $u_*=-2.36,-2,-1,0,1,2,2.6$ for orders one and three (largest absolute discrepancy below $8.1\cdot10^{-15}$). For $R=3.9269,4.7,5,8,10,12,16,20,24$ and $k=0,5,6,8,12,15,16,20$, I used 131072 equal panels in $x$, cumulative trapezoidal time starting at the axis, and the direct hyperbolic kernel above. Ratios of `upper(R,R,k)` to this quadrature ranged from $1.0001674$ to $1.0011916$. These sampled comparisons are diagnostics, independent of the proof of enclosure. This review does not replace a full independent low-level library arithmetic certification.
