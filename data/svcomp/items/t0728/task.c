










#include <pthread.h>
#include <stdatomic.h>
extern int __VERIFIER_nondet_int(void);

enum { WORDS = 5000 };
atomic_int req, ack;
int bus;

void *receiver(void *arg) {
  int sum = 0;
  for (int i = 0; i < WORDS; i++) {
    int r;
    while ((r = atomic_load(&req)) == atomic_load(&ack)) {}
    sum = sum ^ bus;
    atomic_store(&ack, r);
  }
  return 0;
}
int main() {
  pthread_t t;
  pthread_create(&t, 0, receiver, 0);
  for (int i = 0; i < WORDS; i++) {
    int r = atomic_load(&req);
    while (atomic_load(&ack) != r) {}
    bus = __VERIFIER_nondet_int();
    atomic_store(&req, !r);
  }
  pthread_join(t, 0);
  return 0;
}
