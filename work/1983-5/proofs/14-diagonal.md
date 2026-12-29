# [1983-5](../../../catalog/1983/1983-5.json) · Diagonal layers with horizontal polar pairs

29 December 2026. A replacement for the mesh in [11-slices](11-slices.md), with a longer active range. All sign checks below are exact. As in [14-slabs](14-slabs.md), the large parameter $B$ is fixed before sending $t>0$ to zero.

## Construction

Take $e$ a positive multiple of twelve. At an exponent $(i,j)$, $i,j\ge0$, $i+j\le e$, write $r=-i-j$. Use signs $S$ and slopes $s$ indexed in columns $i=0,\ldots,5$ and rows $r=0,1,2,3$.
~~~
+ - + - - +    -3735 -3715 -3695 -1325 6225 6245
- + - + - -    -3795 -3403 -1365 -1345 4904 5004
- - - + - +    -3345 -3323 -3303 -3283 6617 6637
+ - - + - -    -1305 -1285 -1265 -1245 -1225 6325
~~~
Extend periodically with 10000 added to slopes per horizontal period. Set $H(1,r)=0$ and $H(i+1,r)-H(i,r)=s(i,r)$. Each row sums to zero over the displayed range. Put $h(i,j)=B r^2+H(i,r)$, and give $X^i Y^j$ the coefficient $S(i,r)t^{h(i,j)}$. We will slightly raise a few individual heights after the following checks.

For $B$ sufficiently large the triangulation consists of the separate strips between consecutive rows $r,r+1$, each triangulated by merging their slope lists. Indeed, for each unit step in either row the plane through it with the same horizontal slope and touching the other row at its unique minimizing vertex lies strictly below the remaining points for large $B$. No two slopes from the two rows agree. These triangles cover a strip by advancing either end of a joining edge, from its left end to its right end. They are unimodular. There is just the unit triangle at zero in the last strip. No interior edge is radial, since total degrees of its endpoints differ by at most one. The only radial edges are therefore the axis steps. Both axis restrictions split simply by strict convexity (the $X$-axis uses large $B$), and the binary top splits simply by the last degree row. The $X^e$ sign is positive.

By the ordinary triangle calculation in the paper each triangle except those containing an axis step gives a real Morse stationary point of nonzero value. This gives $e^2-(2e-1)=(e-1)^2$ such points. To count projections of $P=0$ onto $X$, each triangle with three distinct ordinates gives one simple regular real projection by the same calculation as in 14-slabs. An interior horizontal edge from $(x,j)$ to $(x+1,j)$ with endpoint signs $a,b$ has its two opposite vertices at $(u,j+1),(v,j-1)$ with signs $c,d$. Set $\xi=-ab$. At the middle of the dual segment divide by $Y^j$. The limiting equation for the edge gives $X=\xi$, and the rescaled logarithmic derivative in $Y$ then gives
$$
              c\xi^u Y-d\xi^v/Y=0 .
$$
The two off-edge terms have equal least slack among terms off this horizontal line by unimodularity, as in the paper. We verify $c\xi^u=d\xi^v$, giving two simple real projections. At $Y=\eta=\pm1$ in these scaled variables the signs of $P_X,P_{YY}$ are $b\xi^x\eta^j,c\xi^u\eta^{j+1}$ respectively by the limiting first and second moments. Only the $e$ boundary horizontal steps remove one triangle each. This proves the full $e(e-1)$ count.

## Sign and boundary verification

On the infinite lattice every ordinary polar triangle and every horizontal pair avoids simultaneous positivity of $P_X,P_{YY}$. Here is a complete check, using the determinant formula of 14-slabs with the actual ordinates.
```python
S = ["+-+--+", "-+-+--", "---+-+", "+--+--"]
R = [[-3735,-3715,-3695,-1325,6225,6245],
     [-3795,-3403,-1365,-1345,4904,5004],
     [-3345,-3323,-3303,-3283,6617,6637],
     [-1305,-1285,-1265,-1245,-1225,6325]]
def slope(i,r):
    return R[r%4][i%6]+10000*(i//6)
def sign(i,r):
    return 1 if S[r%4][i%6]=='+' else -1
def pm(a,n):
    return a**(n%2)
flat = {}
for r in range(4):
    for h in [0,1]:
        for i in range(6):
            z = slope(i,r+h)
            m = next(u for u in range(-12,16) if slope(u,r+1-h)>=z)
            assert slope(m-1,r+1-h)<z<slope(m,r+1-h)
            V = [(i,r+h),(i+1,r+h),(m,r+1-h)]
            W = sorted([(-x-y,x,sign(x,y)) for x,y in V])
            (A,a,_),(B,b,_),(C,c,_) = W
            if A<B<C:
                D = (a-b)*(C-B)+(c-b)*(B-A)
                assert abs(D)==1
                for X in [-1,1]:
                    for Y in [-1,1]:
                        if [s*pm(X,x)*pm(Y,j) for j,x,s in W]==[1,-1,1]:
                            assert X*D<0
            else:
                if B==C:
                    W = W[1:]+W[:1]
                (j,x,l),(_,y,u),(J,p,v) = W
                assert y==x+1 and abs(J-j)==1
                flat.setdefault((x%6,j%4,l,u),[]).append((p%2,v))
for (x,j,a,b),((p,c),(q,d)) in flat.items():
    X = -a*b
    assert c*X**p==d*X**q
    for Y in [-1,1]:
        assert not (b*X**x*Y**j==c*X**p*Y**(j+1)==1)
```

