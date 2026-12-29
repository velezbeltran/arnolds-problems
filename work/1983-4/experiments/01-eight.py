"""All paired directions needed for a 217 chart on either perfect type."""
from collections import defaultdict
from itertools import combinations
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise RuntimeError('Use assertions')

here = Path(__file__).resolve().parent
chambers = run_path(str(here / '01-rechart.py'))['chamber_diagonals']
det = run_path(str(here / '04-thirtysix.py'))['det']
N = 36
pairs = list(combinations(range(N), 2))
tri = list(combinations(range(N+1), 3))


def generate(lines, expected):
    adj = chambers(lines)
    full = (1<<N)-1
    one = {v: [1 << i for i in range(N) if v ^ (1 << i) in adj] for v in adj}
    black = {v for v in adj if v.bit_count()%2}
    assert len(black) == 840 and all(len(adj[v]) == 3 for v in black)
    old = []
    for i, j, k in combinations(range(N), 3):
        d = det(lines[i], lines[j], lines[k])
        assert d
        old.append(1 if d > 0 else -1)

    def blocks(v):
        assert v not in black
        for x in one[v]:
            u = v ^ x
            for y in one[u]:
                if x != y:
                    yield (x, y)
            for y in adj[u]:
                if x & y:
                    continue
                for z in one[u ^ y]:
                    if not z & (x | y):
                        yield (x, y, z)

    move = {v: [(sum(s), s) for s in blocks(v)] for v in adj if v not in black}

    def walks(v, used, gaps, path):
        if used == full:
            if gaps: return
            yield path
            return
        for mask, step in move[v]:
            if used & mask or (not used and not mask & 1):
                continue
            if len(step) == 2 and not gaps:
                continue
            yield from walks(v ^ mask, used | mask, gaps - (len(step)==2), path+step)

    groups = defaultdict(set)
    count = 0
    for start in sorted(move):
        if not start & 1:
            continue
        for path in walks(start, 0, 2, ()):
            count += 1
            r = {i: j for j, u in enumerate(path) for i in range(N) if u>>i&1}
            k = tuple(sorted(u for u in path if u.bit_count()==2))
            assert len(k) == 8
            sign = [1 if start>>i&1 else -1 for i in range(N)]
            extra = [sign[i]*sign[j]*((r[j]>r[i])-(r[j]<r[i])) for i,j in pairs]
            direction = next(v for v,(i,j) in zip(extra,pairs) if k[0]>>i&1 and v)
            groups[k].add(tuple(direction*v for v in extra))
    assert (count, sum(map(len, groups.values())),len(groups)) == expected
    for k, rows in sorted(groups.items()):
        def expand(new):
            new = iter(new)
            original = iter(old)
            return tuple(next(new if c==N else original) for a,b,c in tri)
        merged = (v[0] if min(v)==max(v) else 2 for v in zip(*rows))
        yield expand(merged), [expand(word) for word in sorted(rows)]


# Search hints, with 1-based ids in order of the input type and then
# lexicographic order of sorted double-hit bit masks. The exception
# ids on the left match the original search logs.
exception = {61: 144, 486: 772, 498: 656, 512: 683, 514: 707, 520: 701, 521: 715, 533: 716, 560: 706, 587: 755, 588: 754, 594: 748, 604: 738, 605: 737, 629: 647, 630: 646, 636: 641, 645: 633, 650: 629, 658: 623, 659: 724, 1244: 1318, 1253: 1303, 1260: 1290, 1269: 1276, 1270: 1284, 1275: 1285, 1285: 1294, 1308: 1327, 1309: 1312, 1335: 1357, 1336: 1352, 1343: 1356}
retry = set(map(int, '''1 4 6 7 9 10 11 12 22 24 31 36 42 47 49 52 53 54
66 67 83 84 95 97 101 102 109 113 117 120 124 125 126 127 129 132
133 137 140 141 142 147 153 154 155 158 159 161 162 165 166 168 174 177
179 192 204 207 221 226 228 230 231 244 247 256 263 271 283 286 299 354
361 436 440 449 489 500 503 505 571 575 577 585 589 590 592 596 602 616
617 624 625 626 627 628 630 631 632 634 635 636 637 638 639 640 642 643
644 645 648 649 651 652 653 654 655 657 658 659 660 661 662 663 665 666
667 668 669 670 673 674 678 679 681 682 684 685 686 687 689 690 691 692
693 694 695 696 697 698 699 700 702 703 704 705 708 709 710 713 714 717
718 719 720 721 722 723 725 726 727 728 729 730 731 733 734 735 736 739
740 741 742 743 744 746 747 749 750 752 753 756 759 760 762 763 764 766
767 769 770 771 773 774 777 843 938 963 965 967 970 971 972 983 984 987
991 996 999 1000 1001 1002 1007 1090 1102 1107 1119 1130 1139 1147 1190 1212 1213 1217
1222 1248 1264 1271 1272 1274 1275 1278 1279 1280 1281 1282 1283 1287 1288 1289 1291 1292
1293 1295 1296 1297 1298 1302 1304 1306 1308 1309 1313 1314 1319 1320 1322 1323 1324 1325
1326 1330 1331 1333 1337 1341 1343 1344 1345 1346 1347 1348 1349 1350 1351 1354 1355 1358
1359 1361 1367 1368 1369 1370 1371 1373 1374 1375 1376 1378 1379 1380 1381 1382 1384 1388
1390 1391 1395 1396 1403 1404 1410 1415 1416 1419 1420 1421 1423'''.split()))


def groups():
    for name,expected in [('02-projective36.py',(6624,3312,774)),
                          ('04-thirtysix.py',(5480,2740,649))]:
        yield from generate(run_path(str(here/name))['LINES'],expected)


if __name__=='__main__':
    arg = sys.argv[1] if len(sys.argv)>1 else 'all'
    assert len(exception)==len(set(exception.values()))==33
    assert set(exception.values()).isdisjoint(retry) and len(retry)==319
    assert set(exception.values()) | retry <= set(range(1,1424))
    skip = set(exception.values())
    count = 0
    for i,(row,full) in enumerate(groups(),1):
        if arg=='all' or (arg=='first' and i not in skip|retry) or (
                arg=='retry' and i in retry):
            print(*row)
            count += 1
        elif arg.isdecimal() and i==exception[int(arg)]:
            for v in full:
                print(*v)
                count += 1
    assert count == {'all':1423,'first':1071,'retry':319}.get(arg,count)
    assert count>0
