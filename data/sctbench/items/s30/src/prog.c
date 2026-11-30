

#include <stdio.h>
#include <stdarg.h>
#include <pthread.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <netdb.h>
#include <pthread.h>
#include <semaphore.h>
#include <time.h>

#define _STDOUT		stdout
#define _STDERR		stderr
#define _STDIN		stdin

typedef unsigned int uint_t;
typedef const char cchar_t;
typedef pthread_t tid_t;

 
 
#define TRC_DISABLED	0
#define TRC_ENABLED	1

typedef uint_t tenable_t;
 


 
 
#define TRC_OFF		0
#define TRC_ON		1

typedef uint_t ton_t;
 


 
 
#define TRC_NONE	0
#define TRC0		1	
#define TRC1		2	
#define TRC2		4
#define TRC3		8
#define TRC4		16
#define TRC5		32
#define TRC_ERR		64	
#define TRC_ALL		TRC0|TRC1|TRC2|TRC3|TRC4|TRC5|TRC_ERR

typedef uint_t tlevel_t;
 


 
 
#define TRC_SERV_OFF	0
#define TRC_SERV_ON	1

typedef uint_t tserver_t;
 


 
 
#define TRCA_ENTER		0	
#define TRCA_RETURN		1	
#define TRCA_VOID_RETURN	2	
#define TRCA_PRINT		3	
#define TRCA_ERROR		4	

typedef uint_t taction_t;
 

extern tenable_t _trc; 


extern int trc_init(cchar_t *file, tenable_t trc, ton_t on, tlevel_t level, uint_t umax, tserver_t server);
extern void trc_end();
extern int trc_file(cchar_t *file);
extern int trc_add_thread(cchar_t *tname, tid_t id);
extern int trc_remove_thread(tid_t id);
extern void trc_turn_on();
extern void trc_turn_off();
extern int trc_turn_thread_on(tid_t id);
extern int trc_turn_thread_off(tid_t id);
extern int trc_turn_unit_on(uint_t i);
extern int trc_turn_unit_off(uint_t i);
extern int trc_set_level(tlevel_t l);
extern int trc_add_level(tlevel_t l);
extern int trc_remove_level(tlevel_t l);
extern int trc_set_thread_level(tlevel_t l, tid_t id);
extern int trc_add_thread_level(tlevel_t l, tid_t id);
extern int trc_remove_thread_level(tlevel_t l, tid_t id);
extern int trc_set_unit_level(uint_t i, tlevel_t level);
extern int trc_add_unit_level(uint_t i, tlevel_t level);
extern int trc_remove_unit_level(uint_t i, tlevel_t level);
extern char *trc_varargs(const char  *fmt, ...);
extern void trc_trace(taction_t a, uint_t i, tlevel_t tlevel, cchar_t *file,uint_t line, cchar_t *fn, cchar_t *kword, cchar_t *s);
extern void trc_state();
extern void trc_print_threads();


 



 




#define TRC_INIT_DEFAULT() trc_init(_STDOUT, TRC_DISABLED, TRC_ON, TRC_ERR,  100, 0)

 










#define TRC_INIT(a,b,c,d,e,f) trc_init(a, b, c, d, e, f)


 




#define TRC_END() trc_end()


 





#define TRC_FILE(a) trc_file(a)


 




#define TRC_ENABLE() \
	_trc = TRC_ENABLED


 




#define TRC_DISABLE() \
	_trc = TRC_DISABLED


 







#define TRC_ADD_THREAD(a,b) trc_add_thread(a,b)


 






#define TRC_REMOVE_THREAD(a) trc_remove_thread(a)


 




#define TRC_TURN_ON() trc_turn_on()


 




#define TRC_TURN_OFF() trc_turn_off()


 






#define TRC_TURN_THREAD_ON(a) trc_turn_thread_on(a)


 






#define TRC_TURN_THREAD_OFF(a) trc_turn_thread_off(a)

 





#define TRC_TURN_UNIT_ON(a) trc_turn_unit_on(a)


 





#define TRC_TURN_UNIT_OFF(a) trc_turn_unit_off(a)


 





