# [1983-5](../../../catalog/1983/1983-5.json) · Paired graph coordinates at every step

29 December 2026. Candidate improvement of [11-projective](11-projective.md) using the planar height of [14-block](14-block.md) throughout the induction. It gives full reality for both parities, for fixed $n$, with a guaranteed coefficient of order
$$
 \left(\sqrt{(10+\sqrt{67})/32}\right)^n
$$
as $n$ grows. All $O_n(d^{n-1})$ count errors allow dependence on the fixed dimension. The pairing preserves the weighted tests needed for repeated use. The [disjoint triples](15-angular-block.md) remain available at the last step.

## Data and scale choices

Use the weighted tests of 11-projective, with degree $e=2m$ divisible by four. Write $S_k$ for the sum of the two guaranteed leading maximum coefficients on a proper test with $s=0$ and $k$ free variables, over the two definite Hessian signs of the first tail at its Morse center. Require this sum **for each sign of the nonzero center value**, with separate splits allowed for the two signs. The splits are chosen uniformly before receiving the finite lists of tests. One can count a zero-dimensional auxiliary block as either sign and use either lower bound. As before only the full real critical count is required when $s>0$. For $N=3$ the [ternary seed](15-ternary-base.md) has
$$
 T_3=17/48,\qquad S_0=1,\quad S_1=1/2,\quad S_2=3/8.
$$
Indeed its nonzero-abscissa corrections are constant multiples of $1/a(u)$ for the first tail $a(u)$, whose Hessian sign at the Morse center is opposite that of $a$ irrespective of the sign of $a(0)$. The lost zero-abscissa terms are lower order for $k>0$.

For dimension $N>3$ put consecutive pairs on coordinates $1,2$ then $3,4$ and so on. If $N$ is odd end with one univariate term. Use
$$
 P_N=-R^2+\tau P_{N-1},\qquad
 R=1+\sum_{\rm pairs} A B(x/\delta,y/\eta)+\text{optional last univariate term}.
$$
Here $(x,y)$ are successive coordinates, $P_{N-1}$ omits the final variable, and the optional term is the one of 11-projective. Choose pairs from last to first after that optional term, taking $A>0$ sufficiently large, then $\eta>0$ sufficiently small, then $\delta>0$ sufficiently small, separately for each pair. Use $P_{N-1}$ on the induced tests and choose $\tau>0$ small last.

Take $B$ from 14-block with variables renamed so the projection studied there is $x$ and the fiber coordinate is $y$. We use:
* $(m-1)^2$ real Morse points with nonzero values, with at least fractions $3/8,1/8$ of $m^2$ maxima and minima respectively to leading order. The minima come from the bounded chambers off the squared curve.
* $m(m-1)$ regular real Morse projections on $B=0$, with negative and positive $B_{yy}$ in respective fractions $3/4,1/4$ of $m^2$ to leading order. In **each** group $B_x$ splits equally between signs up to $O(m)$. Indeed at the two folds of the lower-degree curve above a line crossing the height curvatures are opposite. Each fold is lifted twice with unchanged curvature and opposite numerator signs. For the remaining leading family, all numerators are negative and the curvatures alternate by simple roots on each original line. Use $x''=-B_{yy}/B_x$.
* Completely split homogeneous top $H$ with $H(0,1)\ne0$.

Make a shear replacing $y$ by $y+\alpha x$ to have $H_y(1,0)=0$, choosing any root of the derivative of the split polynomial $H(1,y)$. This preserves the projection and all sign properties. We have $H(1,0)H_{yy}(1,0)\ne0$. Translate $x$ by a large negative $x_0$, then $y$ by the leftmost root of $B(x_0,y)$ in the former coordinates. Those roots are simple and real by rescaling to the split top. Now $B(0,0)=0$, every chosen projection has positive first coordinate, and every other root of $B(0,y)$ is positive. The coefficient of $y^{m-1}$ in this last polynomial is nonzero. The quotient $B/x^m$ retains $(m-1)^2$ real Morse points of nonzero value by multiplying by $(-x_0)^m$ in neighborhoods of the original stationary points. If $K$ denotes the degree-$(m-1)$ part after translation, then $K(1,w)\ne0$ at each root of $H_y(1,w)$, including zero. The translation adds $m x_0 H(1,w)$ there by Euler's identity.

