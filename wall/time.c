/* Times the three orders on a real computer. The answers have to match exactly before anything is timed. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static float *a, *b, *c;
static int n;

static void finish(void) {
  for (int i = 0; i < n; i++)
    for (int j = 0; j < n; j++) {
      float sum = c[i * n + j];
      for (int k = 0; k < n; k++) sum += a[i * n + k] * b[k * n + j];
      c[i * n + j] = sum;
    }
}
static void swap(void) {
  for (int i = 0; i < n; i++)
    for (int k = 0; k < n; k++)
      for (int j = 0; j < n; j++) c[i * n + j] += a[i * n + k] * b[k * n + j];
}
static int least(int x, int y) { return x < y ? x : y; }
static void tiles(void) {
  const int t = 64;
  for (int I = 0; I < n; I += t)
    for (int K = 0; K < n; K += t)
      for (int J = 0; J < n; J += t)
        for (int i = I; i < least(n, I + t); i++)
          for (int k = K; k < least(n, K + t); k++)
            for (int j = J; j < least(n, J + t); j++) c[i * n + j] += a[i * n + k] * b[k * n + j];
}
static double now(void) {
  struct timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return t.tv_sec + t.tv_nsec / 1e9;
}
static int compare(const void *x, const void *y) {
  double d = *(const double *)x - *(const double *)y;
  return (d > 0) - (d < 0);
}

int main(int count, char **words) {
  void (*ways[])(void) = {finish, swap, tiles};
  const char *names[] = {"finish", "swap", "tiles"};
  const int laps = 7;
  printf("[");
  for (int w = 1; w < count; w++) {
    n = atoi(words[w]);
    size_t bytes = (size_t)n * n * sizeof(float);
    a = aligned_alloc(64, bytes), b = aligned_alloc(64, bytes), c = aligned_alloc(64, bytes);
    float *first = aligned_alloc(64, bytes);
    srand(7);
    for (int i = 0; i < n * n; i++) a[i] = (float)(rand() % 16), b[i] = (float)(rand() % 16);
    for (int v = 0; v < 3; v++) {
      memset(c, 0, bytes);
      ways[v]();
      if (!v) memcpy(first, c, bytes);
      if (memcmp(first, c, bytes)) return fprintf(stderr, "%s disagrees at %d\n", names[v], n), 1;
    }
    double times[3][7];
    for (int lap = 0; lap < laps; lap++)
      for (int v = 0; v < 3; v++) {
        int way = (v + lap) % 3;
        memset(c, 0, bytes);
        double start = now();
        ways[way]();
        times[way][lap] = now() - start;
      }
    printf("%s{\"size\":%d", w > 1 ? "," : "", n);
    for (int v = 0; v < 3; v++) {
      qsort(times[v], laps, sizeof(double), compare);
      printf(",\"%s\":%.6g", names[v], times[v][laps / 2] * 1000);
    }
    printf("}");
    free(a), free(b), free(c), free(first);
  }
  printf("]\n");
  return 0;
}
