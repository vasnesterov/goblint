










#include <pthread.h>
extern int __VERIFIER_nondet_int(void);

int rounds;
pthread_mutex_t m;
pthread_cond_t cv;
int round_open, entered, inside;
int setting_a, setting_b;

void *worker(void *arg) {
  int seen = 0;
  for (int r = 1; r <= rounds; r++) {
    pthread_mutex_lock(&m);
    while (round_open != r)
      pthread_cond_wait(&cv, &m);
    entered = entered + 1;
    inside = inside + 1;
    pthread_mutex_unlock(&m);
    seen = setting_a + setting_b;
    pthread_mutex_lock(&m);
    inside = inside - 1;
    pthread_cond_broadcast(&cv);
    pthread_mutex_unlock(&m);
  }
  (void)seen;
  return 0;
}
int main() {
  pthread_t w1, w2;
  rounds = __VERIFIER_nondet_int();
  if (rounds < 0 || rounds > 1000000) return 0;
  pthread_mutex_init(&m, 0);
  pthread_cond_init(&cv, 0);
  pthread_create(&w1, 0, worker, 0);
  pthread_create(&w2, 0, worker, 0);
  for (int r = 1; r <= rounds; r++) {
    setting_a = __VERIFIER_nondet_int() % 1000;
    setting_b = __VERIFIER_nondet_int() % 1000;
    pthread_mutex_lock(&m);
    round_open = r;
    entered = 0;
    pthread_cond_broadcast(&cv);
    while (entered < 2)
      pthread_cond_wait(&cv, &m);
    round_open = 0;
    pthread_mutex_unlock(&m);
  }
  pthread_join(w1, 0);
  pthread_join(w2, 0);
  return 0;
}
