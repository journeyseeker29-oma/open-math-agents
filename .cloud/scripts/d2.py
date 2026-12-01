from collections import Counter
import sys
N=int(sys.argv[1]); bad=[]; src={}
for n in range(2,N+1):
    c=Counter(range(1,n+1)); created={}
    step=0
    while True:
        od=sorted(v for v in c if v%2); evn=[v for v in c if v%2==0]
        if not od or not evn: break
        o=od[0]; e=min(evn)
        if c[o]>=2:
            if len(od)==1 and n!=4: bad.append((n,step,o))
            elif len(od)>=2:
                s=od[1]; key=('created' if s>n or s in created else 'original'); src[key]=src.get(key,0)+1
        nv=o*c[o]+e*c[e]; created[nv]=(o,c[o],e,c[e]); del c[o]; del c[e]; c[nv]+=1; step+=1
print('violations',bad[:10]); print('second-odd source at c_o>=2 events',src)
