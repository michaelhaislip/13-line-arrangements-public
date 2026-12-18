/* Count the triangle decompositions of K13 minus a fixed 6-edge leave graph L.
 * Equivalently: the number of labelled PTS(13,24) on {0..12} whose leave is exactly L.
 * Plain C99, no libraries. Usage: count_decomp a1 b1 a2 b2 ... a6 b6   (the six leave edges)
 * Output: the count (unsigned 64-bit).
 * Method: depth-first search; always cover the lowest-numbered uncovered pair (x,y) with a triangle
 * {x,y,z}, for any z, whose other two pairs are uncovered and not in L. Every decomposition is
 * produced exactly once (the triangle covering the lowest uncovered pair is determined by it). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#define N 13
static int used[N][N];     /* 1 if pair covered or in leave */
static uint64_t count = 0;
static int remaining;      /* number of pairs still to cover */

static void dfs(void) {
    if (remaining == 0) { count++; return; }
    int x = -1, y = -1;
    for (int i = 0; i < N && x < 0; i++)
        for (int j = i + 1; j < N; j++)
            if (!used[i][j]) { x = i; y = j; break; }
    for (int z = 0; z < N; z++) {
        if (z == x || z == y) continue;
        if (used[x][z] || used[y][z]) continue;
        used[x][y] = used[y][x] = used[x][z] = used[z][x] = used[y][z] = used[z][y] = 1;
        remaining -= 3;
        dfs();
        remaining += 3;
        used[x][y] = used[y][x] = used[x][z] = used[z][x] = used[y][z] = used[z][y] = 0;
    }
}

int main(int argc, char **argv) {
    if (argc != 13) { fprintf(stderr, "need 6 edges (12 integers)\n"); return 2; }
    for (int k = 0; k < 6; k++) {
        int a = atoi(argv[1 + 2*k]), b = atoi(argv[2 + 2*k]);
        if (a < 0 || b < 0 || a >= N || b >= N || a == b || used[a][b]) { fprintf(stderr, "bad edge\n"); return 2; }
        used[a][b] = used[b][a] = 1;
    }
    remaining = N*(N-1)/2 - 6;
    dfs();
    printf("%llu\n", (unsigned long long)count);
    return 0;
}
