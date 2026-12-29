# [1970-6](../../../catalog/1970/1970-6.json) · Using the short and long directions separately

**Candidate proof.** Combined with the modulated derivative from [17-square](../attempts/17-square.md) and the coordinator's [dual test](../attempts/00-dual.md), the following frame argument gives a sufficient cutoff $\lambda\ge 7\sigma_2^2$. I checked 00-dual at 4fc9bb18 and [17-triangular](../attempts/17-triangular.md) at 163df0ca, including direct recomputation of all entries for the two small shells. Both pass. The directional moment observations in the next paragraph are due to the coordinator.

Use the notation and assumptions of 00-dual, and write $a_e=e\cdot A$, $s_e=s$ for a given direction. Under failure of all index tests the modulated derivative gives $4v\le s(1+d)$, valid also when $v=0$. From 00-dual, $C=2sv-2mn\le 2sv+1/64$ by maximizing $v(1/4-v)$. Also
$$
 \|a_e\|^2=s(1-s)+C-v,\qquad
 \|\nabla a_e\|^2=\mathbb E(1-c^2)^2\le \|A\|^2.
$$
Indeed for the first expand $\frac12\mathbb E[(x+x')^2(1-c)^2]$ as
$(1-s)+(1-s-v)(1-s)+sv+2(m-n)m-2[(1-s)^2+m^2]$.
For the second the extra factor $2(1+c)$ leaves
$\mathbb E[(x^2+x'^2-2cxx')(1-c^2)]$ by symmetry, with first factor $1-c^2$ pointwise. Thus failure of (2) in 00-dual gives the necessary inequalities
$$
 (4-10d-4d^2)s_e^2\le \|A\|^2+d(\|a_e\|^2+1/16).
$$

Normalize the original lattice lengths by $\sigma_2$. Write $a=|k_1|^2\le |k_2|^2=1$ for the two successive short vectors and $0\le b=k_1\cdot k_2\le a/2$. Let $r=k_1-k_2$, $s=s_r$, and $t=b(1+a-2b)/(a-b^2)$ its frame weight. We have
$$
 B=\frac{t}{2-t}=\frac{b(1+a-2b)}{2a-b-ab}\le\tfrac12,
 \qquad |r|^2\le 2(1-B).
$$
Indeed for fixed positive $b$ the weight decreases in $a$, so $t\le 1/(2-b)\le 2/3$. The second bound reduces to $(1-a)(2a-3b-ab+4b^2)\ge0$, immediate from $a\ge 2b$.

For the two short directions $d\le1/7$. The necessary inequality first gives $s_e<1/2$ by $\|a_e\|^2\le\|A\|^2\le1/2$. Hence
$\|a_e\|^2\le 1/4+1/64$ since $2s_e-1<0$. In the frame of $r$ we have $\|A\|^2\le 2s(1-s)$ by the second moment matrix. With $q=s-1/2$ this gives
$$
 s_e\le\sqrt{\frac{1/2-2q^2+21/(64\cdot 7)}{4-10/7-4/49}}
 \le .469-.84q^2 ,
$$
by the tangent in $q^2$ at zero. Decimal constants are exact.

The weighted frame mean equals $1/2$, so $Bq\ge .031+.84q^2$. Thus $q>.07$ by $B\le1/2$, and $B\ge 2\sqrt{.031\cdot .84}>.322$. We conclude $d_r\le2(1-B)/7<.194$. But
$$
 (4-10\cdot .194-4\cdot .194^2)\cdot .57^2>
 1/2+.194\cdot(1/2+1/16),
$$
contradicting the necessary inequality for $r$. This proves the cutoff with the same conclusion and scope as 00-dual.
