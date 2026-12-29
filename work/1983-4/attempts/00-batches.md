# [1983-4](../../../catalog/1983/1983-4.json) · Parallel translations with an absolute incidence constant

29 December 2026 UTC. **Candidate improvement** of [04-translations](04-translations.md) using its sine choice, the [pencil formula](01-translations.md) and independent random priorities. For each line $i$ write $d_i$ for the number of its finite vertices of multiplicity at least three. One simultaneous displacement of equal absolute distance on all lines can raise the signed excess by at least
$$
                       \frac1{100}\sum_i\sqrt{d_i}.
$$
This distance can be arbitrarily small. There is no bound required on the multiplicities. The separate parallel-class gains of 01-translations can then be added. This is an estimate for removing degeneracies, not the unrestricted maximum.

## Reduction and order

The only input from geometry is the exact gain polynomial
$$
 F(x)=\sum_i c_i x_i+\sum_{e\in\mathcal E}a_e\prod_{i\in e}x_i,\qquad
 |a_e|=(|e|-2)/2,
$$
with $x_i=\pm1$. Each set $e$ contains the labels through a multiple vertex and has size at least three. Two distinct such sets meet in at most one label, and $d_i$ counts sets containing $i$. The argument works for arbitrary linear coefficients. The clustering below was also found independently by reviewer 04, including the use of a uniform shift on a logarithmic scale.

Give the labels independent uniform points in $(0,1]$. Set $\rho=\exp(-4)$ and $z=1-\rho$. Independently take $R$ with density $1/(4R)$ on $[\rho,1]$. Use successive batches
$$
              (R,1],\qquad (\rho r,r]\quad (r=R,R\rho,R\rho^2,\ldots).
$$
Discard empty batches. Each set contributes to the analysis only at the batch of its final labels. This is a procedure for selecting signs. All geometric displacements are applied simultaneously.

For a given set of size $m$, let $k$ be the number of its labels in its last occupied batch. For $1\le j<m$,
$$
 \Pr(k=j)=\frac14\binom mj z^j\int_0^1 r^{j-1}(1-r)^{m-j}\,dr
          =\frac{z^j}{4j}.
$$
Indeed all other labels of the set must be in $(r,1]$ and summing the shifted integrals over the successive ranges of $r$ gives the stated integral. The first batch can give only $k=m$ if it is last. Thus $\Pr(k=m)\ge z^m/(4m)$ as well. Conditional on $k$ the last labels are a uniform subset of that size by exchangeability.

## Assignment within a batch

Condition on the priorities and on all earlier signs. For each completed set discard the labels already assigned, absorbing their signs into its coefficient. The remaining sets still meet pairwise in at most one label. Independently mark each fresh label with probability $p=1/6$. Choose all unmarked fresh signs independently and uniformly. For each marked $i$ let $\mathcal S_i$ consist of the reduced sets of size at least **three** in this batch with unique mark $i$. Use independent marked signs given the unmarked ones with means
$$
 \sin\left(t_i\sum_{f\in\mathcal S_i}
       \operatorname{sgn}(a'_f)\prod_{j\in f\setminus\{i\}}x_j\right),
 \qquad t_i=1/(2\sqrt{d_i}),
$$
where $a'_f$ includes the absorbed signs. Use zero mean when $d_i=0$. The products entering one mean are independent uniform signs since their supports are disjoint and nonempty. Hence every fresh singleton term, including every original linear term at its batch, has conditional mean zero after averaging fresh signs.

For $k\ge2$ and surviving labels $e_*$ of an original $e$, the expected contribution is at least
$$
 |a_e|\,c(k)\sum_{i\in e_*} d_i^{-1/2},\qquad
 c(k)=\mathbf1_{k\ge3}\frac25 p(1-p)^{k-1}-\frac{(k-1)^2}{2}p^k .
$$
To verify the estimate, condition on all fresh marks. With one mark $i$ and $k\ge3$ the gain divided by $|a_e|$ averages to $\sin(t_i)\cos(t_i)^{|\mathcal S_i|-1}\ge 2/(5\sqrt{d_i})$. This follows from $\sin t\ge t-t^3/6$, $\cos t\ge1-t^2/2$ and $|\mathcal S_i|\le d_i$. When $k=2$ and one label is marked the gain averages to zero because the other sign does not occur in that mean. Likewise any non-full marking with zero or at least two marked labels gives zero, since the fresh unmarked signs of the set do not occur in the means for its marked labels.

For a fully marked $e_*$ we use the minimal even collection estimate of 04-translations, with **$k$** taking the place of the pencil multiplicity. This applies also at $k=2$. Expand each of the $k$ sines by the exponential product. A surviving term selects an odd number of supports at each label $i$, contributing a factor at most $t_i$ per support, and every unmarked variable must occur an even number of times. All supports have size at least two, are distinct, and each variable appears in at most $k$ of them.

Each surviving family partitions into minimal nonempty even collections by successively removing one. Each such collection has size at least three. For fixed first support and size $j$ there are at most $(k-1)^{j-1}$ possibilities. At each proper prefix take the first variable of odd current multiplicity, and choose another support in the collection containing it, with at most $k-1$ choices. Minimality guarantees that this rule continues until the collection is complete.

If all $\sqrt{d_i}\ge k-1$ on $e_*$, charge each minimal collection to a first support having largest $t_i$ within it. There are at most $d_i$ possible starts at $i$. The sum of the absolute weight bounds of the minimal collections is therefore
$$
 W\le \sum_{i\in e_*}d_i\sum_{j\ge3}(k-1)^{j-1}t_i^j
   \le \frac{(k-1)^2}{4}\sum_{i\in e_*}d_i^{-1/2}.
$$
Summing over all nonempty subfamilies of minimal collections gives the upper bound $\exp(W)-1$, even after dropping the disjointness condition. The expected sign product has absolute value at most $\min(1,\exp(W)-1)\le2W$. If some $\sqrt{d_i}<k-1$, the stated bound for $2W$ on the right is at least one, so is still a valid absolute bound on the expected sign product. The probabilities of unique and full marking yield $c(k)$.

## Absolute constant

Put $c(1)=0$. Averaging over priorities, an incidence $i\in e$ contributes at least $d_i^{-1/2}$ times
$$
               \frac{m-2}{2m}\,\mathbb E[k c(k)] .
$$
This uses only the symmetry of the last subset in the single set $e$. The lower bounds within each batch are uniform in the earlier signs. For $k\ge3$, $c(k)>0$ since the negative-to-positive ratio $\tfrac54(k-1)^2/5^{k-1}$ decreases from $1/5$. The first values are
$$
 (c(2),\ldots,c(7))=
 (-1/72,\ 1/27,\ 91/2592,\ 121/3888,\ 275/10368,\ 779/34992).
$$
For $3\le m\le6$ use $\Pr(k\ge3)\ge5/8$, $\Pr(k=2)\le1/8$ and $k c(k)\ge1/9$ on $3\le k\le6$. Thus the factor displayed above is at least
$$
            \frac16\left(\frac5{72}-\frac1{288}\right)>\frac1{100}.
$$
For $m\ge7$, $z>49/50$ by the exponential series, so the factor is at least
$$
   \frac5{56}\left(\sum_{j=3}^7 (49/50)^j c(j)-1/72\right)>\frac{11}{1000}
$$
by direct rational substitution. Summing over incidences and taking one sign choice at least as good as its expectation proves the claim.
