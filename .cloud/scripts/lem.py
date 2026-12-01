from collections import Counter
import sys
N=int(sys.argv[1]); v1=v2=v3=v4=0; ex={1:[],2:[],3:[],4:[]}
for n in range(5,N+1):
    w=n if n%2 else n-1
    c=Counter(range(1,n+1)); last_c1_create=None
    while True:
        od=[v for v in c if v%2]; evn=[v for v in c if v%2==0]
        if not od or not evn: break
        o=min(od); e=min(evn)
        if c[o]>2 or c[e]>2:
            v1+=1; ex[1].append((n,o,c[o],e,c[e]))
        for v,k in c.items():
            if k==2 and v>n: v2+=1; ex[2].append((n,v)); break
        if c[o]>=2 and o>=w:
            if o!=w: v3+=1; ex[3].append((n,o))
            if last_c1_create is None or not (last_c1_create>w): v4+=1; ex[4].append((n,o,last_c1_create))
        nv=o*c[o]+e*c[e]
        if c[o]==1 and o<=n: last_c1_create=nv
        del c[o]; del c[e]; c[nv]+=1
print('(i) count>2:',v1,ex[1][:3]); print('(ii) count-2 value > n:',v2,ex[2][:3]); print('(iii) event o!=w:',v3,ex[3][:3]); print('(iv) last c1-created odd-original value not > w:',v4,ex[4][:5])
