 








#include <pthread.h>

int global = 0;
pthread_mutex_t mutex = PTHREAD_MUTEX_INITIALIZER;
pthread_t id1, id2;

void *t2(void *arg) {
  global++; 
  return NULL;
}

void *t1(void *arg) {
  pthread_mutex_lock(&mutex);
  
  pthread_create(&id2, NULL, t2, NULL);
  pthread_mutex_unlock(&mutex);
  return NULL;
}

int main(void) {
  pthread_mutex_lock(&mutex);
  pthread_create(&id1, NULL, t1, NULL);
  global++; 
  pthread_mutex_unlock(&mutex);
  return 0;
}
