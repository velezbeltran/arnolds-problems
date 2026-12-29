"""Count the 32-line regions by exact polygon cuts. Optional vector PDF.

Run with Python 3.10+. With no arguments this is a certificate only.
To draw the diagram, include the desired PDF output path as one argument.
"""
from ast import literal_eval
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
from runpy import run_path
from sys import argv

if not __debug__:
    raise ValueError("leave assertions enabled")

here = Path(__file__).resolve().parent
source = (here.parent/"paper.tex").read_text()
rows = literal_eval(source.split("cases[32] = ", 1)[1].split("]", 1)[0]+"]")
lines = run_path(str(here/"02-thirtytwo.py"))["LINES"]
assert len(lines) == len(rows) == 32
for (a, b, c), (u, v, w) in zip(lines, rows):
    assert (u, v, w) in ((a, b, -c), (-a, -b, c))

R = 27
vertices = set()
parallel = 0
for (a, b, c), (f, g, h) in combinations(lines, 2):
    det = a*g-b*f
    if not det:
        assert a*h != c*f or b*h != c*g
        parallel += 1
    else:
        x, y = Q(b*h-c*g, det), Q(c*f-a*h, det)
        assert max(abs(x), abs(y)) < R
        vertices.add((x, y))
assert parallel == 9 and len(vertices) == 487


def twice_area(p):
    return sum(x*v-y*u for (x, y), (u, v) in zip(p, p[1:]+p[:1]))


def cut(p, line):
    a, b, c = line
    lo, hi = [], []
    for (x, y), (u, v) in zip(p, p[1:]+p[:1]):
        s, t = a*x+b*y+c, a*u+b*v+c
        if s <= 0:
            lo.append((x, y))
        if s >= 0:
            hi.append((x, y))
        if s*t < 0:
            z = s/(s-t)
            point = (x+z*(u-x), y+z*(v-y))
            lo.append(point)
            hi.append(point)
    return lo, hi


def on_boundary(point):
    return max(map(abs, point)) == R


r = Q(R)
cells = [([(-r, -r), (r, -r), (r, r), (-r, r)], 0)]
for line in lines:
    nxt = []
    for p, color in cells:
        for sign, side in enumerate(cut(p, line)):
            if len(side) < 3:
                continue
            assert twice_area(side) > 0
            nxt.append((side, color ^ sign))
    cells = nxt

assert sum(twice_area(p) for p, _ in cells) == 8*r*r
assert len(cells) == 1+len(lines)+len(vertices)
freq = Counter()
by_size = Counter()
for p, color in cells:
    x = sum(x for x, y in p)/len(p)
    y = sum(y for x, y in p)/len(p)
    vals = [a*x+b*y+c for a, b, c in lines]
    assert all(vals) and sum(v > 0 for v in vals) % 2 == color
    freq[color, any(map(on_boundary, p))] += 1
    by_size[color, sum(point in vertices for point in p)] += 1
count = [freq[c, False]+freq[c, True] for c in (0, 1)]
assert count == [174, 346]
assert count[1]-count[0] == 32*65//12-1
print("finite vertices", len(vertices), "parallel pairs", parallel)
for c in (0, 1):
    print("color", c, "bounded", freq[c, False], "unbounded", freq[c, True],
          "vertices per region", {j: m for (k, j), m in sorted(by_size.items()) if k == c})
print("total", count, "difference", count[1]-count[0])


def diagram(path):
    # ReportLab is used only for the optional visual, after the proof checks.
    from reportlab.pdfgen.canvas import Canvas
    from reportlab.lib.colors import HexColor

    w, h = 1140, 930
    ink, detail, line = "#132E49", "#4E6573", "#B8C8CB"
    colors = ("#F5D49B", "#164F61")
    doc = Canvas(str(path), pagesize=(w, h), invariant=1)
    doc.setTitle("A sharp arrangement of 32 lines")
    doc.setAuthor("Arnold problem 1983-4 | Research notes")

    def label(text, x, y, size, font="Helvetica", color=ink, right=False):
        doc.setFillColor(HexColor(color))
        doc.setFont(font, size)
        (doc.drawRightString if right else doc.drawString)(x, h-y, text)

    def panel(left, top, size, extent, name, subtitle, cx=0, cy=0):
        doc.saveState()
        doc.translate(left+size/2, h-top-size/2)
        box = doc.beginPath()
        box.rect(-size/2, -size/2, size, size)
        doc.clipPath(box, fill=0, stroke=0)
        t = size/(2*extent)
        doc.setFillColor(HexColor(colors[0]))
        doc.rect(-size/2, -size/2, size, size, fill=1, stroke=0)
        doc.setFillColor(HexColor(colors[1]))
        for poly, c in cells:
            if not c:
                continue
            region = doc.beginPath()
            for i, (x, y) in enumerate(poly):
                f = region.lineTo if i else region.moveTo
                f(t*float(x-cx), t*float(y-cy))
            region.close()
            doc.drawPath(region, fill=1, stroke=0)
        doc.restoreState()
        doc.setLineWidth(.75)
        doc.setStrokeColor(HexColor(line))
        doc.rect(left, h-top-size, size, size, fill=0, stroke=1)
        label(name, left, top+size+23, 14, "Helvetica-Bold")
        label(subtitle, left+size, top+size+23, 13, color=detail, right=True)

    label("ARNOLD  1983-4     /     DISCRETE GEOMETRY", 46, 41, 12, "Helvetica-Bold", detail)
    label("A sharp arrangement of 32 lines", 44, 90, 40, "Times-Roman")
    label("9 parallel pairs    /    487 crossings    /    520 regions", 46, 121, 17, color=detail)
    for x, c in [(743, 1), (868, 0)]:
        doc.setFillColor(HexColor(colors[c]))
        doc.rect(x, h-80, 16, 16, fill=1, stroke=0)
        label(str(count[c]), x+24, 84, 31, "Helvetica-Bold")
        label("regions", x+24, 107, 14, color=detail)
    label("172", 1086, 84, 31, "Helvetica-Bold", right=True)
    label("difference", 1086, 107, 14, color=detail, right=True)

    panel(46, 150, 692, 2, "Central view", "4 units across")
    panel(774, 150, 320, 27, "All crossings", "54 units across")
    smallest = min((p for p, c in cells if c), key=twice_area)
    assert len(smallest) == 3 and all(z in vertices for z in smallest)
    cx, cy = (sum(w)/3 for w in zip(*smallest))
    panel(774, 522, 320, .0025, "Smallest blue triangle", "0.005 units across", cx, cy)
    for color, width in [("#FFFFFF", 4.5), ("#BA2920", 2.5)]:
        doc.setLineWidth(width)
        doc.setStrokeColor(HexColor(color))
        doc.circle(392+173*float(cx), h-496+173*float(cy), 12, stroke=1, fill=0)
    label("Each color has 32 unbounded regions. The other 314 blue regions are all triangles.",
          46, 908, 16, color=ink)
    label("Exact count by rational polygon cuts", 1094, 908, 13, color=detail, right=True)
    doc.showPage()
    doc.save()


if __name__ == "__main__" and len(argv) == 2:
    diagram(argv[1])
