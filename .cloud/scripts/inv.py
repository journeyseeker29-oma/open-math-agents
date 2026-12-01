from collections import Counter
import sys
N=int(sys.argv[1])
viol={'Do>=De':[], 'O>=E':[], 'Do>=De-1':[], 'maxcount<=2':[]}
for n in range(1,N+1):
    c=Counter(range(1,n+1))
    while True:
        od=[v for v in c if v%2]; ev=[v for v in c if v%2==0]
        Do,De=len(od),len(ev); O=sum(c[v] for v in od); E=sum(c[v] for v in ev)
        if Do<De and n!=4 and len(viol['Do>=De'])<5: viol['Do>=De'].append((n,Do,De))
        if O<E and n!=4 and len(viol['O>=E'])<5: viol['O>=E'].append((n,O,E))
        if Do<De-1 and n!=4 and len(viol['Do>=De-1'])<5: viol['Do>=De-1'].append((n,Do,De))
        if max(c.values())>2 and len(viol['maxcount<=2'])<5: viol['maxcount<=2'].append((n,max(c.values())))
        if not od or not ev: break
        o=min(od); e=min(ev); nv=o*c[o]+e*c[e]
        del c[o]; del c[e]; c[nv]+=1
for k,v in viol.items(): print(k, 'VIOLATED' if v else 'holds', v[:5])
