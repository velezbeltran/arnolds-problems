# [1983-5](../../../catalog/1983/1983-5.json) · Preserving the entire preceding flag

Candidate recurrence now proved in Appendix A of [the paper](../paper.tex), 29 December 2026. No assertion of full reality is made. In even degree $d=2m\ge4$ set
$$
 B_0=1,\qquad B_1=m,\qquad B_2=\binom{d-1}{2},
 \qquad B_N=mB_{N-1}+
 \sum_{j=2}^{\min(N,m-1)}\binom{m-1}{j}(j-1) B_{N-j}
 \quad (N\ge3).
$$
Then there is a polynomial of degree $d$ in $N$ variables with at least $B_N$ Morse maxima. For each fixed $N$ this gives
$$
 M_N(d)\ \ge\ C_N d^N-O_N(d^{N-1}),\qquad
 \sum_{N\ge0} C_N z^N=\frac{1+z^2/8}{(1-z/2)e^{z/2}-z/2}.
$$
The first coefficients starting at $N=2$ are $1/2,17/48,103/384,49/240,3569/23040$. In odd degree use an arbitrarily small degree-$d$ perturbation of the degree-$(d-1)$ construction for the asymptotic estimate.

See Appendix A for the complete proof. The signs matter since old maxima become proper-flag points after a lift. Choose $c_1$ sufficiently negative and $c_i$ sufficiently positive for $i\ge2$, computed at stage $i$ after the hypersurface $Q=0$ has been constructed. Then $u_k\partial_{x_{k+1}}f_N>0$ at every selected point of the proper flag, compatible with the reversed derivatives $r_i=-\ell'(\lambda_i)$ in that appendix. A preliminary choice of alternating signs without a full-points sign invariant did not justify the induction and is superseded.
