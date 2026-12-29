# [1983-4](../../../catalog/1983/1983-4.json) · A restriction on doubling by a thin bundle

**Candidate proof with finite verification, 2026-12-29 UTC.** This concerns the affine ceiling \(U=\lfloor N(2N+1)/12\rfloor-1\). I developed the column search and transposition test. Reviewer 02 contributed the support clustering and repeated-crossing arguments. The approach studies a different ratio from [signed doubling](02-signed.md). For background on composite swaps see [Parpalak and Utkin, §4, pp. 10–11](https://arxiv.org/pdf/2607.29236v1). We derive our normalization below.

## Claim

Let \(m\ge6\) be even. Start with a simple projective arrangement of \(m\) lines, including \(A:y=0\), the old infinity line and \(m-2\) lines \(x=a_j+b_j y\) with distinct \(a_j\) and nonzero distinct \(b_j\). Replace \(A\) by \(m+1\) lines
\[
 y=\delta(\alpha_i x+\beta_i)
\]
with fixed distinct slopes before scaling, no triple crossings and pairwise intersection abscissas avoiding every \(a_j\). For all sufficiently small positive \(\delta\), these \(N=2m\) projective lines cannot attain \(U\) in **any** affine chart retaining all lines. This excludes the proposed 17-line substitution in a 16-line seed for 32. It leaves open bundles with mixed limiting intersections, other arrangements and the unrestricted value at 32.

## Alternating columns

The arrangement is simple for small \(\delta\) by the separation hypotheses. From the [projective loss identity](03-projective.md), equality for \(4\mid N\) requires projective imbalance
\[
 J(N)=N(N-1)/6-1-2d(N)/3,\qquad
 d(n)=n(n-1)\bmod 3\in\{0,2\}.
\]
Indeed the sum of the black excesses over three sides is congruent to \(d(N)\) and can be no larger at equality. Likewise \(J(m)\) bounds the seed imbalance.

Delete the old infinity line to count the same signed projective faces in its affine chart. Use the signs of the product of the other equations with factors \(x-a_j-b_j y\) and \(y-\delta(\alpha_i x+\beta_i)\), and use \(y\) for the old axis. The initial gaps of this odd number of lines sum to zero. Each crossing adds a right-hand sector with sign equal to minus the sign of the product of the two vertical coefficients times the signs of all other factors there. Simultaneous events at different heights involve disjoint swaps. Old crossings away from the axis have unchanged signs since the number of replacement lines is odd. On each old nonhorizontal line the new crossings group near \((a_j,0)\) and contribute the former axis crossing in total. Indeed every new factor restricted to that line is increasing in \(y\), so the signs alternate starting and ending with the old sign.

There remain \(m(m+1)/2\) crossings among the new lines. Label those lines by initial vertical order \(0,\ldots,m\), so they must finish in reverse order. Their swaps split into \(m-1\) columns separated by the \(a_j\). At these crossings the old factors have signs determined by \(x-a_j\) for small \(\delta\). Thus preferred swaps, those contributing the desired sign, alternate by lower slot index within a column, with preferred parity reversing across each column boundary. Reflecting slot order if necessary makes index zero preferred in column zero. This same normalization works after cyclically shifting columns. Move the removed prefix to the end reflecting all its indices by \(i\mapsto m-1-i\). The continuation then crosses the same wire pairs since the full list ends reversed, and the preferred parities still alternate since the number of columns is odd.

If \(k\) swaps are adverse, the necessary estimate
\[
 J(2m)\le J(m)+m(m+1)/2-2k
\]
gives \(k\le m/3+(d(2m)-d(m))/3\).

## Packing the swaps

In each column a preferred swap at index \(i\) must be separated from a repetition by an adverse swap at \(i\pm1\), since otherwise it would cross the same two wires again. Commute each preferred swap back to just after the last neighboring adverse swap, or to the column start if none. This crosses only disjoint swaps. There are \(m/2\) initial preferred slots per column and two further slots per adverse swap, counting nonexistent boundary neighbors as omissions. Call an adverse swap together with its assigned neighbors a block. The omission count is
\[
 h=(m-1)m/2+3k-m(m+1)/2=3k-m.
\]
Hence \(m\equiv2\pmod6\) is impossible. Otherwise \((k,h)=(m/3,0)\) for \(6\mid m\) or \(((m+2)/3,2)\) for \(m\equiv4\pmod6\). There is a column with no blocks or omissions since \(m-1>k+h\). Cut immediately before it and normalize parity as above, transporting the packed word.

## Support count

Use reference trajectories obtained by doing every initial preferred swap in each column and nothing else. Each missing initial swap transposes the two corresponding trajectories. Each block permutes the trajectories in slots \(i-1,i,i+1,i+2\) at the end of the reference column, ignoring out-of-range slots. Indeed common actual and reference swaps transport the discrepancy unchanged. Any extra or absent swap transposes the assignment of physical wires to the affected reference labels.

The final desired assignment is a single cycle on \(m+1\) labels. Two further complete preferred layers would finish the reference reversal, since \(m+1\) alternating layers reverse \(m+1\) wires. Even initial slots move right and odd ones left, pausing once at an endpoint and returning to the reflected position. The two additional layers form a single cycle, as their transpositions taken together use each edge of the path of slots once, joining different components at every step. Conjugating by the reference labeling preserves cycle type. Thus the supports of all discrepancies must together connect all labels, and their product requires at least \(m\) transpositions.

Form one group per block, including in it any omissions of its assigned neighbors. Use the whole indicated slot range for its support, including any unaffected labels there. Make a separate group for each omitted initial swap. Repeatedly merge groups whose reference supports share at least two labels. A group with \(p\) blocks and \(q\) omissions has support size at most \(2p+2\), by induction under merging. Connectivity means the sum of support sizes minus one per group is at least \(m\). Comparing with the total budget \(3k+h\) gives
\[
 \sum_{\rm groups}(p+q-1)\le 3k+h-m=2h.
\]

No full block can remain alone. Indeed a second block in the same column centered at the same index or two slots away shares at least two labels. An omitted initial neighbor also shares two. In their absence the initial preferred swaps at \(i-1,i+1\) are present. Write the initial four wires as \((b,a,d,c)\). Those swaps give \((a,b,c,d)\), and the full block gives \((c,a,d,b)\). The pair \(a,d\) occupies the same central slots before and after the column. The preceding column, where \(i\) is preferred, must have ended by swapping that pair as its last event touching these slots, unless a preferred swap at \(i\) was omitted. This follows by looking at the last adverse swap at \(i\pm1\), or the initial slot if none. Likewise the next column starts by swapping this pair unless its initial \(i\) is omitted. Both swaps cannot occur. Either omission lies in a group sharing both central reference labels with our block. Indeed these two labels occupy the central slots before or after the current reference layer and are in the four-slot support on either side. At the cyclic seam the first column has no omissions, so no merger across the cut is required.

Consequently each group with blocks contributes at least \(p/2\) to the sum. Thus \(k\le4h\), ruling out \(h=0\) and leaving \(k\le8\). If \(k=8\), equality would require four groups of two blocks each and two singleton initial omissions. The two full blocks in each pair must be in one column, since each needs a same-column partner or an attached omission by the preceding argument. Within its column the two blocks can be brought together since blocks in other groups have disjoint slot ranges there. Their product is even on at most six labels and thus needs at most four transpositions, by the cycle formula. The combined product would need at most \(4\cdot4+2=18\) transpositions, less than \(m=22\). This excludes equality.

## Finite remainder

For \(m=10,16\) I checked all packed words with the required budgets using [04-columns.cpp](../experiments/04-columns.cpp). Compile with a C++17 compiler and optimization as in its first lines. The search branches on performing each initial preferred swap or omitting it. After this it can end the column or choose any adverse index and either choice for each assigned neighbor within the remaining omission budget. Only swaps of increasing labels are allowed, since each pair must cross exactly once. The transposition test labels each reference trajectory by its starting slot. From a state with actual wire \(x\) in reference trajectory \(y\), the remaining permutation sends \(y\) to the reference label ending at slot \(m-x\). Its required distance is the number of wires minus the number of cycles, including fixed points. If this exceeds three times the unused blocks plus unused omissions, no completion exists. There is no search cutoff or symmetry pruning beyond the initial preferred parity. I obtained the following outputs (size, recursive calls, completed words), with a smaller positive control.

~~~
4 414 27
10 108941 0
16 5033505 0
~~~

This excludes the remaining two sizes within the stated model.


## A second excluded range, including 19 replacements at 32

Here is a consequence of the same column test and the persistence argument of [reviewer 02](02-thin.md). Retain all separation and scaling hypotheses of the claim, but now take a seed with \(l+1\) lines \(L\cup\{A\}\), including the old infinity in \(L\). Replace \(A\) by \(t\) graphs \(T\), where
\[
 l=12a+1,\quad t=12b+7,\quad b\ge a\ge1,\qquad N=l+t .
\]
Again no chart attains \(U(N)\) for all sufficiently small positive \(\delta\). At \(N=32\) this excludes \(l=13,t=19\) in addition to the preceding \(l=15,t=17\).

Suppose to the contrary that charts attain the bound along a sequence \(\delta\downarrow0\). By the projective loss identity the full arrangement must have black side excess two with black the projective majority, and the chart line \(H\) has \(g=N/4+1\) double hits, all flanked by black intervals. Exactly two black quadrilaterals are cut along diagonals and every other black face is triangular.

Use the same signed sweep with the sign oriented to make the full projective difference positive. There are now \(l\) columns. With \(k\) adverse swaps among the \(t\) graphs, the omission count is
\[
 h=l(t-1)/2+3k-t(t-1)/2\ge0.
\]
The signed contribution of the new crossings equals
\[
 t(t-1)/2-2k
 = (t-1)(t+2l)/6 - 2h/3.
\]
Since both \(N\) and \(l+1\) are two modulo three, \(J(N)-J(l+1)=(t-1)(t+2l)/6\). Thus \(h=0\), and the seed attains its projective maximum in this same sign, with excess two. In particular **no adverse swap can be at either outermost index**, where a neighbor slot would be missing.

Off \(A\) the signs of the new arrangements tend locally to those of the seed, since the replacement count is odd. Every old black face gives a distinct new black face with at least as many sides. Indeed retain an interior witness and a short subsegment of each old side away from \(A\), connecting from within by paths avoiding \(A\). For an old side on \(A\) use a short transverse segment from the interior reaching the first graph, varying the segment to avoid graph crossings. The other old lines preserve the distinctions among the faces, and even two differing only across \(A\) have opposite limiting signs for each graph. Each participating line supports just one side by the pointed-cone description of the faces. Thus equality of the two excesses forces the new quadrilaterals to be inherited, with at most one \(T\) side each. Every diagonal joining opposite vertices of such a quadrilateral has an endpoint involving only \(L\).

Pass to a subsequence with \(H\) through a fixed \(LL\) vertex and tending to a line \(H_0\). No such vertex lies on \(A\), so \(H_0\ne A\). Some double hit must be \(TT\), since otherwise each double hit uses an \(L\) line. More precisely, at most one \(L\) line can participate in \(LT\) hits along the subsequence, as their limits lie at \(H_0\cap A\) and the seed is simple. Without a \(TT\) hit we would have \(g\le(l+1)/2\), whereas \(t\ge l+6\). Every \(TT\) hit tends to \(H_0\cap A\), a finite point whose abscissa is not an old intercept by assumption. Thus no \(LT\) hits occur for small \(\delta\), and all \(TT\) hits lie at a common abscissa after taking the pair labels fixed along a subsequence. These abscissas are constant in the scaling.

At the \(LL\) hits the seed in the same chart has the same two black sectors cut by \(H\), as the crossing is away from \(A\) and the two incident lines are fixed. There are no other seed double hits since \(H\cap A\) stays away from all \(L\) lines. Thus
\[
 \#LL\le U(l+1)-J(l+1)=3a+1,\qquad
 \#TT\ge g-(3a+1)=3b+2 .
\]
Here \(U(s)=\lfloor s(2s+1)/12\rfloor-1\). Since at least two \(TT\) vertices of distinct heights share the same abscissa, \(H\) is the vertical line there. Along it the \(T\) hits lie in one interval disjoint from \(L\). Each \(TT\) hit is an adverse swap because the vertical sectors are black and the sector between the two graphs immediately to the right is white. Between consecutive \(TT\) hits at least two single \(T\) hits intervene. Their number is even by the flanking colors. Zero would cut another black quadrilateral along a diagonal with no \(LL\) endpoint, impossible. Finally at least one single \(T\) hit is needed at either end of this list by the outermost-index restriction. These conclusions concern actual ranks at the simultaneous crossings. Packing in the counting argument merely interchanges disjoint swaps and preserves their indices. Hence \(t\ge4\#TT\ge12b+8\), contradicting \(t=12b+7\).

