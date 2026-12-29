"""Independent exact real census of the simplified ten-oval quintic."""
from fractions import Fraction as Q
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError('Keep assertions enabled')
lib = run_path(str(Path(__file__).with_name('09-certify.py')))


class Adaptive(lib['Census']):
    def split_axis(self, net, level):
        # Bisect in the variable of larger maximum Bernstein first difference.
        def span(a):
            return max(abs(x-y) for row in a for x,y in zip(row,row[1:]))
        return int(span(net) > span(lib['transpose'](net)))


t, u, eps, rho = map(Q, ('.201','.2','1e-7','1e-9'))
product = [Q(1)]
for j in range(1,6):
    product = [x + rho*j*y for x,y in zip(product+[0],[0]+product)]
rows = [
    [((t+u)/2-t*u*u+Q('.21')*eps)/2, t*u-Q(1,4), -t/2],
    [(2*t*u+u*u-1-eps)/6, -(t+u)/2, 0, 0],
    [-(2*u+t)/12, Q(1,3), 0, Q(1,3), 0],
    [x/20 for x in product]
]
run = Adaptive(400,50000)
print(rows)
result = run.run(lib['hessian'](lib['rows_to_poly'](rows)), 2, 3)
print(result,run.cells,run.nesting)
assert result == (10,0,10)
assert run.nesting == ((-1,((1,()),)*10),)
