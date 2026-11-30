







#include <pthread.h>

typedef _Atomic int at_t;
at_t x;

void *thr(void *arg) {
  (void)arg;
  x = 1; 
  return 0;
}

int main(void) {
  pthread_t id;
  pthread_create(&id, 0, thr, 0);
  x = 2; 
  pthread_join(id, 0);
  return 0;
}
