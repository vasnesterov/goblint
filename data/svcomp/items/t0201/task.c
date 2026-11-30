










#include <pthread.h>
#include <stdatomic.h>
extern int __VERIFIER_nondet_int(void);

enum { FRAMES = 5000 };
atomic_int front, shown = 1;
int buf0, buf1;

void *display(void *arg) {
  int last = 0;
  for (int i = 0; i < FRAMES; i++) {
    while (atomic_load(&shown)) {}
    if (atomic_load(&front) == 0) last = buf0; else last = buf1;
    atomic_store(&shown, 1);
  }
  (void)last;
  return 0;
}
int main() {
  pthread_t t;
  pthread_create(&t, 0, display, 0);
  for (int i = 0; i < FRAMES; i++) {
    int back = !atomic_load(&front);
    if (back == 0) buf0 = __VERIFIER_nondet_int(); else buf1 = __VERIFIER_nondet_int();
    while (!atomic_load(&shown)) {}
    atomic_store(&front, back);
    atomic_store(&shown, 0);
  }
  pthread_join(t, 0);
  return 0;
}
