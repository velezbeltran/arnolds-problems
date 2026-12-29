# 1970-6 · Independent check of the wider phase interval

29 December 2026. Reviewed [20-wide](../attempts/20-wide.md) SHA-256 prefix cb6cfa66 and its [consumer](../experiments/20-wide.py) prefix 3da35a63. **Blocking discrepancy in that consumer, corrected in 33caef34 with note d750697e.** The analytic sign was correct, but the original trial computation used the conjugate of the required phase. The revised test has a smaller margin and splits its initial interval.

## Scope

I take as prior inputs the orbit/character, current and dual formulas of 18-critical and 18-phase, the local charts, quadrature enclosures and homogeneous-term identities of 20-band-kernel, the three-row construction and recurrence of 20-band, the period expansions, Fourier bounds and collar lemma in the cited notes, and the independent density and index implications. I checked the changes to those estimates, the trial construction and the passage from the computed quantities to negativity. I did not rerun the Gauss table generator or verify every integer recurrence anew.

## Trial sign

For $H=\sum_j\cos(e_j\cdot x-\phi/3)$, $L=J_{\rm rot}\nabla H\cdot\nabla$, differentiation on the ordinary Fourier mode $\xi$ gives
$$
 (L f)_{\xi+\nu}\ \text{contribution from }\xi
 =-\tfrac12\det(\nu,\xi)\exp(-ih'\phi/3) f_\xi,
 \qquad \nu=h'e_j .
$$
Here the first two edge vectors have determinant $d>0$. In the original consumer line 323, the call with arguments $(\phi/3,-1)$ returns the cosine and the **positive** sine by the Taylor loop on lines 51–58. Thus the shift for $h'=1$ on line 327 used the positive exponent. The revised code conjugates this phase, and both the optimizer and the final application of $L$ reuse the corrected edge table.

The other signs check. The signed wave has ordinary phase $(-e^{2i\phi/3})^{\sum m_j}$, and the sawtooth and log Fourier coefficients yield $2(-1/n+iA_p/|n|)/3$ for $iZ$ on the signed axes. The left shift of the three indices rotates a wave vector clockwise and the character multiplies the coefficient by $\bar\zeta$. Thus opposite powers in averaging are correct. The shell enumeration and three rotations give $6j$ signed modes of each positive span $j$. The bound on the trial amplitude follows by squaring, and each shift increases span by at most one.

With $h=p-\omega Y$, $J_0p=iZ$, the dual lower bound for the positive resolvent term gives the three skew contributions with cross term $+2\Re\langle iZ,J_0 Y\rangle$. They combine as stated. Subtracting the quadratic form at $V_1-Lf$ leaves $\Re\langle 2V_1-Lf,if\rangle$ since $J_0Lf=if$ in this character. The $L^2,L^4$ tail bounds and .005 allowance for wave errors still suffice when the checked residual bound is raised from 9 to 10. In particular the finite pairing error costs at most .00048.

## Endpoints and error allowances

* At both phase endpoints I get $.73050<\kappa<.73121$, $47.811<L_*<47.858$ and $M_t=4L_*$. In particular $4(l+.05)^3<2.862$. Monotonicity gives the bounds between them. The common-coordinate turn comparison works down to $q$ because the transverse variable never exceeds $q$. Integrating $100q^2/r$ in log radius costs at most $100q$, and the chart, section and critical-ray errors fit in the extra $40q$. Summation and the exponential bracket have room at $2Q_n$. The signed ray map is smooth through zero by the explicit arctangent formula. The stated comparable-scale ball bounds and doubled-shell errors, multiplied by $12\cdot192\cdot12\cdot.06 B_0$, remain below $.0001$.
* Using $\kappa>.730$, the one-sided homogeneous error is below .03273 and the even-mode error below .06132. The phase derivative of $\epsilon$ is bounded by .008 on the given disks, so the interpolation and cosine estimates fit. The first two new half-bands fill $[.5655,.5656]$ exactly, then fourteen bands reach .567. The Green interpolant for each half-band still uses the valid first group of nine nodes. The Schur estimate after resubstitution is below $(.04\cdot.595+.002\cdot.231+.000001)/2800<10^{-5}$. The omitted $iZ$ cost from the axis formula is below .0089.
* In the first additional turns the same-ray near-diagonal integral is below 4.479. In each other direction the two pieces integrate to at most $2.31(.25+1.301/2)+e^{-1.3}<2.5$. The log bound of 13 covers the sum. The large-$s$ comparison after 70 costs at most $10^{24}e^{-70}/.730<10^{-6}$ per half by the stated Hölder bound. The bump's minimum linear radius is $e^{-.6}q$ in the obtuse sector, above $.54 q_*$ for these first passages. Inserting its new profile integrals gives squared gradient below .124 after area normalization. The constant cutoff and first corrections have disjoint supports, and later corrections lie inside the constant region with negligible gradient cost. Even using .16 gives $12\cdot.16(10\cdot.732/.99)^2<106$, consistent with the total 350.
* The collar bound follows from $81/(9\cdot.04^2)=5625$ times the extra frequency factor. The second collar term is below .000209, the first negligible. Approaching the first pole from below is permitted because the trace vanishes and the absolute collar estimate applies. The revised final upper bound is $-.04+.01+350/125^2+.002+.005/125=-.00556$.

I verified the stated SHA-256 of the 13-row table and independently ran the corrected consumer on band $-6$, obtaining the stated upper diagnostic $-.0414822$. The other bands require their own asserted computations. I found no remaining mathematical defect in the revised changes conditional on those checks and the prior inputs above.
