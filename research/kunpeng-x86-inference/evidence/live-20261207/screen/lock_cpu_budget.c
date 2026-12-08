/* Run a benchmark with an inherited CPU mask. Block later affinity changes
 * because these containers expose read-only cgroup CPU controllers. */
#define _GNU_SOURCE
#include <errno.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <sched.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <unistd.h>

int main(int argc, char **argv) {
    if (argc < 4) return 2;
    char *end;
    long first = strtol(argv[1], &end, 10);
    if (*end || first < 0) return 2;
    long count = strtol(argv[2], &end, 10);
    if (*end || count < 1 || first >= CPU_SETSIZE || count > CPU_SETSIZE-first) return 2;
    cpu_set_t requested, effective;
    CPU_ZERO(&requested);
    for (long i=first; i<first+count; ++i) CPU_SET(i, &requested);
    if (sched_setaffinity(0,sizeof(requested),&requested) ||
        sched_getaffinity(0,sizeof(effective),&effective) || !CPU_EQUAL(&requested,&effective)) {
        perror("initial CPU mask"); return 1;
    }
    struct sock_filter filter[] = {
        BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_sched_setaffinity, 0, 1),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | EPERM),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW)
    };
    struct sock_fprog program = {.len=sizeof(filter)/sizeof(filter[0]),.filter=filter};
    if (prctl(PR_SET_NO_NEW_PRIVS,1,0,0,0) ||
        prctl(PR_SET_SECCOMP,SECCOMP_MODE_FILTER,&program)) {
        perror("lock CPU affinity"); return 1;
    }
    if (sched_setaffinity(0,sizeof(requested),&requested)!=-1 || errno!=EPERM) {
        fprintf(stderr,"affinity lock self-check failed\n"); return 1;
    }
    execvp(argv[3], argv+3);
    perror("execvp"); return 1;
}
