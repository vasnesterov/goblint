 








#include<pthread.h>
#include<stdio.h>

pthread_barrier_t barrier;
pthread_barrier_t barrier2;




int g;
int h;

void* f1(void* ptr) {
    pthread_barrier_wait(&barrier);
    h = 2; 
    pthread_barrier_wait(&barrier2);
    return NULL;
}

int main(int argc, char const *argv[])
{
    unsigned int capacity = 3;
    capacity -= 2;

    pthread_barrier_init(&barrier, NULL, capacity);
    ++capacity;
    pthread_barrier_init(&barrier2, NULL, capacity);
    ++capacity;

    pthread_t t1;
    pthread_create(&t1,NULL,f1,NULL);

    
    pthread_barrier_wait(&barrier);

    
    pthread_barrier_wait(&barrier2);
    h = 3; 

    return 0;
}
