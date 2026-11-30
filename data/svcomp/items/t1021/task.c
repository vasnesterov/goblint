










#include <pthread.h>
#include <stdatomic.h>
#include <assert.h>
extern void abort(void);
void reach_error() { assert(0); }
void __VERIFIER_assert(int c) { if (!c) { reach_error(); abort(); } }

enum { ROUNDS = 5000, K = 3 };
atomic_int x0, x1;
int cs;

void *machine1(void *arg) {
  for (int i = 0; i < ROUNDS; i++) {
    while (atomic_load(&x1) == atomic_load(&x0)) {}
    cs = 1;
    __VERIFIER_assert(cs == 1);
    atomic_store(&x1, atomic_load(&x0));
  }
  return 0;
}
int main() {
  pthread_t t;
  pthread_create(&t, 0, machine1, 0);
  for (int i = 0; i < ROUNDS; i++) {
    while (atomic_load(&x0) != atomic_load(&x1)) {}
    cs = 0;
    __VERIFIER_assert(cs == 0);
    atomic_store(&x0, (atomic_load(&x0) + 1) % K);
  }
  pthread_join(t, 0);
  return 0;
}