#define TRC_SET_LEVEL(a) trc_set_level(a)


 





#define TRC_ADD_LEVEL(a) trc_add_level(a)


 





#define TRC_REMOVE_LEVEL(a) trc_remove_level(a)


 






#define TRC_SET_THREAD_LEVEL(a, b) trc_set_thread_level(a, b)


 






#define TRC_ADD_THREAD_LEVEL(a, b) trc_add_thread_level(a, b)


 






#define TRC_REMOVE_THREAD_LEVEL(a, b) trc_remove_thread_level(a, b)


 






#define TRC_SET_UNIT_LEVEL(a, b) trc_set_unit_level(a, b)


 






#define TRC_ADD_UNIT_LEVEL(a, b) trc_add_unit_level(a, b)


 






#define TRC_REMOVE_UNIT_LEVEL(a, b) trc_remove_unit_level(a, b)



 









#define TRC_ENTER(a,b,c) \
	if(_trc) \
		trc_trace(TRCA_ENTER, a, b, __FILE__, __LINE__, __FUNCTION__, NULL, trc_varargs c)

 











#define TRC_RETURN(a,b,c,d){ \
	if(_trc) \
		trc_trace(TRCA_RETURN, a, b, __FILE__, __LINE__, __FUNCTION__, NULL, trc_varargs c); \
   	return(d); \
}


 








#define TRC_VOID_RETURN(a,b){ \
	if(_trc) \
		trc_trace(TRCA_VOID_RETURN, a, b, __FILE__, __LINE__, __FUNCTION__, NULL, NULL); \
	return; \
}


 









#define TRC_PRINT(a,b,c) \
	if(_trc) \
		trc_trace(TRCA_PRINT, a, b, __FILE__, __LINE__, __FUNCTION__, NULL,trc_varargs c)


 








#define TRC_ERROR(a,b) \
	if(_trc) \
		trc_trace(TRCA_ERROR, a, TRC_ERR, __FILE__, __LINE__, __FUNCTION__, NULL, trc_varargs b)


 
#define TRC_PRINT_THREADS() trc_print_threads()
#define TRC_STATE() trc_state()




#define TRC_PORT 2013

#define SYSFILE(a) ((a == _STDOUT) || (a == _STDERR))  

tenable_t _trc = TRC_DISABLED;		 
static ton_t _on = TRC_OFF;		 	
static tlevel_t _tlevel = TRC_NONE;	 
static FILE *_fp = NULL;		 
static tserver_t  _server = 0;		 
static int _msgs = 0;			 
static pthread_t _sid;			 
static int _serv_sockfd;		 
static sem_t _startclient;		 
static int _initialised = 0;		 


  

#define T1	30		 
#define T2	4		 
#define T3	30		 
#define T4	30		 
#define T5	1024		 
#define TRACELEN (T1 + T2 + T3 + T4 + T5) 

 
#define WSPACEMAX (T1 + T2 + T3)	
#define WSPACELEN(a) WSPACEMAX - a


 
 
 

 
typedef struct tthread_t{
	tid_t id;
	char name[T3];	
	int on;
	tlevel_t level;
	char wspace[WSPACEMAX];	
	char fmt[T5];
	char trace[TRACELEN];
	struct tthread_t *next;	
} tthread_t;

#define THRDMAX	307	  
#define HASH(a)  abs(a % THRDMAX)

static tthread_t *_thread[THRDMAX]; 	 
static uint_t _numthreads = 0;	
static pthread_mutex_t _hashmutex;	 
static int _hashreads = 0;
static sem_t _hashsem;

 
typedef struct tunit_t{
	int on;
	tlevel_t level;
}tunit_t;

#define UNITMAX 1000
static tunit_t *_unit = NULL;		 
static uint_t _unitmax = 0;		 

 
 
#define HASH_READ_ENTER() \
	pthread_mutex_lock(&_hashmutex); \
	if(!_hashreads) \
		sem_wait(&_hashsem); \
	_hashreads++; \
	pthread_mutex_unlock(&_hashmutex);

