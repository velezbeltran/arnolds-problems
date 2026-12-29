# [1983-4](../../../catalog/1983/1983-4.json) · Two 36-line types in the gallery

29 December 2026 UTC. Independent provenance and combinatorial check. I compared the three 35-wire words in the [Parpalak–Utkin gallery data](https://github.com/ud1/kobon-solutions/tree/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/data/35) with three integer witnesses. I adjoin the line at infinity to each gallery arrangement. The comparison is of signs of all maximal minors up to reorientations and relabeling. It does not assert equivalence under a linear map of the particular coordinates.

| File under `gallery/data/35/` | Local realization of its projective type | Image of gallery infinity, zero-based |
| --- | --- | --- |
| `35-3bfir97k3kfqb.json` | [04](../experiments/04-thirtysix.py) | 35 |
| `35-23v8sxb37kzab.json` | [04](../experiments/04-thirtysix.py) | 32 |
| `35-9r8ildpjgkof.json` | [02](../experiments/02-projective36.py) and [03](../experiments/03-thirtysix.py) | 5 |

The two types can already be distinguished by counting faces with six edges. The [projective count](../experiments/02-projective36.py) gives 161 for 04 and 162 for 02. Both have 420 triangles. Thus the second type has a prior gallery record even though it differs from the type with the gallery's separate certificate. The seven pairs and affine excess 216 in 03 concern a further choice of affine chart and coordinates. The gallery words by themselves do not certify such a chart.

## Exact comparison

Label the wires from bottom to top at far left. For conceptual rows $(m_i,-1,b_i)$, this orders slopes decreasingly. Put $H=(0,0,1)$. All brackets $[i,j,H]$ for $i<j$ are negative. If $i<j<k$, subtraction of the middle row gives
$$
 [i,j,k]=(m_i-m_j)(m_j-m_k)(x_{ij}-x_{jk}),
$$
where $x_{ij}$ is the abscissa of that crossing. Thus only the order of crossings in each triple matters. The [comparator](../experiments/00-gallery.py) reads the zero-based adjacent swaps in `gens`, checks that they reverse the permutation by increasing inversions one at a time and extracts these signs. It never uses rounded gallery coordinates.

For a proposed image $x$ of $H$ and $y$ of row zero, normalize the sign of the row at $y$ to one by a common reversal if necessary. Choose $o=\pm1$. For every other $k\ne x,y$ put $s_k=o\,\operatorname{sgn}[x,y,k]$ and take $s_x=\pm1$ independently. A global sign $-o s_x$ now enforces all required signs for brackets containing the images of both $H$ and zero. The order of the finite labels is forced by the comparisons $o\,s_i s_j\operatorname{sgn}[x,i,j]>0$. These compare the directions modulo $x$ once they lie on a common half circle starting at $y$. The final test directly checks all $\binom{36}3=7140$ triple signs. The existence checks rely only on successful comparisons. Enumerating both signs at $x$ is essential, as one choice alone misses the third gallery word.

Run with Python 3.10 or later. With no arguments, it checks the local integer inputs alone. For the complete comparison pass the three JSON paths from the pinned tree as arguments. The command prints each matching permutation with the image of infinity last.

~~~sh
python3 work/1983-4/experiments/00-gallery.py
python3 work/1983-4/experiments/00-gallery.py /path/to/gallery/data/35/*.json
~~~

As a separate check I used the [polygon cuts](../experiments/00-cells.py) with the rows of 03, a square of radius $10^9$ and the corresponding count assertions. The 623 distinct finite intersections were inside. The resulting 660 cells split into 186 and 402 bounded regions with another 36 unbounded of each color. All 402 bounded majority regions are triangles. This is a lower bound. It leaves both 217 and 218 to investigate at this stage.
