from collections import Counter
import sys
N=int(sys.argv[1]); ev=[]
for n in range(2,N+1):
    w=n if n%2 else n-1
    c=Counter(range(1,n+1)); step=0
    while True:
        od=[v for v in c if v%2]; evn=[v for v in c if v%2==0]
        if not od or not evn: break
        o=min(od); e=min(evn)
        if c[o]>=2 and o>=w: ev.append((n,step,o,c[o],e,c[e],len(od)))
        nv=o*c[o]+e*c[e]; del c[o]; del c[e]; c[nv]+=1; step+=1
print('dangerous events (c_o>=2 with o>=w):',len(ev)); print(ev[:30])
