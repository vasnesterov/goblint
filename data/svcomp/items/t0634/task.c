






#include <pthread.h>

extern void abort(void);
void assume_abort_if_not(int cond) {
  if (!cond) {
    abort();
  }
}
extern int __VERIFIER_nondet_int(void);

int quota_bytes;
pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;

void *apply_quota(void *arg) {
  int kib = *(int *)arg;
  int bytes = kib * 1024;
  pthread_mutex_lock(&m);
  quota_bytes = bytes;
  pthread_mutex_unlock(&m);
  return 0;
}

int main() {
  pthread_t t;
  int quota = __VERIFIER_nondet_int(); 
  assume_abort_if_not(quota >= 0 && quota <= 2000);
  assume_abort_if_not(pthread_create(&t, 0, apply_quota, &quota) == 0);
  quota = quota * 1024; 
  pthread_join(t, 0);
  return quota > 0;
}
