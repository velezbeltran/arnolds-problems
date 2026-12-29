# [2002-8](../../../catalog/2002/2002-8.json) · Induction from both ends · 29 December 2026

**Candidate proof of an obstruction.** For a full reversal on $k=2g$
positive lengths at a fixed total, allow *any interleaving* of forward
Rauzy steps from the left or right. Paths to the same labelled order
and terminal height vector preserve the same unordered sums of
consecutive pairs of original lengths, as linear forms in the terminal
lengths. This extends the right-end argument of [11-slices](11-slices.md).
It does not decide if the obstruction survives arbitrary positive
ancestors, nor determine any exact-total limiting density.

## Thresholds and integer levels

Let $u_i,v_i$ be the top and bottom sums before label $i$ of
$\tau=-\Omega^{-1}w$, where $w_i=u_i-v_i>0$ are integer heights.
Write $s=\sum_i\tau_i$. The initial heights are one, and
$\tau=(1,-1,\ldots,1,-1)$. Invertibility and integrality persist by
the elementary congruence $\Omega'=B^t\Omega B$ and $w'=B^t w$
from [11-residues](11-residues.md). Reversing both rows negates
$\Omega$, so this holds for either end.

Choose an integer $h$ between the maximum interior bottom prefix sum
and the minimum interior top prefix sum, inclusive. Omit both endpoints
from the prefix lists. Initially $h=0$ works. For a right top win let
$A,b$ be the last top and bottom labels. Insert $b$ immediately after
$A$ in the bottom row, replace $w_b$ by $w_b+w_A$, and subtract
$\tau_b$ from $\tau_A$. All top prefixes before labels are unchanged.
The only changed bottom prefix before a label is $v_b$, which decreases
by $w_A$. Thus $h$ remains admissible. Swapping rows negates $\tau,h$.
Reversing both rows negates $\tau$ and replaces $h$ by $h-s$ because
each corresponding prefix is translated by $-s$. These symmetries
handle all four steps.

Use levels $(i,j)$ for $0\le j<w_i$. At each interior top gap with
prefix sum $p$ use integer indices $0\le j<p-h$, and at each interior
bottom gap with prefix sum $p$ use $p-h\le r<0$. Empty ranges are
allowed. We give two bijections from the levels to the indexed gaps.
The outgoing bijection uses gaps after labels. The incoming bijection
is the outgoing one for the reversed rows with threshold $h-s$,
thus using gaps before labels and exactly the same indices.

For the outgoing map write $t_i=u_i+\tau_i-h$ and $\sigma=s-h$.
Send $j<t_i$ to the top gap after $i$ at index $j$, and $j\ge t_i$
to the bottom gap after $i$ at index $j-w_i$, with two exceptions.

* At $A$ with $j<\sigma$ use the top gap after $b$ at $w_b+j$.
* At $b$ with $j\ge w_b+\sigma$ use the bottom gap after $A$
  at $j-w_b-w_A$.

For ordinary labels the ranges are exactly the required ones since
$t_i-w_i=v_i+\tau_i-h$. At $A,b$ the thresholds are $\sigma,w_b+\sigma$,
with $-w_b\le\sigma\le w_A$ by the interior inequalities. The two
gaps after these labels have sizes $w_A-\sigma,w_b+\sigma$ on
bottom and top respectively. The rules fill both without overlap.
This proves bijectivity. Compose outgoing with inverse incoming to
make a permutation of levels. Give every level of label $i$ length
$x_i$. Record the unordered list of sums around its cycles.
Initially the arrows pair $1,2$ then $3,4$ and so forth.

## Effect of one step

In a right top win identify old indexed gaps by their **following**
label. The top gaps keep their indices. Bottom gaps keep theirs too
except the gap before $b$, where $r$ becomes $r-w_A$. This leaves
the $w_A$ new indices $-w_A,\ldots,-1$ there. Old levels keep their
indices and the added levels are $(b,w_b+j)$ for $0\le j<w_A$.

