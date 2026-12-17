#include <stdio.h>
#include <stdlib.h>
#include <chrono>

using namespace std::chrono;

// The n x n matrices are stored in row-major order: element (i, j) of matrix X is X[i * n + j]
void mult_ijk(double* C, double* A, double* B, int n) {
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            for (int k = 0; k < n; k++)
                C[i * n + j] += A[i * n + k] * B[k * n + j];
}

void mult_ikj(double* C, double* A, double* B, int n) {
    // TO DO
}

void mult_jik(double* C, double* A, double* B, int n) {
    // TO DO
}

void mult_jki(double* C, double* A, double* B, int n) {
    // TO DO
}

void mult_kij(double* C, double* A, double* B, int n) {
    // TO DO
}

void mult_kji(double* C, double* A, double* B, int n) {
    // TO DO
}

// Blocked (tiled) multiplication with s x s tiles (n is a multiple of s)
void mult_tiled(double* C, double* A, double* B, int n, int s) {
    // TO DO
    // three loops i1, k1, j1 over the tiles (step s) and, inside them,
    // three loops i, k, j over the elements of one tile, in the fastest order found above
}

int main(int argc, char* argv[]) {
    int n = 0;

    printf("Give the matrix size n (multiple of 256) = ");
    scanf_s("%d", &n);

    if (n < 256 || n % 256 != 0) {
        printf("n should be a multiple of 256 (for tiled multiplication); using n = 256\n");
        n = 256;
    }

    double* A = (double*)malloc(n * n * sizeof(double));
    double* B = (double*)malloc(n * n * sizeof(double));
    double* C = (double*)malloc(n * n * sizeof(double));
    for (int i = 0; i < n * n; i++) {
        A[i] = (double)rand() / RAND_MAX;
        B[i] = (double)rand() / RAND_MAX;
    }

    const char* orders[6] = { "i, j, k", "i, k, j", "j, i, k", "j, k, i", "k, i, j", "k, j, i" };
    
    for (int p = 0; p < 6; p++) {
        for (int i = 0; i < n * n; i++) 
            C[i] = 0;

        auto start = high_resolution_clock::now();
        
        switch (p) {
            case 0: 
                mult_ijk(C, A, B, n); 
                break;
            case 1: 
                mult_ikj(C, A, B, n); 
                break;
            case 2: 
                mult_jik(C, A, B, n); 
                break;
            case 3: 
                mult_jki(C, A, B, n); 
                break;
            case 4: 
                mult_kij(C, A, B, n); 
                break;
            case 5: 
                mult_kji(C, A, B, n); 
                break;
        }

        auto stop = high_resolution_clock::now();
        
        double time = duration<double>(stop - start).count();   // seconds

        printf("order %s: time = %.3f s\n", orders[p], time);
    }

    int sizes[6] = { 8, 16, 32, 64, 128, 256 };

    for (int t = 0; t < 6; t++) {
        for (int i = 0; i < n * n; i++)
            C[i] = 0;

        auto start = high_resolution_clock::now();

        mult_tiled(C, A, B, n, sizes[t]);

        auto stop = high_resolution_clock::now();

        double time = duration<double>(stop - start).count();   // seconds

        printf("tiled, s = %d: time = %.3f s\n", sizes[t], time);
    }

    free(A); 
    free(B); 
    free(C);
    
    return 0;
}
