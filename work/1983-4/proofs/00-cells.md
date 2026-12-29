# [1983-4](../../../catalog/1983/1983-4.json) · Cutting out the 520 regions

29 December 2026. **Independent check of the 32-line example.** I get 346 regions of one color and 174 of the other. The difference of 172 attains the proposed upper bound at 32. This check establishes the example, independently of any restriction on splitting the lines into groups. The matching upper bound is a separate theorem in [the paper](../paper.tex).

The [polygon checker](../experiments/00-cells.py) first compares the equations embedded in the article with [the witness](../experiments/02-thirtytwo.py), allowing either orientation and accounting for the side of the equation on which the constant appears. It then checks that the lines are distinct, with nine parallel pairs and 487 distinct finite crossings, all strictly inside the square of radius 27 in the maximum norm.

Split the square by one line at a time. Retain each piece of positive area, adding the intersections with its edges by exact linear interpolation. Convexity ensures each sign choice gives at most one piece. On each cut, keep the current color on the negative side and switch on the positive side. Therefore a piece's final color is the parity of the number of positive evaluations on its interior. At the end recompute that parity from the mean of the vertices. The areas sum to 2,916. All arithmetic here is rational.

Each cut by the next line creates one more region than its number of distinct intersections with previous lines. This is true both for the plane and for the square since every line has a crossing inside and all crossings are inside. Thus the count is 1 + 32 + 487 = 520, and clipping omits no regions. A bounded chamber has vertices among the finite crossings, hence misses the square boundary. An unbounded chamber meets it.

| Color | Bounded | Unbounded | Total |
| --- | ---: | ---: | ---: |
| Blue | 314 | 32 | 346 |
| Gold | 142 | 32 | 174 |

Each bounded blue chamber is triangular. The entire difference thus comes from bounded chambers. Run the following from the repository root. The first command needs only Python 3.10 or later. The second optionally draws the three views using ReportLab. Only this rendering step converts coordinates to floating point.

~~~sh
python3 -B work/1983-4/experiments/00-cells.py
python3 -B work/1983-4/experiments/00-cells.py work/1983-4/arrangement.pdf
~~~