Under this identification all old incoming assignments are unchanged.
Indeed the first labels, $h$, and the top prefixes $u_i$ determining
incoming thresholds $u_i-h$ are unchanged. The paired exceptions at
the left use the first top and bottom labels in place of $A,b$ with
parameter $-h$. If $b$ is first on top, its increased height enters
only the bottom index before $b$, changing it by $-w_A$ as required.
It cannot be first on bottom. Each added level has incoming gap before
$b$ at index $j-w_A$, since $u_b-h\le w_b$ from the old $v_b\le h$.

For outgoing assignments the new $\sigma'=v_b-h\le0$. Hence $(A,j)$
now uses precisely the added gap index $j-w_A$ before $b$. The new
level $(b,w_b+j)$ inherits the former outgoing assignment of $(A,j)$.
Indeed the threshold at $b$ remains $w_b+\sigma$. Below it the
top index is $w_b+j$. Above or at it the bottom index is $j-w_A$
before the old bottom successor of $A$, subject to the shift below.
To check the remaining assignments distinguish two cases.

* If $A$ did not immediately precede $b$ on bottom, its old successor
  now follows $b$. The ordinary bottom exits of old $b$ levels now
  have exactly their former exceptional index $j-w_b-w_A$. The old
  bottom predecessor $p$ of $b$ is now last. Its former bottom exits
  have new exceptional index $j-w_p-w_A$ before $b$, exactly the
  prescribed shift. Other exits stay unchanged.
* If $A$ immediately preceded $b$, then $b$ stays bottom last.
  Its bottom exits have exceptional index $z-w_b-2w_A$ at level $z$,
  exactly the shifted old index whether $z<w_b$ or $z=w_b+j$.

Thus one inserts the added level directly after each $(A,j)$.
The new lengths $x_A,x_b$ sum to the old length $x_A+x_b$ of that
level, preserving every cycle sum. Swapping rows reflects levels
$j\mapsto w_i-1-j$ and exchanges top and bottom indices by
$j\mapsto-1-j$. Reversing both rows exchanges incoming and outgoing,
so inverts the permutation. This proves preservation for all steps.

## Why the choice of threshold does not matter

A path does not determine $h$ from its terminal order and heights
alone. For instance from four reversed blocks three bottom wins on
the right or three top wins on the left yield the same reversal and
heights $(1,2,2,2)$, with thresholds zero and one respectively.

Suppose $h,h+1$ both work. At $h$ each top gap contains index zero,
so the levels $(i,0)$ form one consecutive chain in top order.
At $h+1$ each bottom gap contains index $-1$, so the levels
$(i,w_i-1)$ form one consecutive chain in bottom order. Replace
the first chain by the second, shifting all remaining levels $j$
and remaining gap indices down by one. All ordinary assignments
outside these chains correspond since the thresholds decrease by
one. The two exceptional indices also decrease by one.

For the old last level of the chain, $(A,0)$, if $\sigma>0$ its exit
is the top gap after $b$ at index $w_b$. The new last level
$(b,w_b-1)$ exits at $w_b-1$ in that gap. Otherwise the old exit
is the bottom gap after $A$ at $-w_A$ and the new exceptional exit
is at $-w_A-1$ in the same gap. Reversing both rows gives the
identical check for the incoming edge at the start of the chain.
This includes when the chain forms a whole cycle. Its length in
either order is $\sum_i x_i$. Hence all cycle sums are unchanged.
The admissible thresholds form an integer interval, proving independence.

Consequently any two forward paths with the same terminal data have
the asserted identical pair-sum list. For $g\ge2$ its sum of squares
on the unit slice is a nonconstant bounded scalar invariant, so these
path identifications by themselves cannot force angular constancy.
The proof works on the entire set of states admitting a threshold,
including inverse steps between such states. The first issue beyond
it is a path through a state with no admissible threshold.
