# [1983-5](../../../catalog/1983/1983-5.json) · Transferring the signed radial saving

29 December 2026. Candidate lower bound for **both** versions. Use the appendix of [the paper](../paper.tex) at SHA 08493705fae245e6 and the signed fan of [14-radial](14-radial.md) including the extension of [11-wedge](11-wedge.md). It suffices here to keep a finite number of chain lengths. Let
$$
 \omega=\frac{2\log 2-41/30}{\pi^2},
 \qquad 0<\chi<\omega.
$$
With $T$ and $D$ as in that appendix, the lower bound holds with
$$
 \widehat T(z)=\frac{1+z^2/8+(\chi/16)z^3}{1-D(z)}
$$
in place of $T$, with the same order of error for fixed $\chi$ and dimension. In particular $\widehat T_3=35/96+\chi/16$. Passing to leading limits alone one may use $\chi=\omega$. The exponential rate is unchanged. This does not give a general sharp count.

## A plane for one special step

Construct the plane projection input $P$ of degree $e$ as in the paper, replacing only the bulk mesh by the radial fan of degree $e-1$. If necessary reflect as in 14-radial before applying the ordered translation. Raise once to degree $e$ and translate as usual. All the prerequisites for raising apply: the stationary and projection counts are full with nonzero stationary values, the top has both axis coefficients nonzero, and the simply split top chart gives tests 1 and 3 by interlacing. As in the paper no old axis sign is required.


Write $A$ for the number of preferred negative-numerator folds of this plane, $W$ for the number of negative maxima. The old right folds with negative numerator all become such preferred folds after the translation to heights of positive sign. All old negative maxima persist under the small raising perturbation and translation. The last charts of this new plane still have the ordinary projection guarantees by the choice of the raising top. The fan therefore gives
$$
 A+W\ \ge\ (1/2+\chi)e^2-O_\chi(e)
$$
by taking the finite chain cutoff so its limiting lower coefficient exceeds $\chi$.

## A modified three-dimensional projection input

At target degree $b$ choose the largest even $e=2m<b$. Use the ordinary projection construction in dimension three with $Q$ of degree $m$ unchanged and with this special $P$ for the plane of degree $e$. Thus
$$
 R=-Q^2+\tau P(x_1/\delta_1,x_2/\delta_2).
$$
The ordinary counts, signs of height locations and all required tests persist as in the paper. At the $j=1$ intersection step for the projections we retain $mA$ preferred points. The other terms in the lower bound for preferred points, using two sheets and $j=2$, are unchanged, thus give
$$
 b^3\left(2^{-2}U_3+2^{-2}U_2a_1\right)-O(b^2).
$$
In addition there are $mW$ negative Morse maxima in the ordinary stationary count. Indeed in the last-coordinate inverse chart of the affine space, each of the $m$ real simple inverse branches carries the limiting restricted height $P(V_1,V_2)$. Every negative maximum persists, with one extra negative normal direction and the same value sign. This follows by solving for the critical normal variable in the square, then dividing the restriction by $\tau$ as in the paper.

Use the same final degree increases and shifts. These preserve the selected negative maxima. They give the usual power tests and, using standard lower-dimensional inputs, all ordinary guarantees for the proper suffixes. Write $U^*,W^*$ for the resulting counts of preferred projections and negative affine maxima. From the recurrence for $U_3$ we obtain
$$
 U^*+W^*\ \ge\ (U_3+\chi/2)b^3-O_\chi(b^2).
$$
We need no separate improved estimate of $U^*$ and impose no preferred numerator target in this full dimension.

## Final construction

Use this special three-dimensional projection input **only** as $Q$ of degree $b$ in the three-dimensional terminal step at degree $d=2b+O(1)$. In the $j=3$ family we get $U^*$ maxima. Also every one of the $W^*$ points gives a Morse maximum of $-Q^2$ off $Q=0$, persisting under the perturbation. They are disjoint from those counted on $Q=0$. All other families use proper projection suffixes, hence keep their counts. This gives the extra $\chi d^3/16-O_\chi(d^2)$, including after the usual terminal raises and shifts. As always the full affine maxima in this terminal polynomial can now be given positive values by adding a constant.

