"""Pipe 02-ranks40.py output here. Reuse the exact checker in 01-nine.cpp."""
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import subprocess
import sys
import tempfile

if not __debug__:
    raise RuntimeError("Keep assertions enabled")

data = sys.stdin.buffer.read()
assert sha256(data).hexdigest() == 'b7544541f319400f403c97120319546322ee71623847ddf6abdad96d261b89bb'
lines = data.splitlines()
rows = [bytes(1+int(x) for x in row.split()) for row in lines]
ids = {r: i+1 for i, r in enumerate(rows)}
assert len(rows) == len(ids) == 248
ts = list(combinations(range(41), 3))
idx = {t: i for i, t in enumerate(ts)}
images = []
for r in [0, 5, 10, 15]:
    for e in [1, -1]:
        a = [e*j+2*r-(e < 0) for j in range(20)]
        p = [j % 20 for j in a]+[20+(r+e*j-5*(e < 0)) % 20 for j in range(20)]+[40]
        assert sorted(p) == list(range(41))
        signs = [(-1)**((j//20) % 2) for j in a]+[1]*21
        op = []
        for i, j, k in ts:
            x, y, z = p[i], p[j], p[k]
            parity = (-1)**((x > y)+(x > z)+(y > z))
            op.append((idx[tuple(sorted((x, y, z)))], e*signs[i]*signs[j]*signs[k]*parity))
        images.append(op)

# Iteration counts in thousands for finding positive dependencies.
# All success decisions are made by the integer checks.
schedule = {
    16: {151, 117, 180, 193, 203, 216},
    20: {8, 9, 23, 33, 46, 103, 108, 124, 144, 148, 181, 184, 189, 208, 226, 228},
    40: {105, 106},
    80: {224},
}
seen = set()
tests = []
for i, row in enumerate(rows, 1):
    if i in seen:
        continue
    pair = {ids.get(bytes((row[j]-1)*v+1 for j, v in op)) for op in images}
    pair.discard(None)
    assert len(pair) == 2 and i in pair and not (pair & seen)
    seen.update(pair)
    depth, chosen = next(((d, j) for d, s in schedule.items() for j in sorted(pair & s)), (12, i))
    tests.append((chosen, depth))
assert len(tests) == 124 and seen == set(range(1, 249))

source = Path(__file__).with_name('01-nine.cpp').read_text()
for old, new in [
        ('n=33;', 'n=41;'),
        ('cases<25;', 'cases<124;'),
        ('bool opt(){', 'int depth; bool opt(){'),
        ('it<=140001;', 'it<=depth;'),
        ('it%5000==0', '(it==depth || (depth==12000 && it==6000) || (depth==16000 && it==8000))'),
        ('  gen();', '  cin>>depth; gen();')]:
    assert source.count(old) == 1, old
    source = source.replace(old, new)
payload = b''.join(str(1000*d).encode()+b' '+lines[i-1]+b'\n' for i, d in tests)
with tempfile.TemporaryDirectory() as tmp:
    checker = Path(tmp, "checker")
    code = Path(tmp, "checker.cpp")
    code.write_text(source)
    subprocess.run(["c++", "-std=c++17", "-O3", "-ftrapv", str(code), "-o", str(checker)], check=True)
    subprocess.run([str(checker)], input=payload, check=True)