At the right boundary of a strip, restriction to nonnegative $j$ introduces no new interior horizontal edge or change of opposite vertices. In fact the horizontal edge at ordinate $j\ge1$ joins the upper-row vertex of index $x$ to the lower-row vertex of index $x+1$. The two rows still have their preceding and following indices as long as $x\ge1$, since the following indices have ordinate $j-1\ge0$. Thus the merged order giving both triangles is unchanged. At $x=0$ such an edge occurs only if $s(0,r)<s(0,r+1)$, namely in strips $r=1,2\pmod4$. Its preceding vertex is then at index zero of row $r$ and its following vertex at index two of row $r$, since $s(1,r)<s(0,r+1)$. Both signs are negative in either case, so $c\xi^u=d\xi^v$ holds. The number of altered triangles over all strips is $O(e)$, since before clipping the step and opposite index differ by a bounded amount. Therefore the right projections with $P_X<0,P_{YY}<0$ number $e^2/2-O(e)$ or more by the alternation argument of the paper.

## Scheduled slices

Use any finite list of integer levels $n\in4\mathbb Z$ and set
$$
           \beta=B(2n-1),\qquad W=t^{-\beta}/Y .
$$
First let $0<n\le e$. For column $i$ minimize $h(i,j)-\beta j$ over $j$. Writing $s=i+j$, the term proportional to $B$ equals
$$
 B[(s-n)(s-n+1)-n(n-1)+(2n-1)i].
$$
For $i\le n$ this chooses $s=n$ and also $s=n-1$ just when $i\equiv1\pmod6$, since the excess $H(i,1)-H(i,0)$ repeats $(60,0,312,2642,2622,1301)$. A tied column automatically satisfies $i<n$. For $i>n$ take $s=i$. Column minima are strictly convex as functions of $i$ by the increasing row slopes up to $n$ and the growing excess $B(i-n)(i-n+1)$ thereafter. When $n\le0$ only the axis $j=0$ minimizes, still with strict convexity. When $n>e$ only the split top minimizes and again there is strict convexity.

For each selected $0<n\le e$ raise the height of the $s=n-1$ point in column one slightly to break just that tie. All these adjustments are simultaneous, preserving strict inequalities, the other required ties and the whole triangulation. We now have $n/6-O(1)$ ties per such level, all with both neighbors having positive first exponent and positive sign in row $-n$.

No horizontal dual midpoint for an interior edge has second slope $\beta$. Indeed a horizontal minimizing pair can only lie in the axis, or at the lower-ordinate member of a tied column and its right neighbor. The latter pair belongs to a triangle with the other member of the tie at this same slope. Thus the slope is at an endpoint of the dual segment. More explicitly the first slope is fixed by equality on the horizontal edge, and the strict convexity of column minima exposes the whole triangle there. All triangle faces at this second slope come from ties and immediate neighbors. At $W=1$ in their scaled charts the tie cancels. Neither the trinomial nor its logarithmic $X$ derivative can then vanish, since the neighbor has positive first exponent. Hence all projections and ordinary stationary points miss a fixed neighborhood of $W=1$ when $t$ is sufficiently small. This uses the exhausted finite lists of triangle and edge limits above.

At each fixed $W$ in that neighborhood other than one, all column coefficients have nonvanishing leading terms, so all $e$ roots are real simple by consecutive balances. The conclusions hold uniformly in small closed neighborhoods of the chosen endpoints away from one. For the count
$$
 A(Y)=\#\{X:P(X,Y)=0,\quad P_X<0,\quad P_Y>0\}
$$
each pair missing the ties gives the same count on both sides, by simple continuation at that scale and absence of projections. At each tied column $i=1\pmod6$ the coefficient after removing the power of $t$ is asymptotic to $W^{i-n}(W-1)$, and its neighbors are asymptotic to positive powers of $W$ in the sense of having coefficient $+1$. Thus in their individual positive rescalings the roots with predecessor and successor converge respectively to
$$
             -1/[W(W-1)],\qquad -(W-1)/W,
$$
with their derivatives in $W$. For $W<1$ the predecessor root has $P_X<0$ and the successor root $P_X>0$. For $W>1$ these signs exchange, by the parity of $i$. The first limiting root has positive derivative near one, the second negative. With $P_X<0$ the sign of $P_Y$ is the opposite of the derivative in $W$ since $Y$ is positive and decreasing in $W$. Therefore the smaller $Y$ endpoint gains one over the larger at each such tie, giving $n/6-O(1)$ for $0<n\le e$ and zero for the other scheduled levels.

All these properties are open on compact endpoint windows and their intervening gaps as in 11-slices. Near zero and infinity in $Y$ we have simple splitting of the fibers by the axis and top conditions and no forbidden values, after a generic tiny change to avoid stationary and projected ordinates at zero if necessary.
