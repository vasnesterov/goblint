






#include <stdlib.h>
void *safe_malloc(size_t size) {
  void *p = malloc(size);
  if (p == 0) {
    abort();
  }
  return p;
}

#include <pthread.h>
#include <stdio.h>

int *x;
int *y;

pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;

void *t_fun(void *arg) {
  pthread_mutex_lock(&m);
  *x = 3; 
  *y = 8; 
  pthread_mutex_unlock(&m);
  return NULL;
}

int main() {
  pthread_t id;

  x = safe_malloc(sizeof(int));
  y = safe_malloc(sizeof(int));

  pthread_create(&id, NULL, t_fun, NULL);

  pthread_mutex_lock(&m);
  printf("%d\n",*x); 
  pthread_mutex_unlock(&m);
  printf("%d\n",*y); 

  return 0;
}

