# [1983-5](../../../catalog/1983/1983-5.json) · Increasing the degree of the outer angular polynomials

29 December 2026. Candidate propagation lemma for the weighted two-scale method of slot 12. We found the recurrence independently. One still needs an initial example at each fixed target degree and a compatible inner polynomial.

Fix odd $D\ge5$. In coordinates $t=x/y$, $z=1/y\ne0$ consider
$$
 F=z^{-D}\left(z^2/(D-2)+zA(t)+B(t)\right).
$$
Suppose $\deg A\le j,\ \deg B=2j+1$, with $1\le j$ and $2j+3\le D$, and $B$ has negative leading coefficient. We can replace $A,B$ by polynomials of degrees $j+1,2j+3$, keeping any finite list of Morse maxima off $y=0$ and gaining at least two more. The leading coefficient of the new $B$ is again negative. The final magnitude of that coefficient is arbitrary by rescaling $x$ positively.

Normalize the leading coefficient of $B$ to $-1$ this way. Set $\lambda=2j+1$, $\sigma=(-1)^{j+1}$, and $p(s)=-(s-\sigma)^2-\epsilon s^2$ with $\epsilon>0$ small. For $T\to+\infty$ add to $A$ the monomial $\eta T^{-1/2}t^{j+1}$ and to $B$ the polynomial $t^\lambda (p(t/T)+1)$. Both perturbations tend to zero on compact sets. Putting $t=Ts,\ z=T^{\lambda/2}u$ and multiplying by $T^{\lambda(D-2)/2}$ gives smooth convergence on compact sets off $u=0$ to the displayed form with $a=\eta s^{j+1},\ b=s^\lambda p(s)$ in place of $A,B$. New points with $s,u\ne0$ escape all old compact sets in the $(t,z)$ chart.

Write $L=\lambda p+sp'$, $k=(D-1)/(j+1)$, $h=(j+1)^2\eta^2$. The angular equation $u a'+b'=0$ gives $u=-s^jL/((j+1)\eta)$. The radial equation $u^2+(D-1)ua+Db=0$ becomes $s^{2j} P(s)/h=0$ with
$$
 P=L^2-hs(kL-Dp).
$$
For $sL\ne0$ a simple root gives a maximum precisely if
$$
 -L P'>0,\qquad \frac{s^j}{\eta}(khs-2L)>0 .
