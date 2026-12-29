"""Rational quartic witnesses for (compact, noncompact) component pairs.
Python 3.11+, assertions enabled. See proofs/09-quartic.md.
"""
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

# Polynomial arithmetic and Descartes substitution, ascending coefficients.
tools = run_path(str(Path(__file__).with_name("09-twelve.py")))
m, mul, add, variations, evaluate = (tools[k] for k in ("m","mul","add","variations","evaluate"))

# f=x^4+s*x^2*y^2+c*x*y^2+d*y^3+e*x^2+j*x*y+g*y^2
# (s,c,d,e,j,g), finite cuts, variations including both tails
cases = [
    ((-1,-2,2,1,2,2), [-8,-4,0], "0101"),
    ((-1,0,2,-2,-2,1), [-4,-1,F(-1,2),F(1,2),F(3,4)], "011011"),
    ((-1,2,3,0,-1,-2), [-4,F(-1,4),F(-1,8),F(-1,16),0,2], "0111111"),
    ((1,1,2,2,0,1), [-14,-8,0,12], "01010"),
    ((1,2,2,0,1,3), [-16,F(-1,2),F(-9,64),F(5,32),8,12], "0110110"),
    ((1,-1,F(-1,25),-5,-2,0), [-32,0,F(1,4),F(3,8),F(1,2),1], "0111111"),
]

def check(row,cuts,word):
    s,c,d,e,j,g = row
    u,v,w = [2*e,0,12],[2*g,2*c,2*s],[2*c,4*s]
    # H=(u+2s*y^2)(v+6d*y)-(w*y+j)^2=a*y^3+b*y^2+l*y+h
    a = 12*s*d
    b = add(m(2*s,v),m(-1,w,w))
    l = add(m(6*d,u),m(-2*j,w))
    h = add(mul(u,v),[-j*j])
    D = add(mul(b,b,l,l),m(-4*a,l,l,l),m(-4,b,b,b,h),m(-27*a*a,h,h),m(18*a,b,l,h))
    W = add(m(27*a*a,h),m(-9*a,b,l),m(2,b,b,b))
    assert len(D)==11 and D[-1]*s>0
    assert len(cuts)+1==len(word) and sorted(set(cuts))==cuts
    for x,y,k in zip([None]+cuts,cuts+[None],word):
        assert variations(D,x,y)==int(k)
        if k=="1":
            assert variations(W,x,y)==0
            assert a*evaluate(W,x if x is not None else y)>0
    count = word.count("1")
    assert count%2==0
    pair = (count//2-int(s>0),2+s)
    print(row,word,pair)
    return pair

if __name__=="__main__":
    assert [check(*case) for case in cases]==[(1,1),(2,1),(3,1),(0,3),(1,3),(2,3)]
