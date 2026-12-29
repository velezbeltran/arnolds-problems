[1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 UTC · Independent audit of a computer-assisted candidate proof

The [Schur argument](../attempts/20-schur.md) survives my checks for the stated smooth complex stream, one frequency $\omega\ge0$ and flow-angle orders $1,-3$ of $h=(X-i\omega)f$ in one equal-mode cell. My audit used SHA-256 prefixes `9e66189c` for the note, `6179a34c` for [the series check](../experiments/20-schur.py), and `cc3cb5ce` for [the edge check](../experiments/20-edge.py). The first missing step toward a full index sign is controlling arbitrary mixtures, including further orders in the same residue class modulo four. This test gives no general exclusion of conjugate points. I checked the statement and comment at pp. 9 and 235 (scans 24 and 249).

### Geometry, signs and boundary terms

In [Le Brigant–Preston v3, p. 6, equation (6)](https://arxiv.org/pdf/2304.05674v3#page=6), substitute $\Delta H=-H$ and integrate the bracket by parts. The boundary multiplier H vanishes on each cell edge. The real pairing of the potential is therefore $-\operatorname{Re}(h\overline{Xf})$. For frequency modes $n=1,-3$, $h_n=i(ng-\omega)f_n$ gives the two displayed ratios, including the positive sign of the counter-rotating ratio. When $g=\omega$ the first pairing is zero by continuity. A change of angular origin on each level changes phases only.

Directly $\dot p=\sin s\cos p$, $\dot s=-\cos s\sin p$ in physical time. Putting $\sin p=k\operatorname{sn}(\tau,k)$ gives $\dot p=k\operatorname{cn}(\tau,k)$, and the next quarter turn carries $(s,p)$ to $(-p,s)$. With the [DLMF Fourier expansion 22.11.2](https://dlmf.nist.gov/22.11#E2) and [nome convention 22.2.1](https://dlmf.nist.gov/22.2#E1), the coefficient in $p_\phi$ is $4q^{j/2}/(1+q^j)=2\operatorname{sech}(jt)$. The factor two of the physical metric gives the stated leading factors 8 in the averages. For the fourth moments the signed Fourier coefficients of $p_\phi,p_t$ are $l(jt),-i l'(jt)$. Shifting by four preserves the relative s and p phases. For the c identity, with $d=y-x$ and $h=\operatorname{csch}d$, one has
$$
 \partial_x\partial_y[(\tanh y-\tanh x)h]
 =-(l(x)^2+l(y)^2)h'-(\tanh y-\tanh x)h'' .
$$
Summing yields $-2Ah'-16h''$ at $d=4t$, as claimed. The fourth cosine moment of the metric divergence is $a'+4\overline{G_{12}\sin4\phi}=-ag'/g$. This independently fixes the sign of B.

The [theta identities 20.9.1–2](https://dlmf.nist.gov/20.9#i) give $T=2K/\pi$ and $U=rT$. The Wronskian normalization gives $t_r=\pi^2/(4K^2r(1-r^2))$. Combining $r'=-g/2$ and $\log q=-2t$ recovers $z=r(1-r^2)/g^3$. In particular the action derivative is $-\partial_t/(2z)$.

The corrections subtracted on minimizing in the counter-rotating variables are
$$
 |a u'-bu|^2/A + (4z^2/D_0)|b u'+du|^2 .
$$
The remaining coefficient of $(|u|^2)'$ is $ab/A-4z^2bd/D_0=P_0/(2z)$. This checks the mixed sign independently of the differential inequalities. Expanding $w_0'/w_0=1/A$ gives the stated R and S after integration by parts.

At an interior resonance $u=O(g-\omega)$ and $g'$ is bounded. At the center $z\sim16q$, $A\sim32q$, $B=O(q^2)$, $D_0\sim32q$, $a,c=O(q^2)$. Thus $P_0/(2z)$ is bounded. At the separatrix use the [finite trace argument](../attempts/20-island.md) with orders $0,1,-3$. The determinant has order $g^3$ from differences of three distinct exponentials. Smooth transport of a transverse section for times 0, 1, 2 gives $u=O(rg^{-3})$. Both endpoint multipliers together are $O(1+1/r)$ there, so the boundary term vanishes even for $\omega=0$. All integrations can be made first on truncated intervals and the lower bound passed to the original smooth integral.

### Independent verification of the exact computation

I ran both programs with assertions enabled. To independently compare the series I formed $T$ by counting integer pairs of squared norm below 4200, used $U=T(-q)$ and expanded C via $\operatorname{sech}^2-\operatorname{sech}^4$. For each odd j the coefficient at $q^{jk}$ is then
$32(-1)^{k-1}k-128(-1)^k\binom{k+1}{3}$. I used an unsigned coefficient bias for multiplication, encoding $\sum (a_i+b/2)b^i$ in base $b=2^{8m}$ then subtracting the same bias polynomial. Adding the bias back to the product before decoding avoids all signed carry rules, provided $b>2N\max |a_i|\max |b_i|$. The original signed implementation works because a negative raw digit borrows one from its successor, and the guard bits keep the corrected digits in range.

For another quotient-rule check write $[P,Q]=P_tQ-PQ_t$, and abbreviate the starred numerators X, Y, W as in the note. Taking $(P,Q)=(X T_t,MzT^2)$ gives $Eg'=P/(2Q)$ and
$$
 T R_* = A[P,Q]-4P M z^2 T^2-4z^3M^2AT^3.
$$
Taking $(P,Q)=(WA+2zX,zMA)$ instead gives $P_0/(2z)+E/A=P/(2Q)$ and
$$
 S_*=[P,Q]+YQA-4z^3XM.
$$
This alternate computation agreed exactly through power 4199 for D, X, $T R_*$ and $S_*$. Since T has constant coefficient 1, the comparison tests every retained coefficient of $R_*$. The leading powers and coefficients in the original series were

| series | power | coefficient |
|---|---:|---:|
| D | 1 | 288 |
| X | 3 | 4718592 |
| $R_*$ | 9 | 11399736556781568 |
| $S_*$ | 10 | 227994731135631360 |

The floor transform is a lower bound even for negative intermediate coefficients, since $d_i-6d_{i-1}/5\le b_i$. The terminal test takes care of the added highest term. On the retained interval $1-6q/5\ge2/125$. I checked the Cauchy bounds by direct substitution. At radius 0.96 the divisor bound gives $32\cdot24/(0.04)^5=7.5\cdot10^9$. At 0.955 the leading size estimates for M, X and Y are at most $10^{41}, 2\cdot10^{51}, 2\cdot10^{52}$, respectively. The two losses of 0.005 cost at most 400 each per derivative. Even using the looser displayed bounds yields less than $10^{160}$ at 0.95. Exact rational comparison gives the discarded-tail bound divided by $(2/125)^{24}$ below $3\cdot10^{-64}$.

### End estimates

For $t\le0.1$ the complementary parameter satisfies $49\le4.9/t<b<5/t$. I checked $\sum_{j=0}^{80}49^j/j!>10^{22}/6$. Thus $y\le6\cdot10^{-22}(10t)^{20}$. In particular $30b^2y$, $(1+2b)600y/t^5$ and $10^3 b^4y$ are each less than $t^8$ by substitution at $t=0.1$ after division by $t^8$. The lower bound on $\dot z/z$ follows from
$$
 (1-2r^2/(1-r^2))\dot r/r -3(1+L_s),
$$
whose leading term is $b/2-3\ge21.5$. For the periodization, $\operatorname{sech}^2\tanh^2=(2+\partial_x^2)\operatorname{sech}^2/6$. Evaluating at half a period inserts $(-1)^j$. Dotted differentiation of $jb/\sinh(jb)$ costs at most $1+2jb$ and that of the quadratic multiplier contributes $\pi^2 j^2/(3t^2)$ in absolute value. Using $1/\sinh(jb)\le3y^j$ and $\sum j^4y^j\le2y$ fits the claimed $10^3 b^4 y$ bound.

I checked the Taylor error operations. Truncating two factors to common precision and bounding each residual against the full absolute majorant of the other counts the product of errors twice, which is safe. Reciprocal error uses the exact residual of the truncated inverse and a positive denominator lower bound. Shifting a dotted pair by division by w subtracts twice its undifferentiated entry in the derivative numerator. The hyperbolic input tails are bounded by geometric sums starting at $16^4/8!$ and $8\cdot16^4/8!$ after removal of $w^4$, with successive ratios less than 0.003. I extracted these leading coefficients and conservative error bounds for the normalized quantities from the rational calculation.

| quantity | leading term | absolute error below |
|---|---:|---:|
| $E_s/w^2$ | 4096/45 | 5.771 |
| $\dot E_s/w^2$ | 16384/45 | 35.679 |
| $P_0/w$ | −2048/45 | 4.214 |
| $\dot P_0/w$ | −4096/45 | 17.463 |
| $F_s/w$ | 1024/45 | 2.637 |

The two end identities follow by $g_t/g=(1+L_s)/t$ and the action derivative above. In particular $\dot E/E<400/85-1<4$ and $\dot{(E/A)}>0$. The negative remainder in the scaled R bound is at most $4tw^4$ against $14E>1190w^2/t$. In the scaled S bound the term $-P_0\dot z/z$ supplies at least $820w$. This verifies strict positivity at the end and overlap with the coefficient interval.

### Additional check on the shifted variant

For [20-reverse](../attempts/20-reverse.md) I checked the derivation, script formulas, analytic tail and end estimates, and ran the short edge script. I did not rerun its 12000-term computation. These checks cover the stated opposite-sign pairs and the order-four and zero pair at nonnegative frequency. Complex conjugation of the latter gives order minus four and zero at negative frequency.

Writing $V_1=v'+\ell v/A$ gives $+\ell'-\ell^2/A$ in the integrated potential and endpoint term $-\ell|v|^2$, which tends to zero by the same trace bounds. In particular $2z\ell=H_*/t_3$ and $4z^2\ell'=2Q^2(T+U)N_4/T$. The cross terms give the plus sign in $B_m$ and minus sign in $c_m$. Independent minimization gives the displayed $B_1,C_1,W$ numerators. In the zero-order branch, only the $v'$ minimization remains. The powers of n in R and S follow directly from replacing $w_0'/w_0$ by $n/A$. The stated Cauchy bounds are sufficient. Exact rational division of the tail majorant by $(1/75)^{35}$ gives less than $1.872\cdot10^{-14}$.

At the end $\sqrt5\exp(-4.9/(4t))\le1.2\cdot10^{-13}(25t)^{20}$ by monotonicity after division by $t^{20}$ and evaluation at 1/25. Substitution with $g>0.6t$ gives $|p|/w^2<0.01357$ and $|d|/w^2<0.472$, with the maxima of the majorants at 1/25. Including the factor $10/t$ yields derivative ratios below 3.40 and 118, respectively. The rational edge checks passed in all four cases. The scaled S estimate remains positive for the order-zero branch since $P_0<-5$ and $\dot z/z\ge20$.

### Same-sign addendum

I also checked [20-same](../attempts/20-same.md) and ran both of its scripts, obtaining the five advertised initial powers and pass counts. With the higher order m first, averaging $G_{12}e^{4i\phi}=ib$ in the mixed term gives coefficients $+nb$ for $u'\bar v$ and $-mb$ for $u\bar v'$. The coefficient of $u\bar v$ is $+mnd$. The Schur correction therefore has the stated sign in $P_0$. At the center $1-\beta\sim(64/5)q^2$ and the unscaled numerator of $P_0$ is $O(q^3)$. This leaves $P_0/z$ bounded. The multiplier for the smaller order produces $-n\beta'$ with the favorable sign. Negative temporal frequencies on the positive-order branch give no interior resonance.

For the tail, the sharper estimate now included in the draft is useful. The coefficient at degree j of A is bounded by $32j^2$, so $|A|<6.4\cdot10^7$ at radius 0.99. This gives $|c|<4\cdot10^{11}$ and suffices for the Y bound. The loss in each coefficient pass is at most $(16/15)2^{488}q^{11987}$ after division by the initial scale. At the end $|\dot\gamma|$ is bounded by $3(1.2\cdot10^{-13})(31.26)/(1-\beta)^2$ at $t=1/25$, less than $4t^8$ there. The majorant divided by $t^8$ increases up to that point. The remaining comparisons use the same action derivative and pass. The combined result applies to at most two adjacent orders, separated by four, per quarter-turn character. No general claim for three interacting orders follows.
