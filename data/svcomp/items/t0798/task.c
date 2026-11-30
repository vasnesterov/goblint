










#include <pthread.h>
#include <stdatomic.h>
extern int __VERIFIER_nondet_int(void);

enum { UPDATES = 5000, NONE = -1 };
atomic_int current, reader_on = NONE;
int copy0_key, copy0_val, copy1_key, copy1_val;

void *reader(void *arg) {
  int sum = 0;
  for (int i = 0; i < UPDATES; i++) {
    while (1) {
      int c = atomic_load(&current);
      atomic_store(&reader_on, c);
      if (atomic_load(&current) == c) break;
      atomic_store(&reader_on, NONE);
    }
    if (atomic_load(&reader_on) == 0) sum = copy0_key + copy0_val;
    else sum = copy1_key + copy1_val;
    atomic_store(&reader_on, NONE);
  }
  (void)sum;
  return 0;
}
int main() {
  pthread_t t;
  pthread_create(&t, 0, reader, 0);
  for (int i = 0; i < UPDATES; i++) {
    int stale = !atomic_load(&current);
    while (atomic_load(&reader_on) == stale) {}
    int k = __VERIFIER_nondet_int() % 1000, v = __VERIFIER_nondet_int() % 1000;
    if (stale == 0) { copy0_key = k; copy0_val = v; }
    else { copy1_key = k; copy1_val = v; }
    atomic_store(&current, stale);
  }
  pthread_join(t, 0);
  return 0;
}
