// Sidon sets of size K in prod Z_{m_i}, containing 0, increasing. args: K timeLimitNodes m1 m2 ...
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int D,mod[8],N,K; int *ADD,*NEG; char used[100000]; int S[64]; long cnt=0,nonsub=0,maxprint=3,nodes=0,lim;
void report(){ static char seen[100000]; memset(seen,0,N);
  for(int i=0;i<K;i++)for(int j=0;j<K;j++) if(i!=j) seen[ADD[S[i]*N+NEG[S[j]]]]=1;
  static int M[100000]; int m=0; for(int z=0;z<N;z++) if(!seen[z]) M[m++]=z;
  int closed=1; for(int i=0;i<m&&closed;i++)for(int j=0;j<m;j++) if(seen[ADD[M[i]*N+M[j]]]){closed=0;break;}
  cnt++; if(!closed){nonsub++; if(maxprint>0){maxprint--;printf("NONSUB S:");for(int i=0;i<K;i++)printf(" %d",S[i]);printf("\n");}}}
void rec(int d,int start){ if(++nodes>lim) return;
  if(d==K){report();return;}
  for(int x=start;x<N;x++){ int ok=1,nd=0,nds[256];
    for(int i=0;i<d;i++){int u=ADD[x*N+NEG[S[i]]],v=NEG[u]; if(used[u]||used[v]||u==v){ok=0;break;} used[u]=used[v]=1;nds[nd++]=u;nds[nd++]=v;}
    if(ok){S[d]=x;rec(d+1,x+1);} for(int i=0;i<nd;i++)used[nds[i]]=0; if(nodes>lim) return;}}
int main(int c,char**v){K=atoi(v[1]);lim=atol(v[2]);D=c-3;N=1;for(int i=0;i<D;i++){mod[i]=atoi(v[3+i]);N*=mod[i];}
  ADD=malloc(sizeof(int)*N*N);NEG=malloc(sizeof(int)*N);
  for(int x=0;x<N;x++){int a[8],t=x;for(int i=D-1;i>=0;i--){a[i]=t%mod[i];t/=mod[i];}
    int r=0;for(int i=0;i<D;i++)r=r*mod[i]+(mod[i]-a[i])%mod[i];NEG[x]=r;
    for(int y=0;y<N;y++){int b[8],u=y;for(int i=D-1;i>=0;i--){b[i]=u%mod[i];u/=mod[i];} int s=0;for(int i=0;i<D;i++)s=s*mod[i]+(a[i]+b[i])%mod[i];ADD[x*N+y]=s;}}
  S[0]=0;rec(1,1);printf("K=%d N=%d sets=%ld nonsub=%ld nodes=%ld%s\n",K,N,cnt,nonsub,nodes,nodes>lim?" (TRUNCATED)":"");}
