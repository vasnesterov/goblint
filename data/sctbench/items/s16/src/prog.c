#include <pthread.h>
#include <stdio.h>
#include <assert.h>

#define SIZE	(20)
#define EMPTY	(-1)
#define FULL	(-2)
#define FALSE	(0)
#define TRUE	(1)

typedef struct {
    int element[SIZE];
    int head;
    int tail;
    int amount;
} QType;

pthread_mutex_t m;

int stored_elements[SIZE];
_Bool enprog_flag, deprog_flag;
QType prog;

int init(QType *q) 
{
  q->head=0;
  q->tail=0;
  q->amount=0;
}

int empty(QType * q) 
{
  if (q->head == q->tail) 
  { 
    printf("prog is empty\n");
    return EMPTY;
  }
  else 
    return 0;
}

int full(QType * q) 
{
  if (q->amount == SIZE) 
  {  
	printf("prog is full\n");
	return FULL;
  } 
  else
    return 0;
}

int enprog(QType *q, int x) 
{
  q->element[q->tail] = x;
  q->amount++;
  if (q->tail == SIZE) 
  {
    q->tail = 1;
  } 
  else 
  {
    q->tail++;
  }

  return 0;
}

int deprog(QType *q) 
{
  int x;

  x = q->element[q->head];
  q->amount--;
  if (q->head == SIZE) 
  {
    q->head = 1;
  } 
  else 
    q->head++;

  return x;
}

void *t1(void *arg) 
{
  int value, i;

  pthread_mutex_lock(&m);
  value = 0;
  assert(!enprog(&prog,value));
  stored_elements[0]=value;
  assert(!empty(&prog));
  pthread_mutex_unlock(&m);

  for(i=0; i<(SIZE-1); i++)  
  {
    pthread_mutex_lock(&m);
    if (enprog_flag)
    {
      value++;
      enprog(&prog,value);
      stored_elements[i+1]=value;
      enprog_flag=FALSE;
      deprog_flag=TRUE;
    }
    pthread_mutex_unlock(&m);
  }	

  return NULL;
}

void *t2(void *arg) 
{
  int i;

  for(i=0; i<SIZE; i++)  
  {
    pthread_mutex_lock(&m);
    if (deprog_flag)
    {
      assert(deprog(&prog)==stored_elements[i]);  
      deprog_flag=FALSE;
      enprog_flag=TRUE;
    }
    pthread_mutex_unlock(&m);
  }

  return NULL;
}

int main(void) 
{
  pthread_t id1, id2;

  enprog_flag=TRUE;
  deprog_flag=FALSE;

  init(&prog);

  assert(empty(&prog)==EMPTY);

  pthread_mutex_init(&m, 0);

  pthread_create(&id1, NULL, t1, &prog);
  pthread_create(&id2, NULL, t2, &prog);

  pthread_join(id1, NULL);
  pthread_join(id2, NULL);

  return 0;
}

