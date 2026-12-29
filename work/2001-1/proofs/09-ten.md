# [2001-1](../../../catalog/2001/2001-1.json) · Exact check of ten unnested compact ovals

29 December 2026. **Independent topology certificate.** The simplified example communicated by reviewer 06 from the construction of [reviewer 07](../attempts/07-triple.md) has exactly ten compact components, all regular unnested ovals, and no real point at infinity. This is a lower bound, leaving eleven unresolved.

Set \(t=.201, u=.2, \eta=10^{-7},\rho=10^{-9}\), all exact. Use
\[
\begin{split}
 f={}&(x^3y+xy^3)/3-(t+u)xy^2/2+(tu-1/4)xy-tx^2/2\\
 &-(2u+t)y^4/12+(u^2+2tu-1-\eta)y^3/6\\
 &+((t+u)/2-tu^2+.21\eta)y^2/2+\prod_{j=1}^5(y+j\rho x)/20 .
\end{split}
\]

From the repository root run

~~~sh
python3 work/2001-1/experiments/09-ten.py
~~~

The [checker](../experiments/09-ten.py) directly multiplies the five linear factors over the rationals. It uses [the five-rectangle certificate](09-certify.md) on the exact Hessian, with central half-widths 2 and 3. The sole algorithmic change is the choice of which variable to bisect. Compare the two maximum absolute neighboring differences of the integer Bernstein coefficient array, one per axis, and split in the larger direction, breaking ties in favor of the first axis. This choice affects only termination speed, since each split is an exact dyadic covering and the same leaf tests are retained. No floating-point arithmetic or supplied subdivision tree is required.

The run needed 1,825 bisections and produced 971 strictly signed patches and 859 patches with one regular arc. Both counts sum to 1,830, the split count plus the five initial patches. The five charts together yield ten zero circles. None meets the boundary at infinity. The face tree has a negative exterior and ten positive leaves. This proof uses neither an asymptotic gluing hypothesis nor the signed directional formula. As a separate check, supplying the displayed polynomial after clearing denominators to [10-directions.py](../experiments/10-directions.py) gave 18 simple real saddle directions, no center, squarefree discriminant, no basepoint and a strictly negative leading determinant.

For the original small-parameter construction the separate [09-triple.py](../experiments/09-triple.py) checks the five rectangular sign changes and the exterior angular tests at the earlier coefficients of [07-triple](../attempts/07-triple.md). The two parameter choices should not be mixed. In that script the lower rectangle wall tests use normalized quartic Bernstein ordinates recovered by exact interpolation at \(0,1/4,1/2,3/4,1\). On the upper horizontal walls the quadratic upper bound on the determinant replaces \(z^2+2z\) by its minimum on \([-1/4,1/4]\) inside the negative quadratic term. The wall near \(y=t\) is shifted to \(t-10000\cdot10^{-12}\); retaining \(t\) itself would leave a zero at the midpoint. The direct ten-oval check above needs none of these estimates.
