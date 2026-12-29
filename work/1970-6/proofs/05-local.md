# [1970-6](../../../catalog/1970/1970-6.json) · Primary comparison and assembly audit

29 December 2026 UTC. **Pass as a sufficient test**, subject to the stated sector estimates and to a separate negative sign certificate. Checked [16-local](../attempts/16-local.md) 2dc05f4250ff7986 and [16-six](../attempts/16-six.md) 5f330dc731b7c5be against [17-cross](../attempts/17-cross.md) ae2443ecad872248, 16-collars, 16-adverse and 18-passage, 18-local, 18-tied, 18-six. I checked how (1) and (2) of 17-cross apply, including origins, index conventions, absolute row errors and normalization. I treated their estimates as inputs. I did not certify the final finite sign test here.

## Geometry and synchronization

At the most adverse corner the minima for $\kappa,D_0$ exceed .85024, .53378 and $A<2.223$. Even dropping the factor $l^3$ gives $C<4.391$. Using $D_0<.67$ and $A>2$ gives $Q>2.53\cdot10^{-6}$. Also $e^{-.85\pi/.192}<9.12\cdot10^{-7}$. The uniform ratio bound applies from the first order on. For $\log(q/Q_n)$ the preliminary exponential bound from the collar makes the relative error less than .001, so $x\le .81Q_n^2$ follows from $2\kappa/A<.796$, then (3) of 16-collars with $Q_n>e^{-15n}$ suffices. The limiting power law here uses the small collar on both sides.

The mixed product chart remains valid through the new range. On the enlarged rectangles the small coordinate is less than .000005, so $|c|<.408$ even allowing $10^{-8}$ extension of a large coordinate. The first and mixed derivative bounds in 18-passage have room there. The derivative of each critical coordinate is at least $.94e^{-.251}>.73$.

The two signed critical arguments differ from the model arguments by at most $e^{.5}q^2$ each by removing the opposite $f$, and the mixed remainder for position is at most $q^2$. Composing the inverse charts costs at most 2 per coordinate, within $10q^2$. The derivative $dw/d\log |X|$ differs from the density by at most $4q^2$, hence the relative error in $w$ is below $5q^2$. At the chart endpoint the smaller coordinate has modulus $4q^2$, giving the stated log mismatch. The curved section comparison uses $\sin\theta\ge D_0$ and the vertical one uses $|\cos t-k|\ge.25\kappa$ outside the chart. Adding the regular, endpoint and chart allowances gives less than $2200q^2$ up to a turn on the first order. The accumulated shifts for all four passages fit $30000Q^2$, and $.0565\cdot30000<1700$. The common radial rescaling to $\rho$ costs at most $4\rho(e^{110Q^2}-1)$ by the axis Lipschitz bounds. Using the section clocks outside .179 permits the constants in 18-passage with margin. For disk exclusion, even at physical radius .17 the critical exponential radius is at most $.17e^{.22\cdot.17}<.177$. The curved radius is monotone through $|\beta|=.085$, beyond which the horizontal separation alone is at least .17 until the section. The vertical radius is monotone on each half-arc. The other endpoints stay away by the lifted arc formulas.

## Energy and first moments

The angle at the positive turn has cosine $-h/(\kappa A)$ and that at the negative turn the opposite. At the two vertices the positive pairings agree up to a rotation. Changing the sign of the outgoing ray gives the other model, and switching the parity of the initial edge changes the relative phase by $-1$. This proves the angular cross cancellation, also with a straight model. Radial and angular gradients pair to zero by reflection in the disk center.

The root midpoint is at distance $>.559$ from a cusp and the half log-root separation is $<.26$ in the near-branch comparison. The Hessian estimate follows from $2\pi\epsilon+10\epsilon^2<1$. At the rim $14(Q/R)^2<9\cdot10^{-9}$. In the harmonic replacement, after the exact degree-one cancellation, the terms with $m\ge3$ have integrated leading bound on $y\ge1$ of $16t^2/[.75m(m-2)]$. The sum over odd $m$ is finite by telescoping. The $b^m$ terms and $y\le1$ cost less than $t^2$. Even using $100t^2$ per half, the rim error integrated over $2L_0$, trims at most $6t^2$ times 40 and tails $40t^2$ give error below $2\cdot10^{-6}$ after multiplication by $B_0/(4\kappa^2)$. This suffices for .0001.