## Free coordinates and the possible cut within a pair

We verify the usual graph count. For a tail of the sum $R$ after setting preceding free variables to zero, require $(m-1)^q$ real Morse points of nonzero value, where $q$ free variables remain. On solving the first of these $q$ coordinates on $R=0$ require $m(m-1)^{q-1}$ stationary centers for its projection to that coordinate, Morse in the rest, with nonzero solved value. Earlier terms do not interfere since they vanish at zero. For off-surface points only, at the first free coordinate of an actual test, require the full stationary count also for the quotient by that coordinate to power $m$. For no free coordinates use the first tail as denominator. All limits are smooth on sufficiently small fixed neighborhoods of the scaled points.

If no free variable remains but a prescribed tail is present, the first varying pair or last univariate term dominates, giving the first tail raised to $m$ times a nonzero constant. In the weighted version with first tail $a$, division by $a^m$ leaves a constant and a first correction proportional to $1/a$. For a pair starting with its first coordinate this uses $H_y(1,0)=0$ and $K(1,0)\ne0$, taking $\delta$ small after fixing $\eta$. For a pair starting with its second coordinate it uses the nonzero subleading coefficient of $B(0,y)$. Thus the two definite input signs produce opposite definite signs for the ordinary tail of $R$, and one maximum for the weighted negative square across the two signs. An empty tail with no variables uses the constant 1.

For a full free pair use $x=\delta X,y=\eta Y$. In the small-scale limit the remaining sum is $A B(X,Y)+D$, where $D$ is the later sum at $x=y=0$, possibly with parameters. Use every selected Morse point of $D$. At its value $d\ne0$ the stationary points of $B+d/A$, its quotient by $X^m$, and the projections of the zero set persist for large $A$, with the required counts and signs. There are no mixed Hessian terms with the later variables in this limit. On a projection solving $X$, its Hessian is the direct sum of $B_{YY}$ and $D''/A$ divided by $-B_X$. When only $y$ is free in the pair because $x$ was set to zero, use the univariate proof with $B(0,Y)$. In particular the tiny shift $d/A$ moves the root zero off zero, and the reciprocal polynomial has all real roots and no stationary point at zero. A final unpaired variable works identically.

The new case is a final free $x$ in a pair with $y$ the first prescribed tail. Set $a=a(u)$ equal to its value at zero free variables. Take $\delta\to0$ first in the limits, so $y$ becomes $a$ and all later arguments are evaluated with $x=0$. With $x=\delta V/\eta$ and normalization by $\eta^m/A$ the expression tends as $\eta\to0$ to $H(V,a)$. Its $m$ real simple roots are $V=\rho a$ with fixed nonzero $\rho$, giving the required graph centers by the hypothesis on $a$. Its $m-1$ stationary abscissae are simple, all with nonzero values. The parameter Hessian there is $mH(V,a)a''/a$ and the mixed block vanishes. The scalar curvature has sign opposite to $H(V,a)$. Thus for either fixed sign of $a$ all these points are definite for one input Hessian sign, and among them the two curvature signs occur equally up to $O(1)$.

For the weighted version put $X=x/\delta$ and divide by $A X^m$. Use $w=a/(\eta X)$. At each nonzero root of $H_y(1,w)$ the limit after $\delta\to0$ has expansion
$$
 H(1,w)+\eta w K(1,w)/a+O(\eta^2).
$$
The later terms divided by $A X^m$ are $O(\eta^m)$. The correction after eliminating $w$ gives a Morse point in $u$. At the zero root put $w=\eta W$, so $1/X=\eta^2 W/a$. Subtract $H(1,0)$ and divide by $\eta^2$ to get the limit
$$
 \tfrac12 H_{yy}(1,0) W^2 + K(1,0) W/a.