$$
Indeed multiply the Hessian ordered by $u,s$ by the negative scalar $-u^{D+1}$. Its first row becomes $(2u+(D-1)a,-u a')$, so the second inequality says the first diagonal entry is positive. Eliminating $u$ by the angular equation, the determinant of this scaled Hessian is $u a'$ times the total derivative of the radial equation along that substitution. Since $ua'=-s^{2j} L$ this gives the first test.

Take $\operatorname{sign}\eta=\sigma$ and $h$ large. Initially $\epsilon=0$. Set
$$
 \beta=k\lambda-D=D-2-(D-1)/(j+1)>0,\qquad \alpha=\beta+2k.
$$
Then $L=-(s-\sigma)((\lambda+2)s-\lambda\sigma)$ and
$kL-Dp=-(s-\sigma)(\alpha s-\beta\sigma)$.
The simple root $s=\sigma$ of $P$ has $P'(\sigma)=2kh>0$. After perturbation to small positive $\epsilon$ the nearby root has $L<0$. Indeed $L(k-L/(hs))=Dp<0$ there and the factor in parentheses stays positive. The second test holds by $\sigma^{j+1}/\sigma=1$.

At the other root of interest put $s=v/h$. The limiting equation is $\lambda^2+\beta v=0$, so for large finite $h$ a simple negative root persists with $P'>0$ and $L$ close to $-\lambda$. There
$$
 khs-2L\longrightarrow 2\lambda-k\lambda^2/\beta
 =\lambda(k\lambda-2D)/\beta<0.
$$
As $(-1)^j/\sigma<0$, both tests hold here too. Choose large $h$ first, then small $\epsilon>0$ and finally large $T$. This proves the propagation.

At the final degree $j=(D-1)/2$, the terms of weight $D(D-2)$ for weights $(D-2,D)$ in physical coordinates are exactly $y^{D-2}/(D-2)$ and the leading coefficient of $B$ times $x^D$. All other terms have higher weight. Starting in degree $j=1$ with two outer maxima, as proposed by slot 12, therefore suffices for $D-1$ outer maxima. For the full target one still needs $(D-1)(D-3)/2$ inner maxima.

## Joint transition check

I independently checked the following proposed merger of two scales by slot 11. Take $j$ odd, $n=2j+3$, $t=x/y$. On the joint scale use
$$
 G=y^n[B(t)+hyC(t)-y^2E(t)],\quad
 B=-t^{n-2}((1+t)^2+\delta t^2),\quad
 C=t^{j+1}(1+t/c),\quad
 E=(1-t)^2+\rho t^2 .
$$
The positive center in $E$ is convenient for the next reversal. Take $c>0$ small, $\delta,\rho>0$ small and finally $h$ large. The argument only requires strict interior value comparisons on compact boxes with disjoint interiors, since an arbitrarily small generic perturbation after gluing makes all surviving maxima Morse.

1. For $y=w/h$, multiply by $h^n$ to get the limit $w^n(B+wC)$. On $-1<t<-c$, $B>0$ and $C<0$, the positive radial maximum is at $w=-nB/((n+1)C)$ with height proportional to $B^{n+1}/(-C)^n$. At $\delta=0$ multiplying the profile by $c^{-n}$ gives on fixed compact subintervals of $(-1,0)$ as $c\to0$ a positive constant times $|t|^{n(j-1)+n-2}(1+t)^{2n+2}$. Both exponents are positive also for $j=1$. Thus a compact subinterval with a strict interior peak comparison persists.
2. For $y=hw$ divide by $h^{n+2}$ to get $w^{n+1}(C-wE)$. On $C>0$ the positive radial maximum gives the profile $C^{n+2}/E^{n+1}$. It has a peak on $(-c,0)$ by zero endpoints and another near $1$ by the diverging value there as $\rho\to0^+$ and bounded values at fixed flanking points. All radial maxima in steps 1 and 2 can be enclosed in compact positive radial boxes whose two radial faces have values below the selected interior sample, using uniform decay to zero at the left and uniform negativity for sufficiently large $w$.
3. Put $t=h^2 v,\ y=h^{n-2}w$ and divide by $h^{n^2}$. On compact sets in the positive quadrant the limit is
$$
 w^n[-(1+\delta)v^n+w v^{j+2}/c-(1+\rho)w^2v^2].
$$
Its positivity region is nonempty with bounded closure. Indeed $v<1/(4c^2(1+\delta)(1+\rho))$ by the discriminant and $w<v^j/(c(1+\rho))$ by positivity. The function vanishes on the boundary. Thus a positive interior peak comparison on a compact set away from both axes persists. This is a fourth maximum.

For matching to the new outer layer reverse both the ratio and radial orientation by $s=-1/t,\ X=-x$. The degree-$n$ coefficient at $s=0$ is $1+\delta>0$, and the top term in $X^{n+2}$ is $-s^n((1+s)^2+\rho)$. In particular its new pair has negative center, consistent with a later grouped transition. The middle coefficient is divisible by $s^{j+2}$. At angular scale $s=\epsilon u$ and radial scale $X=\epsilon^{-n/2}z$, that coefficient multiplied by $X$ vanishes as $\epsilon^{1/2}$. Terms through degree $j+1$ in the middle and through $n-1$ in the top may consequently be inserted at this scale to supply the previous outer construction with prescribed leading coefficient. They go to zero in the joint chart. This is a local verification, independent of the bookkeeping of the induction.

## Every odd leading count at the terminal step

Provided the inner and previous full stages are available, the final outer layer can be chosen to attain the index bound for every odd leading count in odd degree $D\ge5$. This does not give that bound for cubic polynomials with one real direction.

In the single-step lemma one may in fact always take $\sigma=-1$, leaving $\operatorname{sign}\eta=(-1)^{j+1}$. The near-zero sign depends only on the latter and the sign at the other candidate is now $\sigma^{j+1}/\operatorname{sign}\eta=1$. To replace the newly introduced pair by two real roots, take $p(s)=-(s+1)^2+\epsilon s^2$ instead. The near-zero maximum persists unchanged. Discard the other maximum. The old leading roots remain simple and the two sufficiently distant new ones are simple and real, by rescaling at $T$. With the negative perturbation of $p$ they are simple and nonreal instead.

For the initial cubic stage use [12-outer](12-outer.md) with one real direction and two maxima, or take $A$ a large negative constant and $B$ any completely split cubic with negative leading coefficient. At the local maximum of $B$, use the larger positive solution of $z^2+(D-1)zA+DB=0$. The two diagonal entries of the negatively scaled Hessian are $2z+(D-1)A>0$ and $-zB''>0$, mixed entry zero. This supplies one maximum for the three-root option.

In the joint transition take $\rho$ small negative to gain two real roots and discard only the peak near 1. The large positive scale survives by $1+\rho>0$, and the negative intervals stay free of poles. After reversal, the two simple roots near $s=-1$ stay disjoint from the other leading roots inserted at the tiny angular scale. Thus each new real pair costs only one retained maximum. Only use these changes at the terminal step, since the subsequent induction uses the leading form with a single real root. Attaining $((D-1)^2+1-k)/2$ stable interior maxima suffices by the large-circle index and Bézout after Morse perturbation to force the full real count, without constructing the saddles separately.
