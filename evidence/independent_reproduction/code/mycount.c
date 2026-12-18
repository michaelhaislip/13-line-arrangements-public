/* Independent counter of triangle decompositions of K13 minus a 6-edge leave.
   Branches on the uncovered edge with the fewest completing triangles (MRV). */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#ifndef N
#define N 13
#endif
static uint64_t count;
static void rec(uint16_t *adj, int remaining){
    if(remaining==0){count++;return;}
    int ba=-1,bb=-1,best=99; uint16_t bc=0;
    for(int a=0;a<N;a++){ uint16_t m=adj[a]; while(m){int b=__builtin_ctz(m); m&=m-1; if(b<=a) continue;
        uint16_t c=adj[a]&adj[b]; int k=__builtin_popcount(c);
        if(k<best){best=k;ba=a;bb=b;bc=c; if(k==0) return;} } }
    while(bc){ int c=__builtin_ctz(bc); bc&=bc-1;
        adj[ba]&=~((1<<bb)|(1<<c)); adj[bb]&=~((1<<ba)|(1<<c)); adj[c]&=~((1<<ba)|(1<<bb));
        rec(adj,remaining-3);
        adj[ba]|=((1<<bb)|(1<<c)); adj[bb]|=((1<<ba)|(1<<c)); adj[c]|=((1<<ba)|(1<<bb));
    }
}
int main(int argc,char**argv){
    /* args: pairs of leave edges, e.g. 0 1 1 2 ... */
    uint16_t adj[N]; for(int i=0;i<N;i++) adj[i]=((1<<N)-1)&~(1<<i);
    int e=0;
    for(int k=1;k+1<argc;k+=2){int a=atoi(argv[k]),b=atoi(argv[k+1]);
        if(!(adj[a]>>b&1)){fprintf(stderr,"dup edge\n");return 1;}
        adj[a]&=~(1<<b); adj[b]&=~(1<<a); e++;}
    int rem=N*(N-1)/2-e; if(rem%3){fprintf(stderr,"bad\n");return 1;}
    rec(adj,rem); printf("%llu\n",(unsigned long long)count); return 0;
}
