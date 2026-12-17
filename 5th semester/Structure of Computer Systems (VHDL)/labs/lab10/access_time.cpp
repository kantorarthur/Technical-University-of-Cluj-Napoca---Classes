#include <stdio.h>
#include <stdlib.h>
#include <chrono>

#define ACCESSES 30000000 // number of accesses in each measurement
#define K 1024                // number of elements 1 K = 1024
#define M (1024 * 1024)       // number of elements 1 M = 1024 * 1024

using namespace std::chrono;

typedef struct Node {
    struct Node* next;
    long long value;
} Node;

// Reads ACCESSES elements of the array: a[index[0]], a[index[1]], ..., a[index[n - 1]], then again from a[index[0]], and so on.
// Returns the sum of the values read.
long long sum_array(long long* a, int* index, int n) {
    long long sum = 0;
    // TO DO

    return sum;
}

// Reads ACCESSES nodes of the list, starting from head and following the next pointers (the list is circular, the last node points to the first one).
// Returns the sum of the values read.
long long sum_list(Node* head) {
    long long sum = 0;
    // TO DO

    return sum;
}

int main(int argc, char* argv[]) {
    long long total = 0;

    printf("        n   array seq  array rand   list seq   list rand   (ns per access)\n");

    for (int n = 1 * K; n <= 8 * M; n *= 2) {
        long long* a = (long long*)malloc(n * sizeof(long long));
        int* index = (int*)malloc(n * sizeof(int));          // the positions of the array elements, in the order they are read
        Node** nodes = (Node**)malloc(n * sizeof(Node*));    // the addresses of the list nodes, in the order they are linked

        // sequential order: index[i] = i, nodes[i] is the i-th node created
        for (int i = 0; i < n; i++) {
            a[i] = i;
            index[i] = i;
            nodes[i] = (Node*)malloc(sizeof(Node));
            nodes[i]->value = i;
        }

        double times[4];   // ns per access: array seq, array rand, list seq, list rand

        for (int p = 0; p < 2; p++) {
            if (p == 1) {
                // random order: shuffle index and nodes
                for (int i = n - 1; i > 0; i--) {
                    int j = ((rand() % 4096) * 4096 + rand() % 4096) % (i + 1);   // random, 0 .. i

                    int t = index[i];
                    index[i] = index[j];
                    index[j] = t;

                    Node* q = nodes[i];
                    nodes[i] = nodes[j];
                    nodes[j] = q;
                }
            }

            // link the nodes in the order of the nodes array (the last one points to the first one)
            for (int i = 0; i < n; i++)
                nodes[i]->next = nodes[(i + 1) % n];

            auto start = high_resolution_clock::now();

            total += sum_array(a, index, n);

            auto stop = high_resolution_clock::now();

            times[p] = duration<double, std::nano>(stop - start).count() / ACCESSES;

            start = high_resolution_clock::now();

            total += sum_list(nodes[0]);

            stop = high_resolution_clock::now();

            times[2 + p] = duration<double, std::nano>(stop - start).count() / ACCESSES;
        }

        printf("%9d %10.2f %11.2f %10.2f %11.2f\n", n, times[0], times[1], times[2], times[3]);

        for (int i = 0; i < n; i++)
            free(nodes[i]);
        
        free(nodes);
        free(a);
        free(index);
    }

    printf("(total sum %lld)\n", total);
    return 0;
}
