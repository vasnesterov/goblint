#!/bin/bash
# Scheduling shim: only delays threads at mutex operations (no logic change).
# Forces order: main inc-section -> child dec-section -> main dec-section.
cat > sched.c <<'EOF'
#define _GNU_SOURCE
#include <pthread.h>
#include <dlfcn.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <time.h>
static volatile int main_unlocks = 0, child_unlocks = 0, main_locks = 0;
static int is_main(void){ return syscall(SYS_gettid) == getpid(); }
static void nap(void){ struct timespec t={0,100000}; nanosleep(&t,0); }
int pthread_mutex_lock(pthread_mutex_t *m){
  static int (*real)(pthread_mutex_t*);
  if(!real) real = dlsym(RTLD_NEXT,"pthread_mutex_lock");
  if(is_main()){
    int n = __atomic_add_fetch(&main_locks,1,__ATOMIC_SEQ_CST);
    if(n==2){ for(int i=0;i<20000 && !__atomic_load_n(&child_unlocks,__ATOMIC_SEQ_CST);i++) nap(); }
  } else {
    for(int i=0;i<20000 && !__atomic_load_n(&main_unlocks,__ATOMIC_SEQ_CST);i++) nap();
  }
  return real(m);
}
struct tramp { void *(*fn)(void*); void *arg; };
static struct tramp T;
static void *tramp_fn(void *p){
  struct tramp *t = p;
  for(int i=0;i<20000 && !__atomic_load_n(&main_unlocks,__ATOMIC_SEQ_CST);i++) nap();
  return t->fn(t->arg);
}
int pthread_create(pthread_t *th, const pthread_attr_t *a, void *(*fn)(void*), void *arg){
  static int (*real)(pthread_t*, const pthread_attr_t*, void *(*)(void*), void*);
  if(!real) real = dlsym(RTLD_NEXT,"pthread_create");
  T.fn = fn; T.arg = arg;
  return real(th, a, tramp_fn, &T);
}
int pthread_mutex_unlock(pthread_mutex_t *m){
  static int (*real)(pthread_mutex_t*);
  if(!real) real = dlsym(RTLD_NEXT,"pthread_mutex_unlock");
  int r = real(m);
  if(is_main()) __atomic_add_fetch(&main_unlocks,1,__ATOMIC_SEQ_CST);
  else __atomic_add_fetch(&child_unlocks,1,__ATOMIC_SEQ_CST);
  return r;
}
EOF
gcc -O1 -shared -fPIC -o sched.so sched.c -ldl
end=$((SECONDS+10))
for i in $(seq 40); do
  [ $SECONDS -ge $end ] && break
  out=$(LD_PRELOAD="$PWD/sched.so" "$BIN" 2>&1)
  echo "$out" >&2
  if echo "$out" | grep -q "prog.c:64"; then break; fi
done
