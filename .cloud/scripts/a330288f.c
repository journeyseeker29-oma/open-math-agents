#include <stdio.h>
#include <stdlib.h>
#include <string.h>
// min-heaps of distinct odd/even values; counts in open-addressing hash
#define HS (1<<22)
static long long hk[HS]; static int hc[HS]; static int used[HS]; static int stamp=1;
static int hidx(long long k){ unsigned long long h=(unsigned long long)k*11400714819323198485ull; int i=h>>42; while(used[i]==stamp && hk[i]!=k) i=(i+1)&(HS-1); return i; }
static int getc_(long long k){int i=hidx(k); return used[i]==stamp?hc[i]:0;}
static void setc(long long k,int c){int i=hidx(k); used[i]=stamp; hk[i]=k; hc[i]=c;}
typedef struct{long long*a;int n;}H;
static void push(H*h,long long v){int i=h->n++;h->a[i]=v;while(i&&h->a[(i-1)/2]>h->a[i]){long long t=h->a[i];h->a[i]=h->a[(i-1)/2];h->a[(i-1)/2]=t;i=(i-1)/2;}}
static long long pop(H*h){long long r=h->a[0];h->a[0]=h->a[--h->n];int i=0;for(;;){int l=2*i+1,s=i;if(l<h->n&&h->a[l]<h->a[s])s=l;if(l+1<h->n&&h->a[l+1]<h->a[s])s=l+1;if(s==i)break;long long t=h->a[i];h->a[i]=h->a[s];h->a[s]=t;i=s;}return r;}
int main(int argc,char**argv){int N=atoi(argv[1]); H od,ev; od.a=malloc(8*(N+5)*2); ev.a=malloc(8*(N+5)*2);
 for(int n=1;n<=N;n++){ stamp++; od.n=ev.n=0; long long mx=0;
  for(int i=1;i<=n;i++){ setc(i,1); if(i%2)push(&od,i); else push(&ev,i);}
  while(od.n&&ev.n){ long long o=pop(&od), e=pop(&ev); int co=getc_(o), ce=getc_(e); setc(o,0); setc(e,0);
    long long nv=o*co+e*ce; int c=getc_(nv); if(c==0){ if(nv%2)push(&od,nv); else push(&ev,nv);} setc(nv,c+1); }
  // max of remaining
  H*r= od.n?&od:&ev; for(int i=0;i<r->n;i++) if(r->a[i]>mx) mx=r->a[i];
  if(mx%2==0 && n!=4){ printf("EVEN a(%d)=%lld\n",n,mx); fflush(stdout);} }
 printf("A330288 checked to %d\n",N); return 0;}
