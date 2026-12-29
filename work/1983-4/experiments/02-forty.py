"""Forty and eighty lines in the convention a*x + b*y + c = 0. No third-party modules."""

from pathlib import Path
from runpy import run_path

INNER = [
    (5000, 0, 14864), (5000, 0, -19746), (4857, 1185, 583),
    (4497, 2185, 3596), (4045, 2939, -14469), (4045, 2939, 13075),
    (2939, 4045, 481), (2939, 4045, -4070), (1545, 4755, 13660),
    (1545, 4755, -12645), (634, 4960, 4397), (-391, 4985, 1160),
    (-1545, 4755, 15146), (-1545, 4755, -11797), (-2388, 4393, -4725),
    (-3428, 3640, -7), (-4045, 2939, -20032), (-4045, 2939, 11774),
    (-4505, 2169, 3929), (-4913, 930, 518),
]
NORMALS = [(1975, 313), (1782, 908), (1414, 1414), (908, 1782), (313, 1975)]
OUTER = [(s*a, b, c) for a, b in NORMALS for s in (-1, 1) for c in (-200000, 200000)]



COMPRESSED = [
    (1000000, 0, 14637242), (1000000, 0, -21135436),
    (964932, 262499, 3128671), (939049, 343783, 10101246),
    (809017, 587785, 457798), (809017, 587785, -5330086),
    (587785, 809017, 11694047), (587785, 809017, -15081994),
    (365684, 930739, 1881679), (260535, 965464, 181397),
    (64635, 997909, 11950692), (-56642, 998395, -14593148),
    (-245700, 969346, -5797409), (-376814, 926289, -397783),
    (-563260, 826280, 9936744), (-626350, 779542, 2441393),
    (-809017, 587785, 20592180), (-809017, 587785, -23276788),
    (-932865, 360225, -528613), (-969964, 243250, -724766),
]
MIDDLE_NORMALS = [
    (987688, 156434), (891007, 453990), (707107, 707107),
    (453990, 891007), (156434, 987688),
]
MIDDLE = [(s*a, b, c) for a, b in MIDDLE_NORMALS for s in (-1, 1)
          for c in (-500000000, 500000000)]
FINAL_NORMALS = [
    (996917, 78459), (972370, 233445), (923880, 382683),
    (852640, 522499), (760406, 649448), (649448, 760406),
    (522499, 852640), (382683, 923880), (233445, 972370),
    (78459, 996917),
]
FINAL = [(s*a, b, c) for a, b in FINAL_NORMALS for s in (-1, 1)
         for c in (-50000000000, 50000000000)]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    score = run_path(str(Path(__file__).with_name("04-even.py")))["score"]
    census = run_path(str(Path(__file__).with_name("05-count.py")))["census"]
    cases = [
        (INNER, 6, [69, 136]),
        (INNER+OUTER, 16, [269, 536]),
        (COMPRESSED, 4, [71, 136]),
        (COMPRESSED+MIDDLE, 14, [271, 536]),
        (COMPRESSED+MIDDLE+FINAL, 34, [1071, 2136]),
    ]
    for lines, pairs, counts in cases:
        transformed = []
        for a, b, c in lines:
            # Substitute x -> x+10*y, then orient with positive y coefficient.
            b += 10*a
            transformed.append((a,b,-c) if b > 0 else (-a,-b,c))
        assert score(transformed) == (pairs, counts[1]-counts[0])
        assert sorted(census(lines)) == counts
        print(len(lines), pairs, counts, counts[1]-counts[0])