Above dimension three use only the original projection inputs, with these improved terminal heights in the dimension induction. This replaces $T_3$ by $T_3+\chi/16$ and keeps the same convolution from rank four on, as claimed.

## Optional amplification in all ranks

The same argument accepts the larger interval
$$
 0<\chi<(2\log 2-41/30+1/70)/\pi^2
$$
using also the two-step chains of 14-radial. There is a separate amplification in the numerator series, which works with either interval.

Define $L_1=0,\ L_2=\chi$, and
$$
 L_r=L_{r-1}/2+L_{r-2}/8\qquad(r\ge3).
$$
For a special projection polynomial of degree $b$ and dimension $r\ge2$, let $U^*$ be the preferred count, $A^*$ its negative-numerator part, and $W^*$ the number of negative affine maxima. We can impose simultaneously
$$
 U^*+W^*\ge (U_r+L_r)b^r-O_r(b^{r-1}),
 \qquad A^*+W^*\ge (a_r+L_r)b^r-O_r(b^{r-1}).
$$
Here the implicit constants may depend on $\chi$. Keep all unsigned simultaneous tests and the height-side conditions of the paper. Unless specifically requested otherwise the proper affine suffixes and initial last charts have the usual projection guarantees. Rank two was shown above. At rank three the proof above gives both inequalities since every preferred projection at an intersection has negative numerator, and we only discard the usual half of the two sheet contribution in the second inequality.

For the induction step in rank $r\ge4$, keep the normal $Q$ of rank $r$. For $P$ take the special rank $r-1$ input, requesting the special rank $r-2$ inequalities also in its last chart of the whole top. This is possible because the final degree increase in the construction of $P$ uses an independent raising polynomial in one dimension less. There choose the special input of rank $r-2$, with its own standard smaller charts. This affects no full-space counts inherited by persistence from before the final increase. Nor does it affect any other initial last chart, since these come from the standard smaller charts. Only the ordinary simultaneous tests, and no signed estimate, are needed on the proper affine suffixes of this particular $P$. In constructing the rank $r$ output itself we again use ordinary external inputs in the final degree increase unless a special one is requested for its use in a higher dimension. Thus the choices quoted here are consistent by induction.

The $j=1$ contribution now gains $L_{r-1}/2$ by the same lifting of negative maxima. For $j=2$ the standard plane suffix of $Q$ has both preferred and opposite projections in numbers $m^2/2+O(m)$, by alternation and the common sign of its projection heights. In the corresponding projection chart the negative-numerator preferred points of the rank $r-2$ input pair with preferred projections as in the paper. In the ordinary stationary chart the height has limit $b(w)^e E(V)$ in the notation of the paper (here $b(w)$ denotes the solved coordinate). Each negative maximum of $E$ pairs with every **opposite** projection, since $b(w)b''(w)>0$ and $e$ is even. This gives a negative maximum before and after normal elimination. Hence we gain $2^{-2}U_2 L_{r-2}=L_{r-2}/8$ in both inequalities. Other intersection charts and both sheets make their usual contributions. All estimates lose only $O_r(b^{r-1})$ by dimension induction and the ordinary bounds for $Q$.

In every terminal rank $n\ge3$ take the special projection input of that rank, with standard proper suffixes. The full-space projection family and off-square points together gain $2^{-n}L_n$ in the leading coefficient. Thus the stronger terminal series is
$$
 \frac{1+z^2/8+\dfrac{\chi z^2}4\left(\dfrac1{1-z/4-z^2/32}-1\right)}{1-D(z)}.
$$
The new numerator is analytic and positive at the old dominant singularity and the leading exponential rate is unchanged.