#define HASH_READ_EXIT() \
	pthread_mutex_lock(&_hashmutex); \
	--_hashreads; \
	if(!_hashreads) \
		sem_post(&_hashsem); \
	pthread_mutex_unlock(&_hashmutex);

#define HASH_WRITE_ENTER() sem_wait(&_hashsem)
#define HASH_WRITE_EXIT() sem_post(&_hashsem)


 
int trc_file(cchar_t *file);	
void *trc_start_server(void);
int trc_stop_server();

 








int trc_init(cchar_t *file, tenable_t trc, ton_t on, tlevel_t level, uint_t umax, tserver_t server)
{
	int i, ret = 0;

	if(_initialised) return 1;

	_trc = trc;
	_on = on;
	_tlevel = level;
	_server = server;

	if(trc_file(file))
		return 1;
	
	for(i=0; i<THRDMAX; i++)
		_thread[i] = NULL;

	 
	if(umax > 0){
		_unitmax = umax;
		_unit = (tunit_t *)malloc(sizeof(tunit_t)*_unitmax);
		for(i=0; i<_unitmax; i++){
			_unit[i].on = TRC_OFF;
			_unit[i].level = TRC_ALL;
		}
	}

	if(pthread_mutex_init(&_hashmutex, NULL))
		return 1;

	sem_init(&_hashsem, 0, 1);
	sem_init(&_startclient, 0, 1);

	 
	if(_server == TRC_SERV_ON){
		sem_wait(&_startclient);
		if(pthread_create(&_sid, NULL, trc_start_server, NULL)){
			trc_end();
			return 1;	
		}
		trc_start_client();
	}

	_initialised = 1;

	return 0;
}

 



void trc_end()
{
	int i;
	tthread_t *cur, *next;

	_trc = TRC_DISABLED;

	if(_server){
		trc_stop_server();
		pthread_join(_sid, NULL);
		trc_stop_client();
	}

	for(i=0; i<THRDMAX; i++){
		for(cur=_thread[i]; cur !=NULL; cur = next){
			next = cur->next;
			free(cur);
		}
	}

	pthread_mutex_destroy(&_hashmutex);
	sem_destroy(&_hashsem);
	sem_destroy(&_startclient);

	if(!SYSFILE(_fp))
		fclose(_fp);

	_initialised = 0;
}


 




int trc_file(cchar_t *file)
{
	if(_fp && !SYSFILE(_fp))
		fclose(_fp);
	
	if(!file)
		_fp = _STDOUT;
	else if(!(_fp = fopen(file, "w")))
		return 1; 

	return 0;
}

 




tthread_t *trc_thread(tid_t id)
{
	tthread_t *t = NULL;
	int index;
	
	index = HASH((int)id);
	t =  _thread[index];

	 
	for(t=_thread[index]; t!=NULL; t=t->next)
		if(t->id == id)
			break;
	return t; 
}

 




void trc_print_threads()
{
	int i;
	tthread_t *t = NULL;

	HASH_WRITE_ENTER();
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			printf("t->id: %d\t t->name: %s\t t->level: %d\tt->on: %d\n", 
				t->id, t->name, t->level, t->on);
	HASH_WRITE_EXIT();
}

 






int trc_add_thread(cchar_t *tname, tid_t id)
{
	uint_t i;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_WRITE_ENTER();
	if(t = trc_thread(id)){
		
		if(tname)
			sprintf(t->name, "%s", tname);
		else
			sprintf(t->name, "%d", id);
	}
	else{

		t = (tthread_t *)malloc(sizeof(tthread_t));
		if(!t){
			HASH_WRITE_EXIT();
			return 1;
		}

		i = HASH((int)id);
		t->id = id;
		
		if(tname)
			sprintf(t->name, "%s", tname);
		else
			sprintf(t->name, "%d", id);
		t->on = _on; 
		t->level = _tlevel;
		memset(t->wspace, ' ', WSPACEMAX);

		t->next = _thread[i];
		_thread[i] = t;
		_numthreads++;
	}
	HASH_WRITE_EXIT();

	return 0;
}

 





