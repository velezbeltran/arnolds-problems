# [1983-5](../../../catalog/1983/1983-5.json) · Independent audit of fourteen maxima

**29 December 2026.** Reviewed the proposed subsection with SHA-256
f28c93cb80a2bda209561e7727b1d3fdf737c3172e6afb857ffc48bb340d8541,
[the full construction](00-fourteen.md), [the sign script](../experiments/00-fourteen.py)
and the general upper theorem in [the paper](../paper.tex). This is a mathematical audit within the strict local convention of the paper, with no priority claim. I found no blocking proof issue.

## The leading form and arbitrary leading degeneracies

The leading form evaluated at real $(u,r,\theta)$ is
$$
 -u^4/2000000-r^2(r-4u\cos3\theta)^2-16u^2r^2\sin^23\theta.
$$
It is strictly negative off the origin. Even complex singularities at infinity are excluded. In coordinates $s=x+iy$, $t=x-iy$, the leading form is
$$
 H=-u^4/2000000-16u^2st+4u(s^3+t^3)-s^2t^2.
$$
At $u=0$ the last term forces $s t=0$ at a critical point, and $H_u=0$ then forces both zero. At $u=1$ the equation $sH_s-tH_t=0$ forces $s^3=t^3$ and neither can vanish since $H(1,0,0)\ne0$. Choose $\omega^3=1$ with $\omega^2=s/t$ and put $s=\omega w,\ t=\omega^{-1}w$. A singularity would give a common zero of $-1/2000000-w^2(w-4)^2$ and its derivative by Euler's identity and the chain rule. The only candidates $0,2,4$ fail. Thus the three projective cubic equations have no common point at infinity, hence no positive-dimensional component. The Bézout budget is exactly 27 with multiplicities.

For the upper bound on an arbitrary quartic, a chosen finite set of strict maxima persists as at least that many interior maxima under a sufficiently small perturbation on disjoint compact balls with strict boundary inequalities. We can first perturb the leading form to be smooth over the complex numbers. The uniform gradient lower bound outside a ball then allows a generic linear perturbation to give Morse points with distinct values, as in the general theorem. This circumvents any singularities at infinity in the original polynomial. For the negative of the perturbed function the bounded normalized gradient flow controls every critical-free strip, even one unbounded in the spatial coordinates. In particular there can be no uncounted mergers of components at infinity. At most 27 attachments occur. Each minimum adds a component and each remaining attachment merges at most two. The final connected space therefore requires at least $M-1$ remaining attachments for $M$ maxima of the original sign. Thus $M\le14$ also in the unrestricted case.

## Radial count and signs

The stationary angular choices in the polar chart $r>0$ split into three maxima and three minima. At the latter the radial derivative is $4r[A-(r+\sqrt D)^2]<0$. At the former the derivative is $4r[A-(r-\sqrt D)^2]$, with the two distinct positive simple roots stated. These polar points never coincide with an axial point. The mixed $\theta,r$ derivative vanishes, and the mixed $\theta,u$ derivative is accounted for by differentiating along the moving angle. Substitution using $r^2=2r\sqrt D+A-D$ gives the two reduced values $P+A^2+2AD-D^2/3\pm(8/3)A\sqrt{AD}$ and exactly the displayed derivatives.

I independently checked the finite signs in integers. Write $a=3A$, $M=1500000$ and $p=MP'$. Then
$$
 p=-432000000u^2-844000000u-399750000-3750(u-30)^2-3u^3,\quad
 MU=p+10^6[(2u+3)(a+3D)+18u(a-D)],\quad
 V=4D(2u+3)+8ua .
$$
At $u=-9,-3,-1,4,12,30$, the integers $3D(MU)^2-a(MV)^2$ are respectively
~~~
-319827277784473466634
   6484325011740421470
   -230982862377239514
  -6166975978563119424
 277183113629690946240
-6724574748662553000000
~~~
The $U,V$ signs agree with each row. At $-3,-1,0$ I get $p=-1759833669,8646253,-403125000$. The leading signs at infinity use the strict excess $1/500000$ of the magnitude of the negative leading coefficient of $U$ over one third of the positive leading coefficient of $V$. The original script silently converted $D/3$ to floating point. I reported this and checked the repaired script at bcc813933f4b2d795a351c26b23618927db77b369450700bb0d7643674092993. It now uses exact fractions throughout and agrees.

The analytic factors of the norm polynomial give at least eight zeros counted with their individual orders. Common zeros, if present, would add their orders and correspond to distinct radii. The degree-eight budget forces each counted zero to be simple in its own branch. The Schur complement thus proves nondegeneracy. There are 12 off-axis maxima and nine index-two saddles on the larger radial branch, three index-two saddles on the smaller one, and two maxima and one index-two saddle on the axis. This exhausts all 27 complex points and attains the unrestricted bound.

The short subsection already suffices with the general theorem. For clarity I recommended including the angular-minimum sign and the short leading-form argument when integrating it.
