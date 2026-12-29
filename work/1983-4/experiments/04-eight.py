"""Search and check integer obstructions on one subset of a group.

Pass a directory with executables search and polish. Pass the full group
on stdin (e.g. 01-eight.py 560) and zero-based variant digits as argument.
"""
from pathlib import Path
import argparse
import os
import subprocess
import sys
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError('Enable assertions')
here = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument('directory',type=Path)
parser.add_argument('digits')
parser.add_argument('--save',type=Path,help='optional path to a new tuple file')
args = parser.parse_args()
rows = sys.stdin.readlines()
assert len(rows) in (4,8) and args.digits.isdecimal()
data = ''.join(rows[int(i)] for i in args.digits)
env = dict(os.environ,VECLIB_MAXIMUM_THREADS='1')


def run(command, source):
    return subprocess.check_output(command,input=source,text=True,env=env)


with TemporaryDirectory(dir=args.directory) as d:
    labels = Path(d)/'labels'
    result = Path(d)/'result'
    proof = Path(d)/'proof'
    base = [sys.executable,here/'04-gplp.py','strict']
    matrix = run([*base,'--labels',labels],data)
    result.write_text(run([args.directory.resolve()/'search','strict'],matrix))
    weights = run([*base,'--dual',result],data)
    values = list(map(int,run([args.directory.resolve()/'polish'],weights).split()))
    names = labels.read_text().splitlines()
    assert len(names)==len(values)
    tuples = ''.join(f'{name} {w} 0\n' for name,w in zip(names,values) if w)
    proof.write_text(tuples)
    print(run([sys.executable,here/'04-tuples.py',proof],data),end='')
    if args.save:
        with args.save.open('x') as f:
            f.write(tuples)