int trc_remove_thread(tid_t id)
{
	int i, ret = 1;
	tthread_t *cur, *next;

	if(id == 0)
		id = pthread_self();
	
	HASH_WRITE_ENTER();
	i = HASH((int)id);

	
	if(_thread[i] && _thread[i]->id == id){
		cur = _thread[i];
		_thread[i] = cur->next;
		free(cur);
		_numthreads--;
		ret = 0;
	}
	
	else{
		for(cur=_thread[i]; cur!=NULL; cur=cur->next){
			next = cur->next;
			if(next && (next->id == id)){
				cur->next = next->next;
				free(next);
				_numthreads--;
				ret = 0;
			}
		}
	}
	HASH_WRITE_EXIT();

	return ret;
}

 




void trc_turn_on()
{
	uint_t i;
	tthread_t *t = NULL;

	HASH_WRITE_ENTER();
	_on = TRC_ON;
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			t->on = 1;
	HASH_WRITE_EXIT();
}

 




void trc_turn_off()
{
	uint_t i;
	tthread_t *t = NULL;

	HASH_WRITE_ENTER();
	_on = TRC_OFF;
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			t->on = 0;
	HASH_WRITE_EXIT();
}

 





int trc_turn_thread_on(tid_t id)
{
	int ret = 1;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_READ_ENTER();
	if(t = trc_thread(id)){
		t->on = TRC_ON;
		ret = 0;
	}
	HASH_READ_EXIT();
	
	return ret;
}

 





int trc_turn_thread_off(tid_t id)
{
	int ret = 1;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_READ_ENTER();
	if(t = trc_thread(id)){
		t->on = TRC_OFF;
		ret = 0;
	}
	HASH_READ_EXIT();
	
	return ret;
}

 





