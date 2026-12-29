from itertools import product
def choices():
 for t,f,x,e in product(range(18),[-1,1],range(18),[-1,1]):
  p=t+(1-f)//2; k=x+(1-e)//2
  groups=[(0,1,'x'),(k,e,'x'),(p,f,'t')]
  interior={};outer={}
  for j,(g,d,kind) in enumerate(groups):
   for a in ([-1,0] if kind=='x' else [-1,0,1]):
    h=(g+a*d)%18
    if h in interior or h in outer:break
    interior[h]=j
   else:
    for a in ([-2,1] if kind=='x' else [-2,2]):
     h=(g+a*d)%18
     if h in interior:break
     outer[h]=j
    else:continue
   break
  else:
   terminals=[-2,x-2*e,t,t+f,t-2*f]
   if len(set(a%9 for a in terminals))<5:continue
   if any(a%9 in [0,x%9] for a in terminals):continue
   charges=[0,x+(e-1)//2]+[a-j for a in terminals for j in range(2)]
   if len(set(a%9 for a in charges))<9:continue
   y=next(i for i in range(9) if i not in [a%9 for a in terminals+[0,x]])
   mask=sum(1<<i for i,a in enumerate([0,x]+terminals) if (a+9-y)%18>=9)
   yield t,x,f,e,y,mask
if __name__=='__main__':
 for r in choices():print(*r)
