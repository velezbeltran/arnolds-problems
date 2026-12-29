from pathlib import Path
import sys
s=Path(__file__).with_name('20-hol.cpp').read_text()
def check(wide):
 u=s.replace('''return bound(m.D/det,hex?1100:1400)&&bound(m.C/det,hex?490:400)
        &&bound(m.B/det,hex?500:620)&&bound(m.A/det,hex?1100:1330);''','''return m.D.norm().b<(sq(f(hex?1110:1150))*det.norm()).a
        &&m.C.norm().b<(sq(f(hex?380:130))*det.norm()).a;''')
 u=u.replace('2250:3650','3200:6300').replace('box(-80,80)','box(-250,250)').replace('box(-110,110)','box(-80,80)').replace('box(0,110)','box(0,80)').replace('80:90','75:65').replace('hex?2400:4000','hex?4300:8600').replace('hex?220:250','hex?220:230').replace('f(420)','f(200)')
 if not wide:
  u=u.replace('3200:6300','2050:3250').replace('box(-250,250)','box(-195,195)').replace('75:65','75:80').replace('hex?4300:8600','hex?2400:4000').replace('hex?220:230','hex?220:250').replace('f(200)','f(420)').replace('hex?1110:1150','hex?1200:1550').replace('hex?380:130','hex?580:560').replace('1200);M[k]=enlarge(M[k],1200)','2000);M[k]=enlarge(M[k],2000)')
  u=u.replace('for(int j=-5;j<=5;j++)','for(int j=-6;j<=6;j++)')
 return u.replace('assert(g.y.a>=0)','assert(g.y.a>0)')
assert sys.argv[1] in ('20','42')
print(check(sys.argv[1]=='20'))