$$
The stationary $W$ is nonzero, with nonzero second derivative. The reduced term is a nonzero multiple of $1/a^2$ and is Morse at the parameter center. These limits give the last weighted point, with nonzero value before subtraction. The coordinates used tend to the required neighborhoods by taking $\delta$ small after $\eta$ in the actual construction.

Thus the ordinary, weighted and projection counts hold. In particular the inverse branches persist in earlier free variables and their first nonzero free coordinate separates different stages. The usual normal elimination and previous tests of 11-projective give exactly the requested list size
$$
 (m-1)^k+\sum_{l=1}^k m(m-1)^{k-l}(e-1)^{l-1}=(e-1)^k.
$$

## Recurrence

For $h\ge0$ write $u_h=(3/8)^h$, $v_h=(1/8)^h$. For proper tests, take the constants
$$
 S_{2r}=\sum_{h=0}^{r-1}4^{-h}
 \left(\frac{u_h+v_h}4S_{2r-2h-1}
       +\frac{3u_h+v_h}{32}S_{2r-2h-2}\right),
 \qquad S_{2r+1}=\tfrac34 S_{2r}\quad(r\ge1).
$$
These agree with the seed where applicable. To verify, first take $k=2r$. Across the two signs of the old tail Hessian its terminal ordinary term contributes one of each sign. A suffix of $h$ full free pairs therefore has definite choices of either sign in fractions $u_h,v_h$ of $m^{2h}$ across the two tests. If solving a preceding $y$, either sign works and the derivative signs split equally. The induced tests have positive center value except for a discarded lower-order branch, so on average receive $S_{2r-2h-1}/2$. Conversion from $m$ to $e$ costs $2^{-2h-1}$. If solving a preceding $x$, the sign of $B_{yy}$ must match the suffix, yielding $(3u_h+v_h)/4$ as fraction. The sign of $B_x$ also splits equally within each class. The average is $S_{2r-2h-2}/2$ and the conversion costs $2^{-2h-2}$. These give the stated recurrence.

For $k=2r+1$, solving the last $x$ gives $S_{2r}/2$, because for each inverse branch $V=\rho a$ the two old signs give both new signs at the same sign of the new center. All earlier solves give one quarter of the even recurrence for $2r$, since the last ordinary critical block supplies about $m/2$ choices of each curvature across the two test signs. This also proves $S_1=1/2$ directly. The sign guarantees throughout are uniform since the signs of the selected limiting data depend only on the input signs and the fixed models. All integer roundings and discarded branches cost $O_N(e^{k-1})$ in each count.

For the full test with $n$ variables, solving the last variable gives $T_{n-1}/2$. For $2\le j\le n$ put $l=n-j+1$. Let $h$ be the number of complete pairs after the pair containing $l$, and $\epsilon=n\bmod 2$. The ordinary suffix after this pair splits into definite fractions $u_h/2^\epsilon$ and $v_h/2^\epsilon$ owing to the optional last univariate term. Then take
$$
 T_n=\tfrac12 T_{n-1}
 +\sum_{j=2}^n 2^{-j-1-\epsilon} S_{n-j}
 \begin{cases}
  u_h+v_h & l\text{ even},\\
  (3u_h+v_h)/4 & l\text{ odd}.
 \end{cases}
$$
For a last full pair with empty suffix only the odd $l$ case occurs in this sum. Both numerator classes then contribute. All previous sign splits are averaged by the solved derivative signs as above. In particular $T_n\ge S_{n-2}/8$ for $n\ge4$ by the $j=2$ term. The no-tail tests and inversion of 11-projective give the required flag, and [11-transfer](11-transfer.md) covers the other three residue classes.

Finally put $E(t)=\sum_{r\ge0}S_{2r}t^r$, $x=t/32$. The odd series is $3E/4-1/4$. Summing the even recurrence gives
$$
 E=1+8x\left(\frac1{1-3x}+\frac1{1-x}\right)(3E/4-1/4)
   +x\left(\frac3{1-3x}+\frac1{1-x}\right)E .
$$
Thus $E=(1-8x+11x^2)/(1-20x+33x^2)$. The smallest positive pole is simple and uncancelled, giving the stated exponential lower bound. The full recurrence is of the same order by geometric summation.
