# [1970-6](../../../catalog/1970/1970-6.json) · Certified real signed nome inversion

29 December 2026. Auxiliary calculation for the equal-wave period problem, using the identities and strict monotonicity of [16-nome](16-nome.md). Conditional on a successful return with assertions active, [05-nome.h](../experiments/05-nome.h) gives signed nome and physical angular frequency within one last unit each. Use 64-bit long, C++20 with GMP C++ headers, link with -lgmp. The routine is nome05::compute(c,p,phi,q,speed), with c an int and the four others signed long long, in units $2^{-58}$, the last two passed by reference.

Write $c=0,1,-1$ for the three center labels, $\delta=1$ at $c=0$ and $-1$ otherwise. Use $0<p\le25$, $|\phi|\le.221$, and set
\[
 l=\cos\phi,\quad E_c=3\cos((2\pi c-\phi)/3),\quad
 X=|E_c+l|e^{-p},\quad Y=\delta E=X-\delta l,\quad G=X^{1/3}.
\]
Here $|E_c+l|>.29$ by $\cos(\phi/3)\ge1-.074^2/2$ and $|\sin(\phi/3)|\le.074$ in the triangle formula, so $X>3\cdot10^{-12}$. For the two theta constants $A,B$ at signed $q$ of 16-nome put
\[
 H=3B^4-A^4,\quad D_*=[4(9B^4-A^4)A^8]^{1/3}.
\]
Then $D_*>0$, $\Omega=3ABG/D_*$ and $Y D_*-3GH$ vanishes precisely at the desired $q$, being positive to the left and negative to the right by the monotone inversion of 16-nome. This comparison is regular also when $E=0$.

## Rounding details

The internal scale is $S=2^{196}$. Below a unit is $S^{-1}$. Products divided by $S$ and integer quotients lose less than one unit each. All large arithmetic is GMP integer arithmetic and the integer cube root is floored. The square test certifies the embedded $\sqrt3$. The Taylor routine uses $|x|\le25/32$ or $|x|\le.221$ for trig. The calls use arguments exactly representable at this scale except for the $\phi/3$ division, with error at most one unit. For the rounded argument, the power multiplier has error at most one unit. By induction each term error is at most $4i+1$ units at step $i$ (the previous term has size at most two and the multiplier modulus at most one). At early termination the true term has size at most $193$ units, so the omitted series is bounded by $193$ units by the factorial ratios. Otherwise the full Taylor tail costs below one unit since $2S/49!<1$. Including argument error each initial series costs below $10^4$ units. The five squarings then cost less than $4\cdot10^5$ units combined including input error, using $2.01$ per propagation and one unit per squaring. Therefore $X,Y$ have errors under $2^{23}$ units by the displayed formulas, and $G$ under $2^{48}$ units since $(3(2.9\cdot10^{-12})^{2/3})^{-1}<2^{25}$, with room for the floor (indeed the derivative is below $2^{24}$).

The secant and bisection calculations merely suggest a candidate. Its certification checks both test points $z=q_{\rm cand}-s\,2^{-128}$ for $s=\pm1$ in $[-.93,.93]$. The theta routine sums the signed squares at $-z$ or $-z^3$, using odd powers to advance by one square. Its argument has at most two units of error. The squared multiplier thus costs at most five, the odd power at step $j$ at most $2+6(j-1)$ and each square-index power below $15000$ units by summation through 48 steps (all rounded powers have modulus at most one). Early stopping at a term of magnitude at most four units gives a tail at most $15004/(1-.93)$ units before doubling by geometric domination. At full length $\smash{S(.93)^{49^2}/(1-.93)}<1$. The error in each theta sum is therefore less than $\varepsilon=2^{30}$ units. On the tested real segment both theta derivatives are below $5000$ in absolute value by $6\sum_{n\ge1} n^2(.93)^{2(n-1)}$. Thus both values throughout the bracket are enclosed by the final evaluations enlarged by $2^{-112}$ in real units.

For the signed test $s(YD_*-3GH)>0$, the code lowers $sY$ by $\varepsilon$ units and chooses $d$ as the sign of that lower bound. It lowers $dD_*$ by using $B-d\varepsilon$, $A+d\varepsilon$ in the difference and $A-d\varepsilon$ for the eighth power (integer units), adding one to the integer cube root if $d=-1$. Here the root scale is $S^4$. It raises $sH$ using $B+s\varepsilon$, $A-s\varepsilon$ in the formula for $H$ — see the sign check below.

Indeed $h-m$ in the code uses precisely these shifted arguments. The product $sGH$ uses $G$ raised by $2^{48}$ units if $s(h-m)>0$ and lowered otherwise. All positivity conditions needed in these calculations follow from the explicit guards and the theta product. Thus successful strict tests bracket the true root. The output uses the widened bounds for $A,B$ throughout that bracket, applying the formula $3ABG/D_*$ monotonically in each separate occurrence and using lower and upper integer division. The integer frequency endpoints have gap at most one by check. Returning the upper endpoint and the nome candidate rounded to nearest gives the promised errors.


The optional deterministic sanity test invokes the routine at 100000 points, with no external reference values. It checks the internal certificates and sanitizer, not universal termination. In the experiments directory, add local GMP include/library paths if needed.

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all 05-nome-test.cpp -lgmp -o /tmp/nome05
    /tmp/nome05

Successful completion gives no output and exit status zero.