int trc_turn_unit_on(uint_t i)
{
	int ret = 1;

	if(_unitmax == 0 || i<0 || i>=_unitmax)
		return ret;

	 
	HASH_WRITE_ENTER();
	if(i < UNITMAX){
		_unit[i].on = TRC_ON;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 





int trc_turn_unit_off(uint_t i)
{
	int ret = 1;

	if(_unitmax == 0 || i<0 || i>=_unitmax)
		return ret;

	 
	HASH_WRITE_ENTER();
	if(i < UNITMAX){
		_unit[i].on = TRC_OFF;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 





int trc_valid_level(tlevel_t tlevel)
{
	return ((tlevel & ~(TRC_ALL)) == 0) ;
}

 





int trc_set_level(tlevel_t level)
{
	uint_t i;
	tthread_t *t = NULL;

	if(!trc_valid_level(level))
		return 1;

	HASH_WRITE_ENTER();
	_tlevel = level;
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			t->level = level;
	HASH_WRITE_EXIT();

	return 0;
}

 





int trc_add_level(tlevel_t level)
{
	uint_t i;
	tthread_t *t = NULL;

	if(!trc_valid_level(level)) return 1;

	HASH_WRITE_ENTER();
	_tlevel |= level;
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			t->level |= level;
	HASH_WRITE_EXIT();

	return 0;
}

 





int trc_remove_level(tlevel_t level)
{
	uint_t i;
	tthread_t *t = NULL;

	if(!trc_valid_level(level)) return 1;

	HASH_WRITE_ENTER();
	_tlevel &= ~level;
	for(i=0; i<THRDMAX; i++)
		for(t=_thread[i]; _thread[i] && t!=NULL; t=t->next)
			t->level &= ~level;
	HASH_WRITE_EXIT();

	return 0;
}

 






int trc_set_thread_level(tlevel_t level, tid_t id)
{
	int ret = 1;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_WRITE_ENTER();
	if((t = trc_thread(id)) && trc_valid_level(level)){
		t->level = level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 






int trc_add_thread_level(tlevel_t level, tid_t id)
{
	int ret = 1;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_WRITE_ENTER();
	if((t = trc_thread(id)) && trc_valid_level(level)){
		t->level |= level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 






int trc_remove_thread_level(tlevel_t level, tid_t id)
{
	int ret = 1;
	tthread_t *t = NULL;

	if(id == 0)
		id = pthread_self();

	HASH_WRITE_ENTER();
	if((t = trc_thread(id)) && trc_valid_level(level)){
		t->level &= ~level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 






int trc_set_unit_level(uint_t i, tlevel_t level)
{
	int ret = 1;

	if(_unitmax == 0 || i<0 || i>=_unitmax)
		return ret;

	 
	HASH_WRITE_ENTER();
	if(i < UNITMAX && trc_valid_level(level)){
		_unit[i].level = level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 






int trc_add_unit_level(uint_t i, tlevel_t level)
{
	int ret = 1;

	if(_unitmax == 0 || i<0 || i>=_unitmax)
		return ret;

	 
	HASH_WRITE_ENTER();
	if(i < UNITMAX  && trc_valid_level(level)){
		_unit[i].level |= level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}

 






int trc_remove_unit_level(uint_t i, tlevel_t level)
{
	int ret = 1;

	if(_unitmax == 0 || i<0 || i>=_unitmax)
		return ret;

	 
	HASH_WRITE_ENTER();
	if(i < UNITMAX && trc_valid_level(level)){
		_unit[i].level &= ~level;
		ret = 0;
	}
	HASH_WRITE_EXIT();

	return ret;
}


 




void trc_state()
{
	printf("_trc: %d\t_level: %d\t_t: %d\t", _trc, _tlevel, _server);
	if(_fp == _STDOUT)
		printf("_fp: _STDOUT");
	else if(_fp)
		printf("_fp: user file");
	else
		printf("_fp: NULL");
	printf("\n");
}

 






char *trc_varargs(const char *fmt, ...)
{
	va_list args;
	tthread_t *t = NULL;

	HASH_READ_ENTER();
	if(t = trc_thread(pthread_self())){
		if(fmt){
			va_start(args, fmt);
			vsprintf(t->fmt, fmt, args);
			va_end(args);
		}
		else
			t->fmt[0] = NULL;
	}
	HASH_READ_EXIT();

	return t? t->fmt: NULL;
}

 










void trc_trace(taction_t a, uint_t i, tlevel_t level, cchar_t *file, uint_t line, cchar_t *fn, cchar_t *kword, cchar_t *s)
{
	int n;			 
	tthread_t *t;
	int num, bytesWritten;
	int unit, thread;
	time_t tim;
	struct tm *timeptr;
	char buf[64];

	HASH_READ_ENTER();
	
	 
	if(!_fp || !(t = trc_thread(pthread_self()))){
		HASH_READ_EXIT();
		return;
	}

	 
	unit = _unitmax>0 && i>=0 && i<_unitmax && _unit[i].on && ((_unit[i].level & level)!=0); 
	thread = t->on && ((t->level & level)!=0);
	if(!unit && !thread){
		HASH_READ_EXIT();
		return;
	}

	time(&tim);
	timeptr = localtime(&tim);
	strftime(buf, 64, "%D-%T", timeptr);

	 
	sprintf(t->trace, "%s:%s:%d:%s:%n", buf, file, line, t->name, &n);
	t->wspace[WSPACELEN(n)] = '\0';	

	switch(a){
	case(TRCA_ENTER):
		sprintf(t->trace+n, "%senter %s(%s)\n", t->wspace, fn, s);
		break;
	case(TRCA_RETURN):
		sprintf(t->trace+n, "%sreturn %s(%s)\n", t->wspace, fn, s);
			break;
	case(TRCA_VOID_RETURN):
		sprintf(t->trace+n, "%s%s: return\n", t->wspace, fn);
			break;
	case(TRCA_PRINT):
		sprintf(t->trace+n, "%s%s\n", t->wspace, s);
			break;
	case(TRCA_ERROR):
		sprintf(t->trace+n, "%sERROR in fn %s: %s\n", t->wspace, fn, s);
			break;
	}
	
	t->wspace[WSPACELEN(n)] = ' ';	

	 
	if(_server){	
		num = 0;
		for(bytesWritten=0; bytesWritten<TRACELEN; bytesWritten+=num)
			num = write(_serv_sockfd, 
				(void*)((char *)t->trace + bytesWritten),
				 TRACELEN - bytesWritten);

		if(bytesWritten == TRACELEN){
			_msgs ++;
                    fprintf(stderr, "_msgs++  , _msgs= %d \n", _msgs);
                }
	}
	else{
		fprintf(_fp, "%s", t->trace);
		_msgs++;
	}
	HASH_READ_EXIT();
}

 



int trc_start_client()
{
	int nread;
	struct sockaddr_in serv_addr = {0};
	char name[1024];
	struct hostent *hostptr = NULL;

	sem_wait(&_startclient);

	 
	if((_serv_sockfd = socket(AF_INET, SOCK_STREAM, 0)) < 0){
		perror(NULL);
		return 1;
	}

	gethostname(name, 1024);

	hostptr = gethostbyname(name);

	(void) memset(&serv_addr, 0, sizeof(serv_addr));
	(void) memcpy(&serv_addr.sin_addr, hostptr->h_addr, hostptr->h_length);

	 
	serv_addr.sin_family = AF_INET;
	serv_addr.sin_port = htons(TRC_PORT);

	if(connect(_serv_sockfd, (struct sockaddr *)&serv_addr, sizeof(serv_addr)) < 0){
		printf("connect error\n");
		perror(NULL);
		return 1;
	}	

	return 0;
}

int trc_stop_client()
{
	close(_serv_sockfd);
}

 



void *trc_start_server(void)
{
	char buf[TRACELEN];
	int sockfd, client_sockfd;
	int status = 0, on =1;
	int nread, len;
	struct sockaddr_in serv_addr, client_addr;

	 
	if((sockfd = socket(AF_INET, SOCK_STREAM, 0)) < 0){
		perror(NULL);
		return NULL;
	}

	 
	status = setsockopt(sockfd, SOL_SOCKET, SO_REUSEADDR,
		(const char *)&on, sizeof(on));
	if(status == -1){
		perror("setsockopt(..., SO_REUSEADDR,...)");
		return NULL;
	}

	 
	serv_addr.sin_family = AF_INET;
	serv_addr.sin_addr.s_addr = htonl(INADDR_ANY);
	serv_addr.sin_port = htons(TRC_PORT);

	if(bind(sockfd, &serv_addr, sizeof(serv_addr)) < 0){
		perror(NULL);
		return NULL;
	}

	 
	listen(sockfd, 1);

	 
	sem_post(&_startclient);
	
	len = sizeof(client_addr);
	client_sockfd = accept(sockfd, &client_addr, &len);

	while((_server && (client_sockfd != -1))|| _msgs){
		nread = 0;
		while((nread += read(client_sockfd, buf, TRACELEN)) < TRACELEN)
			;
		_msgs--;
		fprintf(stderr, "msg--  %d\n", _msgs);
		fprintf(_fp, "%s", buf);
	}
	close(client_sockfd);

	return NULL;
}

int trc_stop_server()
{
	return (_server = 0);
}





void *thread1(void *);
void *thread2(void *);

int main(int argc, char **argv)
{
  int x = (int) argv[1][0];
  
  printf("In main function\n");
  int i = 6;
  tid_t tid1, tid2;
  
  TRC_INIT(NULL, TRC_ENABLED, TRC_ON, TRC0, 0, TRC_SERV_OFF);
  TRC_ADD_THREAD(argv[0], 0);
  
  if(pthread_create(&tid1, NULL, thread1, &x))
    return 1;
  
  if(pthread_create(&tid2, NULL, thread2, &x))
    return 1;

  TRC_PRINT(0, TRC0, ("i=%d", 0)); 
  TRC_ERROR(0,  ("mystring=%s", "stringval")); 
  
  
  pthread_join(tid1, NULL);
  TRC_REMOVE_THREAD(tid1);
  pthread_join(tid2, NULL);
  TRC_REMOVE_THREAD(tid2);
  TRC_RETURN(0, TRC0, ("%d", i), i); 
  TRC_END();	
}

void *thread1(void *arg)
{
  printf("Executing trace end 1\n");
  TRC_END();
  return 0;
}

void *thread2(void *arg)
{
  if((*(int*)arg) == 'b'){
    printf("Executing trace end 2\n");
    TRC_END();
  }
  return 0;
}