For the geometry of opposite rays, $D_0^2\le.4375$, $|c|\le.19+.824(.085)<.261$, so the angle coefficient works out below .0554. Averaging the complex densities costs the old real average plus at most
$\epsilon(.14+.22^2)r^2+1.04\epsilon^2(.22)^2r^2/2$, which retains both .30 and .19. The individual log error $.22r$ gives radial displacement less than $.25\rho^2$ on the stated small range. Combining it with the angle error fits $.3\rho^2$ per ray. The linear turn radius is at least $.87\rho$ by the sine of the angle and at least $(1-1/36)\rho$ above $6Q$. The perturbation there retains $.95\rho$ up to the small cutoff.

Writing $a=.0004$, my bounds per half before the prefactor were as follows. The decimals here and below are rounded outward or given with spare slack.

* Through $6Q$ the cost is at most $(14/Q+100)(10.5+12\log6)Q^2<.00182$. Through $a$ thereafter use $6.6a+22Q+30a^2+1200Q^2\log(a/(6Q))<.00274$.
* From $a$ to .10 integrating the stated displacement and Lipschitz product gives less than .00113. Thereafter the displacement is below $1.85\cdot10^{-9}$, the monomial variation is bounded by summing $8\min(2,m\delta)/m^2$ with $\delta=2\cdot10^{-9}/R$, and the angular kernel error fits $5\cdot10^{-8}$ for each replacement. Use the intermediate rim point on a segment leaving the disk. The stated $10^{-5}$ covers this portion. The phase and density cost is at most $20(1800+6)Q^2\log(.179/Q)<10^{-5}$.
* The log cutoff shift costs below .00177. The two critical and straight replacements cost at most $2(1.04)[7(Q/(.99a))^2+10^{-8}\log(R/(.99a))]<.00153$. The averaged weights use opposite row signs on odd potentials. The bound on angular differences follows by reflection of the Poisson kernel and the phase angle below $\pi/3$ as in 18-local. The assembled upper bound at $k=.19$ is below .1514.
* For the critical moment difference, the additional inner ray cost is at most $3.3a+15a^2+55.8Q+540Q^2<.00156$. Replacing the same outer paths on the two rows needs no cutoff change to physical radius. The unbounded linear comparison does require subtracting the common straight kernel as in 18-local. In its exchanged integral the log changes in $u,v$ give normalized bound
$2(1.17)\epsilon^2[10(.25+.35)+3.9/2+2\pi(.25+.175)]<25\epsilon^2$. The .21 bound after restoring factors is valid.

For the radial rows the two incoming parity signs at vertex $\eta$ equal $\eta$, and the outgoing ones are $-\eta$. Integration by parts gives the factors $(-\eta,i\sigma)/8$ on the differentiated ray, consistent with the stated radial gradients. My radial-radial, radial-angular and critical angular-radial upper bounds were .00722, .03035 and .325. The core allowance in the second includes $.24(20)a$, the angle displacement times 100 integrated in log radius, and the outside replacement. The log errors comparing the two angular rows on radial functions sum to at most
$1.2a+24Q+2Q^2(11/a+450\log(.179/a)+.55/a^2)+.24a<.00079$ per half. Their contribution with eight prefactors $B_0/(8\kappa)$ plus the phase and length allowances fits .022. This uses antipodal cancellation of the whole linear turn, including the plateau.

## Taylor cancellation and projection

