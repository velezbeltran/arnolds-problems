"""Reproduce both triangular six-row tests and both terminal checks.

Use python3 00-six.py with optional --gmp-prefix /path/to/gmp.
The full calculation can take hours. Only a temporary directory is used.
To reuse existing node files instead, pass --samples DIRECTORY containing
sample33 and sample48, each with the exact digest listed below.

This checks arithmetic and reproducibility, not the analytic estimates.
See ../proofs/00-nodal.md and ../attempts/18-six-check.md.
"""
import argparse
from hashlib import sha256
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASES = {
    '33': ('18-table.txt',
           '059502b5845f4c4b17c36ce80d5a317bcb189dd9e628b5910a5968c9f73f2433',
           '28512 -573054247506 100 239',
           '28509', (-570207943514, 100, 239, 101, 240)),
    '48': ('16-table.txt',
           '558a3dc26cc418a5b720c9be09659a31d301c210ba7f2d850180d7021f37a8c5',
           '34221 -193856406056 239 150',
           '34220', (-186974731635, 239, 150, 240, 151)),
}
LEAVES = [330, 607, 35829, 2298, 1395, 16923, 4440, 4440,
          6, 15, 583, 707, 697, 4384, 543, 543]


def check(ok, name):
    if not ok:
        raise SystemExit(f'Unexpected result in {name}')


def output(*args, stream=subprocess.DEVNULL):
    return subprocess.run(args, stdin=stream, stdout=subprocess.PIPE, text=True,
                          check=True).stdout.strip().splitlines()


def run(options, directory):
    def build(stem, *args):
        exe = directory / stem
        cmd = [options.cxx, '-O3', '-Wall', '-Wextra', '-Werror', '-std=c++20',
               '-fsanitize=undefined', '-fno-sanitize-recover=all',
               HERE / (stem+'.cpp'), *args, '-o', exe]
        subprocess.run(cmd, check=True)
        return exe

    ellipse = output(build('18-ellipse'))
    check([int(line.split()[-1]) for line in ellipse] == LEAVES, '18-ellipse')
    print('16 ellipse checks passed.', flush=True)
    terminal = build('16-check')
    gmp = options.gmp_prefix
    flags = ['-I', gmp / 'include', '-L', gmp / 'lib'] if gmp else []
    for mode, (table, digest, target, used, worst) in CASES.items():
        sample = 'sample' + mode
        if options.samples is None:
            print('Generating', sample, flush=True)
            src = build('18-six', *flags, *(['-DHIGH18'] if mode == '48' else []),
                        '-lgmp')
            file = directory / sample
            with file.open('wb') as out:
                subprocess.run([src, HERE / table], stdout=out, check=True)
        else:
            file = options.samples / sample
        buf = file.read_bytes()
        check(len(buf.splitlines()) == 241**2, sample+' length')
        check(sha256(buf).hexdigest() == digest, sample+' digest')
        print(sample, digest, flush=True)
        with file.open('rb') as inp:
            first = output(terminal, mode, stream=inp)[-1]
        check(first == target, '16-check '+mode)
        print('16-check', first, flush=True)
        second = output(sys.executable, '-E', '-B', HERE/'00-nodal.py', mode, file)[-1]
        check(second == f'{mode} rectangles {used} worst with cell & node {worst} unit {2**40}',
              '00-nodal '+mode)
        print('00-nodal', second, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cxx', default=os.environ.get('CXX', 'clang++'))
    parser.add_argument('--gmp-prefix', type=Path)
    parser.add_argument('--samples', type=Path)
    with tempfile.TemporaryDirectory() as scratch:
        run(parser.parse_args(), Path(scratch))
