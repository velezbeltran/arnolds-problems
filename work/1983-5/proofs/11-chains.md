# [1983-5](../../../catalog/1983/1983-5.json) · A simultaneous form for degree transfer

29 December 2026. Candidate input to the multidimensional extensions of [14-axis](14-axis.md). This proves all stationary conditions on the homogeneous form in consecutive coordinate charts with a range of monomial weights. No polar condition on this form itself is asserted.

## The form

In $n$ variables let $s_0=0$, $s_n=d$ with $d\ge1$. For $0<\theta\ll1$ put
$$
 J_d(x)=\sum_{0\le s_1\le\cdots\le s_{n-1}\le d}
 a_s\,\theta^{w(s)}\prod_{i=1}^n x_i^{s_i-s_{i-1}},
 \qquad
 w(s)=\sum_{i=1}^{n-1}s_i^2-\epsilon\left(\sum_{i=1}^{n-1}s_i\right)^2 .
$$
Sum over integers, take $a_s$ real nonzero and arbitrary, and $\epsilon>0$ sufficiently small depending on $n,d$. Restrict to any consecutive interval of $q+1$ coordinates ($q\ge1$), setting all others to zero. Normalize the last coordinate of that interval to one, and write $z_1,\ldots,z_q$ for the remaining coordinates in order. The affine chart has $(d-1)^q$ real Morse points with nonzero coordinates and values. Upon dividing by $|z_1|^\beta$ with $\beta<0$ or $\beta>d$, it has at least $d(d-1)^{q-1}$ such points. The same statements hold reversing the order. These guarantees are simultaneous for any finite list of weights. For intervals of length one the restriction to the unit vector is nonzero by definition.

## Proof by chains of unit steps

Restriction fixes the earlier cumulative coordinates at zero and the later ones at $d$. Reversal replaces each free cumulative coordinate by $d$ minus its reflected partner. Thus in the interval chart the lifting function differs from the same formula in $q$ variables only by affine terms. For nonzero chart coordinates put $u_i=z_i/z_{i+1}$ with $z_{q+1}=1$. Then the monomial of cumulative exponent $s$ in this interval is $u^s$ and $z_1=\prod u_i$.

Choose a weakly increasing base vector $b$ with entries among $0,\ldots,d-1$. Choose a permutation $\pi$ of $1,\ldots,q$ for which equal base entries are incremented from the rightmost to the leftmost. The vertices
$$
 s^0=b,\qquad s^l=b+\sum_{i\le l} e_{\pi(i)},\qquad 1\le l\le q
$$
are admissible and form a unimodular simplex. The affine interpolant $c+g\cdot s$ of the lifting function on these vertices is strictly below the lift at every other lattice point. For $\epsilon=0$, the slack is $\sum (s_i-b_i)(s_i-b_i-1)$, at least two off the unit cube. Use finiteness to keep this positive for small $\epsilon$. On the cube the part $-\epsilon(\sum s_i)^2$ has successive strictly decreasing increments along the chain. Among subsets of a given size, the initial segment uniquely maximizes the sum of interpolated increments. The correct value depends only on subset size, so every other vertex has strictly positive slack.

Consequently under $u_i=\theta^{-g_i}v_i$, after removing a common scalar the limiting polynomial is the sum over the chain alone. Convergence is smooth locally off all coordinate planes, also after including the weight. Different chains have different slopes $g$ by strictness, so the corresponding compact neighborhoods off those planes separate in the original coordinates.

For weight $\beta$ write $r=\beta(1,\ldots,1)$, taking $\beta=0$ for the ordinary test. Let $h_l$ be the barycentric coordinates of $r$ in the chain. Provided all $h_l$ are nonzero there is a simple critical point. Indeed choose the signed $v_{\pi(l)}$ so that
$$
 v_{\pi(l)}=\frac{h_l\,a_{s^{l-1}}}{h_{l-1}\,a_{s^l}}.
$$
The term values are then proportional to the $h_l$, so their sum is nonzero and all logarithmic derivatives vanish. The logarithmic Hessian, up to this same scalar, is $\sum h_l(s^l-r)(s^l-r)^\top$, with determinant $\prod h_l$. To see this last equality take the matrix with columns $(s^l,1)$ and multiply the diagonal matrix of $h_l$ on the left by that matrix and on the right by its transpose. The determinant is unchanged by unimodularity and the required Hessian is the Schur complement of the last entry one. Thus each point persists by the implicit function theorem.

Finally the word $(w_1,\ldots,w_q)$ with $w_i=b_{\pi(i)}$ can be arbitrary in $\{0,\ldots,d-1\}^q$. Sort it to recover $b$ and use the right-to-left tie rule to recover $\pi$ uniquely. The coordinates are
$$
 1-\beta+w_1,\quad w_2-w_1,\ldots,w_q-w_{q-1},\quad\beta-w_q .
$$
For $\beta=0$ require adjacent letters to differ and the last letter nonzero, giving $(d-1)^q$. For the stated exterior weights only the adjacency condition remains, giving $d(d-1)^{q-1}$. This proves the claims.