The cell and inverse-square arguments give fewer than 23553 modes and sum below 41, so the four polynomial bounds hold including the scalar Laplacian. In the chart the principal subtlety is the sign of the shorter ray phase. For a longer incoming leg $j$ use
\[
 (\pm i)^j e^{i\epsilon\log(C_j/u)}.
\]
The companion from $j'$ is
$(\pm i)^{j'} e^{-i\epsilon\log(C_{j'}u/q^2)}$.
The ratio is independent of $u$, unity at $q=Q$ and within $220\epsilon Q^2$ of unity at $q$. For a longer outgoing leg exchange the roles. This uses the cyclic ordering on the actual side and $C_j C_{j'}=C^2$. The log measures on the two radii agree in absolute value and $u$ from $q$ to the cut covers the missing short critical tail in reverse radius. No orientation minus sign occurs in the time measures.

Specifically, splitting $M_j$ at radius $q$ and integrating by parts on each piece gives an ordinary time integral on the main part, tails with the vertex values subtracted, and endpoint terms with the vertex values alone divided by $i\epsilon$ in dimensionless units. The latter terms cancel up to $220\cdot7Q^2$ at each junction. Thus the Taylor comparison really is of
$Y(O+z_1+z_2)-Y(O+z_1)-Y(O+z_2)+Y(O)$
at vertex $O$, bounded by $12400 |z_1||z_2|\le49600q^2$, before the $10q^2$ displacement. Uniformly $\log(.33/q)<12.1$. Taking phase error $1800Q^2$ against the actual value of modulus 7, shorter-leg phase error against at most 14, density error $5q^2$, mixed and displacement errors, endpoints and the missing small tail costs below $800000Q^2$ per half. On the outer segment $4.3(20\cdot154+7\cdot1800)+7(2000+100)<83000$. Even the stated larger allowances yield $8\cdot10^6Q^2/(4\kappa)<.000039$.

For the harmonic subtraction on each Fourier exponential the two Parseval identities follow from $|(\exp(ip\cos\theta))''|^2=p^2\cos^2\theta+p^4\sin^4\theta$. Summation to order 100 on the harmonic gradient costs at most $10|K|$, and on the Hessian at most $\sqrt{200\cdot3/8}|K|^2$. The factorial tail for $p\le12.8$ is negligible even after division by $p^2$. The odd part vanishes at the origin. The entire Taylor parallelogram stays in the disk when its four corners do, by convexity. On the trimmed interval the two leg lengths have product exactly $Q^2$, and the endpoint estimates cover both signs of the cosine of their angle. The displayed aggregate projection bound is below .000072, the radial one below .000002.

## Higher orders

Taking the four-point inverse when rows $b,c$ vanish gives $m_{j+2}=-m_j$ and $\sum|m_j|^2\le8\eta^2$. Angular tent widths sum to 1 between adjacent rays, below the smallest angle. At $Qe^{-2}$ the individual density discrepancy is below $1.4\cdot10^{-7}$ and twice the angular displacement below $1.3\cdot10^{-8}$, so the stated rescaling suffices. With $\int g^2=4+2/3$, $\int(g')^2=2$, the summed factor is below $.05442\eta^2$. The radial cross term vanishes before rescaling by antisymmetry. Afterwards the gradient difference norm is bounded by $10^{-6}\sqrt{.055}\eta$, giving the claimed cross bound. Orthogonality to angular potentials follows by the model trace support.

For $n\ge2$ the half-leg bounds in the indicated units can be checked from
$4(154)Q_2/.003<7.7\cdot10^{-7}$,
$132Q_2/Q<.000122$, and
$1.12e^{16}(Q_2/Q)^2<.00000843$.
The last uses angular gradient at most
$(.8661)(.066)\sqrt{5+.0565^2} B/r$.
The $4000nQ_n^2$ displacement term is negligible there. For the exterior angular error use
$1000\sqrt{42000}\,Q_2\log(11/.05)<.0000042$
at $n=2$, decreasing after normalization. The radial leading term $20e^{-14}<.0000167$ uses that active radii start far beyond $Q_n$. The sum at the stated allowances multiplied by $8/(4\kappa)$ fits .0005. The normalized section errors are negligible even with $n^2$ growth before the geometric decay.

The last bump radii are well inside both the plateau and $Qe^{-8}$, and their signed product coordinates exclude all other levels by quadrant and successive scale ratio. Their normalized lower integral exceeds
$.998[.30(1-.001/.32)-2.04(.15)^2/.32]/(4d)>.03$.
The energy factor $2.001\pi(.0005/.03)^2/V$ is less than .000039. In the diagonal norm with weights $(.012,.0003,10^{-8})$ the sum of the squared dual norms of $\sqrt{.055}\eta$ and $\sqrt{.00004}B$ is below .796. Twice the mixed losses fit the remaining slack. In the reference-polynomial case only the energy cross term changes polynomial, so a common bound for both polynomial norms suffices.

## Assembling the test

The Fourier radius of $Lf$ is at most 21, so the whole $Y_0$ belongs to every allowed test space. The two principal disks and the secondary disk are disjoint by the vertex positions. A Hessian bound of 3 gives energy displacement at most .0384 on the largest disk, precluding the other family's resonances. Use $T$ of 17-cross for the first annulus resonance, since the disk resonances start at secondary index 2. Row six uses $n$ on the polynomial only, exactly as in (2) of 17-cross.

I expanded the real quadratic form with $D$ linear in its second argument. The $GB^*/1.002$ term paired by $B$ contributes $1.002x^2$, the sixth penalty similarly $1.002t^2$. The projection paired with $\xi$ has the same sign as $D(U\lambda,\xi)$. The first five diagonal comparison losses are bounded by $.3201P^2+.836PS+.016S^2+14.03H^2$. The mixed Young test requires
$.00043^2/.001+.00035^2/.001+.003^2/.027<.000641<.001$.
My weighted sums for the remaining four deductions are $.51508,7.35829,1.99574,9.1804$ rounded up. Thus the claimed coercivity and invertibility follow.

For $Y-Y_0$, take $x+z$ as the common polynomial bound. The two corrections have disjoint support, and the secondary one pairs with $\xi$ by at most $154xj\sqrt{\pi/V}\cdot2\cdot10^{-8}$. The second bound for $j^2$ follows since $4/(.36\cdot12.3)+2\cdot10^{-8}/(.36\cdot7\cdot10^{-7})<.983$. The energy cap of 4000 is loose even on the secondary series by $L<18$, $\sigma\ge.555$, $1/\epsilon<14.55$. Taking $A=ig$ for $W_{\rm fl}=-iL$ gives $W_{\rm fl}A=p$. The sign of the $i\omega g$ term in the dual expansion is thus positive. With centered lifts the non-log part of $Z$ is below $16\pi$, and the log coefficient is below 12. The .050 tail bounds give cost below $7.91\cdot10^{-7}$. After including all the displayed Young and dual losses, the coefficients beyond $\|\xi+U\lambda\|_D^2$ are bounded above by $.028,.006,13.4,1.00001,.000004,.000005$ on $P^2,S^2,H^2,t^2,x^2,z^2$ respectively. These fit the stated margins. Maximizing the remaining real quadratic in $\lambda$ gives the displayed sign test.

The density invocation is valid although 18-resonance states stronger global monotonicity hypotheses. Here all regular resonance roots are simple on the collars. The intermediate extrema and centers are below the first resonant period, so their neighborhoods have no such roots. Only these facts are needed in the regular-band step, and at graph ends the logarithmic asymptotics and derivative limits follow by (2)–(3) of 16-collars and the secondary root expansion. For transferring strict negativity the displayed dual upper bound with fixed trial is itself continuous in the output $H^1$ norm, so one may apply it directly to approximating smooth outputs.

Finally $\sin(.0241)+.75\sin(.0482)-.06\cos(.0482)>.00030$, $\cos(.0241)>.99970$, $T\le .78+.06(.0482)<.783$ and the lower bound on $\ell$ exceeds 1.08116. The upper bound on $\tan^2 z$ is below .0005811 and the lower threshold exceeds .0005934. Thus the omitted corner is covered by strict local negativity. The map in $t_*$ covers the target by the root bound of 17-cross. The extra interpolation region does not receive a sign inference from this argument.
