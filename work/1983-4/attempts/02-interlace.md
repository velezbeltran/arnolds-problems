# [1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 · Finite interlacing certificates

**Candidate lower bounds.** Applying the balanced doubling argument of [the paper, even half-size](../paper.tex) to different initial projective arrangements gives the following values. No optimality or subsequent interlacing claim is made.

| Seed size $q$ | Projective excess $J$ | Final size | Lower bound for $M(2q)$ |
|---:|---:|---:|---:|
|16|39|32|167|
|20|61|40|261|
|22|76|44|318|
|24|91|48|379|
|26|106|52|444|
|28|125|56|517|
|30|144|60|594|
|34|186|68|764|
|42|286|84|1168|
|46|344|92|1402|

Run `python3 work/1983-4/experiments/02-interlace.py` from the repository root. The [verifier](../experiments/02-interlace.py) checks the seed hypotheses by integer arithmetic. The first source of rows is [05-count.py](../experiments/05-count.py), using $(m,b,1)$ for slope-intercept data. For sizes absent there we use [04-even.py](../experiments/04-even.py) with rows $(100A,-C,100B)$ from $Ax+By=C$. The projective maps stored in CHARTS replace the first two entries by the indicated linear forms. For $28,42,46$ the DIRECT lists supply independent integer rows. I found them by starting with approximate interlacings of the corresponding 05 examples, varying both angles and offsets to satisfy triple signs and interlacing, and rounding. The numerical search and preservation of the original triple signs are unnecessary for verification.

Write the resulting lines as $ux+vy+wz=0$ with $v>0$. Every pair crosses in the affine chart $z=1$, and each cross product annihilates only its two defining rows. In a vertical sweep the signed count starts at $1$ for even $q$. Each crossing contributes minus the sign of the remaining product because both vertical derivatives are positive. The verifier evaluates all remaining factors at the cross product multiplied by its last coordinate, a positive rescaling of the affine representative. This signed count has absolute value $J$. As the infinity line splits regions of alternating signs in equal numbers, the projective excess is also $J$.

On the transversal $z=0$ the angular parameter given by $\tan t=-y/x$ has values $u/v$. The finite separating columns are the $q-1$ roots of $\operatorname{Im}(1+iX)^q$, since $q$ is even. The verifier proposes brackets using floating point and proves by integer evaluation that all brackets are disjoint and each changes sign. Degree $q-1$ proves exhaustiveness. The counts below the brackets and at or below their upper ends certify one hit per gap, including the two outer gaps separated by the infinite column.

Rotate the angular coordinate on the transversal to put one hit at infinity, with separating columns now $\gamma+j\pi/q$ modulo $\pi$. This is a projective change on the transversal, extendible to the plane with the line of that hit as the new infinity. In fact choose the denominator to be its defining form, scaling the numerator on the transversal correspondingly, then use the transversal form as second affine numerator. A shear along the transversal avoids vertical lines. The balanced construction in the paper uses only simplicity, the absolute excess, and strict interlacing at this point. Either choice $\alpha=\gamma$ or $\gamma-\pi/q$ gives the same separating columns with opposite parity labels. Thus one can select the sign matching the seed. The projective excess increases by $\binom q2$, then the antipodal chart adds $q/2$, giving $J+q^2/2$ as tabulated.

**Status.** Locally rerun with all assertions passing. Independent replication and any upper bounds at the listed sizes remain separate questions.

## Direct improvements by keeping paired directions

The [paper](../paper.tex) gives a direct 32-line realization with excess 171. For 40 lines the [integer list and verifier](../experiments/02-forty.py) give
\[
 267\le M(40)\le269.
\]
In detail, the equations in the verifier are $ax+by+c=0$. The first twenty lines have six parallel pairs and 136 versus 69 regions. The last twenty add ten paired directions with normals near equally spaced midpoint angles. Together they have sixteen parallel pairs and 536 versus 269 regions. Thus $3\Delta=801=\binom{40}2+40-3-16$, attaining the affine inequality for this number of pairs. The upper endpoint follows from the paper's general bound. This does not establish whether fewer parallel pairs can improve the count.

Run `python3 work/1983-4/experiments/02-forty.py`. I checked both sizes by the vertical sweep of [04-even.py](../experiments/04-even.py) after shearing and independently by the sign-vector census of [05-count.py](../experiments/05-count.py) in the original chart. For discovery I used the projective triple signs of the 20-line example in 04-even.py, looking for an order on a transversal with six favorable vertices. I optimized the directions and offsets numerically with paired normals at even multiples of $\pi/20$ and remaining normals in intervening open gaps, keeping the origin inside all six strips. Rounding these lines and adjoining the outer strips gave the recorded integers. The verification uses no approximation or assumption about that search.

For 80 lines the same verifier gives 2136 versus 1071 regions, with 34 parallel pairs, proving $M(80)\ge1065$. The list starts from a different 20-line configuration with four pairs and excess 65. In the discovery optimization I kept the remaining normals closer together, alternating the upper and lower halves of their allowed gaps, in order to fit two rounds of additional strips as in [04-shared-axis](04-shared-axis.md). The intermediate 40 lines have fourteen pairs and excess 265. Again the actual certificate consists only of integer rows and the two exact counts. Extending this particular gain to arbitrarily many rounds remains unresolved.
