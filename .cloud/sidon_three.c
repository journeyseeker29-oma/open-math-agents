// All Sidon sets of size p in F_p^2 containing (0,0),(0,1); check missing set is a line. p<=31
#include <stdio.h>
#include <stdlib.h>
int p,N; char used[1024]; int S[64]; long cnt=0,bad=0,nodes=0;
static inline int sub(int x,int y){return ((x/p-y/p+p)%p)*p+((x%p-y%p+p)%p);}
int SUB[1024][1024];
void report(){ // missing set: elements not in used (besides 0). line check: all missing nonzero collinear with first
  int first=-1,ok=1; for(int z=1;z<N;z++) if(!used[z]){ if(first<0) first=z; else { int a=first/p,b=first%p,c=z/p,d=z%p; if(((a*d-b*c)%p+p)%p) {ok=0;break;} } }
  cnt++; if(!ok){bad++; if(bad<5){printf("BAD:");for(int i=0;i<p;i++)printf(" (%d,%d)",S[i]/p,S[i]%p);printf("\n");fflush(stdout);}}}
void rec(int d,int start){ nodes++;
  if(d==p){report();return;}
  for(int x=start;x<N;x++){ if(x==1||x==p) continue; int ok=1,nd=0,nds[128];
    for(int i=0;i<d;i++){int u=SUB[x][S[i]],v=SUB[S[i]][x]; if(used[u]){ok=0;break;} used[u]=used[v]=1;nds[nd++]=u;nds[nd++]=v;}
    if(ok){S[d]=x;rec(d+1,x+1);} for(int i=0;i<nd;i++)used[nds[i]]=0;}}
int main(int c,char**v){p=atoi(v[1]);N=p*p;for(int x=0;x<N;x++)for(int y=0;y<N;y++)SUB[x][y]=sub(x,y);
 S[0]=0;S[1]=1;S[2]=p;int B[3]={0,1,p};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){if(used[SUB[B[i]][B[j]]]){printf("x\n");}used[SUB[B[i]][B[j]]]=1;} rec(3,1);
 printf("p=%d sets containing (0,0),(0,1): %ld  nonline: %ld nodes %ld\n",p,cnt,bad,nodes);}
