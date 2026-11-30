






#include <pthread.h>

extern void abort(void);
void assume_abort_if_not(int cond) {
  if (!cond) {
    abort();
  }
}
extern int __VERIFIER_nondet_int(void);

enum { N = 3 };
enum { CHUNK = 1000 };

void *worker(void *arg) {
  int id = *(int *)arg;
  int begin = id * CHUNK;
  int end = (id + 1) * CHUNK;
  return (void *)(end - begin);
}

int main() {
  pthread_t t[N];
  int i;
  for (i = 0; i < N; i++) {
    assume_abort_if_not(pthread_create(&t[i], 0, worker, &i) == 0);
  }
  for (i = 0; i < N; i++) {
    pthread_join(t[i], 0);
  }
  return 0;
}
