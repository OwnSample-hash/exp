; Linux x86-64 syscall macros
; generated 2026-11-14T23:36:25Z from https://syscall.sh/x64/syscalls.json
; kernel: 7.3

%ifndef SYSCALL_MACROS_INC
%define SYSCALL_MACROS_INC

; 0: read(unsigned int fd, char *buf, size_t count)
%macro SC_read 3
	mov rax, 0x00
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 1: write(unsigned int fd, const char *buf, size_t count)
%macro SC_write 3
	mov rax, 0x01
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 2: open(const char *filename, int flags, umode_t mode)
%macro SC_open 3
	mov rax, 0x02
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 3: close(unsigned int fd)
%macro SC_close 1
	mov rax, 0x03
	mov rdi, %1
	syscall
%endmacro

; 4: stat(const char *filename, struct stat *statbuf)
%macro SC_stat 2
	mov rax, 0x04
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 5: fstat(unsigned int fd, struct stat *statbuf)
%macro SC_fstat 2
	mov rax, 0x05
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 6: lstat(const char *filename, struct stat *statbuf)
%macro SC_lstat 2
	mov rax, 0x06
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 7: poll(struct pollfd *ufds, unsigned int nfds, int timeout_msecs)
%macro SC_poll 3
	mov rax, 0x07
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 8: lseek(unsigned int fd, off_t offset, unsigned int whence)
%macro SC_lseek 3
	mov rax, 0x08
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 9: mmap(unsigned long addr, unsigned long len, unsigned long prot, unsigned long flags, unsigned long fd, unsigned long off)
%macro SC_mmap 6
	mov rax, 0x09
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 10: mprotect(unsigned long start, size_t len, unsigned long prot)
%macro SC_mprotect 3
	mov rax, 0x0A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 11: munmap(unsigned long addr, size_t len)
%macro SC_munmap 2
	mov rax, 0x0B
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 12: brk(unsigned long brk)
%macro SC_brk 1
	mov rax, 0x0C
	mov rdi, %1
	syscall
%endmacro

; 13: rt_sigaction(int sig, const struct sigaction *act, struct sigaction *oact, size_t sigsetsize)
%macro SC_rt_sigaction 4
	mov rax, 0x0D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 14: rt_sigprocmask(int how, sigset_t *nset, sigset_t *oset, size_t sigsetsize)
%macro SC_rt_sigprocmask 4
	mov rax, 0x0E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 15: rt_sigreturn()
%macro SC_rt_sigreturn 0
	mov rax, 0x0F
	syscall
%endmacro

; 16: ioctl(unsigned int fd, unsigned int cmd, unsigned long arg)
%macro SC_ioctl 3
	mov rax, 0x10
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 17: pread64(unsigned int fd, char *buf, size_t count, loff_t pos)
%macro SC_pread64 4
	mov rax, 0x11
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 18: pwrite64(unsigned int fd, const char *buf, size_t count, loff_t pos)
%macro SC_pwrite64 4
	mov rax, 0x12
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 19: readv(unsigned long fd, const struct iovec *vec, unsigned long vlen)
%macro SC_readv 3
	mov rax, 0x13
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 20: writev(unsigned long fd, const struct iovec *vec, unsigned long vlen)
%macro SC_writev 3
	mov rax, 0x14
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 21: access(const char *filename, int mode)
%macro SC_access 2
	mov rax, 0x15
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 22: pipe(int *fildes)
%macro SC_pipe 1
	mov rax, 0x16
	mov rdi, %1
	syscall
%endmacro

; 23: select(int n, fd_set *inp, fd_set *outp, fd_set *exp, struct __kernel_old_timeval *tvp)
%macro SC_select 5
	mov rax, 0x17
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 24: sched_yield()
%macro SC_sched_yield 0
	mov rax, 0x18
	syscall
%endmacro

; 25: mremap(unsigned long addr, unsigned long old_len, unsigned long new_len, unsigned long flags, unsigned long new_addr)
%macro SC_mremap 5
	mov rax, 0x19
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 26: msync(unsigned long start, size_t len, int flags)
%macro SC_msync 3
	mov rax, 0x1A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 27: mincore(unsigned long start, size_t len, unsigned char *vec)
%macro SC_mincore 3
	mov rax, 0x1B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 28: madvise(unsigned long start, size_t len, int behavior)
%macro SC_madvise 3
	mov rax, 0x1C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 29: shmget(key_t key, size_t size, int flag)
%macro SC_shmget 3
	mov rax, 0x1D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 30: shmat(int shmid, char *shmaddr, int shmflg)
%macro SC_shmat 3
	mov rax, 0x1E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 31: shmctl(int shmid, int cmd, struct shmid_ds *buf)
%macro SC_shmctl 3
	mov rax, 0x1F
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 32: dup(unsigned int fildes)
%macro SC_dup 1
	mov rax, 0x20
	mov rdi, %1
	syscall
%endmacro

; 33: dup2(unsigned int oldfd, unsigned int newfd)
%macro SC_dup2 2
	mov rax, 0x21
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 34: pause()
%macro SC_pause 0
	mov rax, 0x22
	syscall
%endmacro

; 35: nanosleep(struct __kernel_timespec *rqtp, struct __kernel_timespec *rmtp)
%macro SC_nanosleep 2
	mov rax, 0x23
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 36: getitimer(int which, struct __kernel_old_itimerval *value)
%macro SC_getitimer 2
	mov rax, 0x24
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 37: alarm(unsigned int seconds)
%macro SC_alarm 1
	mov rax, 0x25
	mov rdi, %1
	syscall
%endmacro

; 38: setitimer(int which, struct __kernel_old_itimerval *value, struct __kernel_old_itimerval *ovalue)
%macro SC_setitimer 3
	mov rax, 0x26
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 39: getpid()
%macro SC_getpid 0
	mov rax, 0x27
	syscall
%endmacro

; 40: sendfile(int out_fd, int in_fd, loff_t *offset, size_t count)
%macro SC_sendfile 4
	mov rax, 0x28
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 41: socket(int family, int type, int protocol)
%macro SC_socket 3
	mov rax, 0x29
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 42: connect(int fd, struct sockaddr *uservaddr, int addrlen)
%macro SC_connect 3
	mov rax, 0x2A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 43: accept(int fd, struct sockaddr *upeer_sockaddr, int *upeer_addrlen)
%macro SC_accept 3
	mov rax, 0x2B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 44: sendto(int fd, void *buff, size_t len, unsigned int flags, struct sockaddr *addr, int addr_len)
%macro SC_sendto 6
	mov rax, 0x2C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 45: recvfrom(int fd, void *ubuf, size_t size, unsigned int flags, struct sockaddr *addr, int *addr_len)
%macro SC_recvfrom 6
	mov rax, 0x2D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 46: sendmsg(int fd, struct user_msghdr *msg, unsigned int flags)
%macro SC_sendmsg 3
	mov rax, 0x2E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 47: recvmsg(int fd, struct user_msghdr *msg, unsigned int flags)
%macro SC_recvmsg 3
	mov rax, 0x2F
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 48: shutdown(int fd, int how)
%macro SC_shutdown 2
	mov rax, 0x30
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 49: bind(int fd, struct sockaddr *umyaddr, int addrlen)
%macro SC_bind 3
	mov rax, 0x31
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 50: listen(int fd, int backlog)
%macro SC_listen 2
	mov rax, 0x32
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 51: getsockname(int fd, struct sockaddr *usockaddr, int *usockaddr_len)
%macro SC_getsockname 3
	mov rax, 0x33
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 52: getpeername(int fd, struct sockaddr *usockaddr, int *usockaddr_len)
%macro SC_getpeername 3
	mov rax, 0x34
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 53: socketpair(int family, int type, int protocol, int *usockvec)
%macro SC_socketpair 4
	mov rax, 0x35
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 54: setsockopt(int fd, int level, int optname, char *optval, int optlen)
%macro SC_setsockopt 5
	mov rax, 0x36
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 55: getsockopt(int fd, int level, int optname, char *optval, int *optlen)
%macro SC_getsockopt 5
	mov rax, 0x37
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 56: clone(unsigned long clone_flags, unsigned long newsp, int *parent_tidptr, int *child_tidptr, unsigned long tls)
%macro SC_clone 5
	mov rax, 0x38
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 57: fork()
%macro SC_fork 0
	mov rax, 0x39
	syscall
%endmacro

; 58: vfork()
%macro SC_vfork 0
	mov rax, 0x3A
	syscall
%endmacro

; 59: execve(const char *filename, const char *const *argv, const char *const *envp)
%macro SC_execve 3
	mov rax, 0x3B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 60: exit(int error_code)
%macro SC_exit 1
	mov rax, 0x3C
	mov rdi, %1
	syscall
%endmacro

; 61: wait4(pid_t pid, int *stat_addr, int options, struct rusage *ru)
%macro SC_wait4 4
	mov rax, 0x3D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 62: kill(pid_t pid, int sig)
%macro SC_kill 2
	mov rax, 0x3E
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 63: uname(struct new_utsname *name)
%macro SC_uname 1
	mov rax, 0x3F
	mov rdi, %1
	syscall
%endmacro

; 64: semget(key_t key, int nsems, int semflg)
%macro SC_semget 3
	mov rax, 0x40
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 65: semop(int semid, struct sembuf *sops, unsigned nsops)
%macro SC_semop 3
	mov rax, 0x41
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 66: semctl(int semid, int semnum, int cmd, unsigned long arg)
%macro SC_semctl 4
	mov rax, 0x42
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 67: shmdt(char *shmaddr)
%macro SC_shmdt 1
	mov rax, 0x43
	mov rdi, %1
	syscall
%endmacro

; 68: msgget(key_t key, int msgflg)
%macro SC_msgget 2
	mov rax, 0x44
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 69: msgsnd(int msqid, struct msgbuf *msgp, size_t msgsz, int msgflg)
%macro SC_msgsnd 4
	mov rax, 0x45
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 70: msgrcv(int msqid, struct msgbuf *msgp, size_t msgsz, long msgtyp, int msgflg)
%macro SC_msgrcv 5
	mov rax, 0x46
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 71: msgctl(int msqid, int cmd, struct msqid_ds *buf)
%macro SC_msgctl 3
	mov rax, 0x47
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 72: fcntl(unsigned int fd, unsigned int cmd, unsigned long arg)
%macro SC_fcntl 3
	mov rax, 0x48
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 73: flock(unsigned int fd, unsigned int cmd)
%macro SC_flock 2
	mov rax, 0x49
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 74: fsync(unsigned int fd)
%macro SC_fsync 1
	mov rax, 0x4A
	mov rdi, %1
	syscall
%endmacro

; 75: fdatasync(unsigned int fd)
%macro SC_fdatasync 1
	mov rax, 0x4B
	mov rdi, %1
	syscall
%endmacro

; 76: truncate(const char *path, long length)
%macro SC_truncate 2
	mov rax, 0x4C
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 77: ftruncate(unsigned int fd, off_t length)
%macro SC_ftruncate 2
	mov rax, 0x4D
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 78: getdents(unsigned int fd, struct linux_dirent *dirent, unsigned int count)
%macro SC_getdents 3
	mov rax, 0x4E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 79: getcwd(char *buf, unsigned long size)
%macro SC_getcwd 2
	mov rax, 0x4F
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 80: chdir(const char *filename)
%macro SC_chdir 1
	mov rax, 0x50
	mov rdi, %1
	syscall
%endmacro

; 81: fchdir(unsigned int fd)
%macro SC_fchdir 1
	mov rax, 0x51
	mov rdi, %1
	syscall
%endmacro

; 82: rename(const char *oldname, const char *newname)
%macro SC_rename 2
	mov rax, 0x52
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 83: mkdir(const char *pathname, umode_t mode)
%macro SC_mkdir 2
	mov rax, 0x53
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 84: rmdir(const char *pathname)
%macro SC_rmdir 1
	mov rax, 0x54
	mov rdi, %1
	syscall
%endmacro

; 85: creat(const char *pathname, umode_t mode)
%macro SC_creat 2
	mov rax, 0x55
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 86: link(const char *oldname, const char *newname)
%macro SC_link 2
	mov rax, 0x56
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 87: unlink(const char *pathname)
%macro SC_unlink 1
	mov rax, 0x57
	mov rdi, %1
	syscall
%endmacro

; 88: symlink(const char *old, const char *new)
%macro SC_symlink 2
	mov rax, 0x58
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 89: readlink(const char *path, char *buf, int bufsiz)
%macro SC_readlink 3
	mov rax, 0x59
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 90: chmod(const char *filename, umode_t mode)
%macro SC_chmod 2
	mov rax, 0x5A
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 91: fchmod(unsigned int fd, umode_t mode)
%macro SC_fchmod 2
	mov rax, 0x5B
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 92: chown(const char *filename, uid_t user, gid_t group)
%macro SC_chown 3
	mov rax, 0x5C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 93: fchown(unsigned int fd, uid_t user, gid_t group)
%macro SC_fchown 3
	mov rax, 0x5D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 94: lchown(const char *filename, uid_t user, gid_t group)
%macro SC_lchown 3
	mov rax, 0x5E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 95: umask(int mask)
%macro SC_umask 1
	mov rax, 0x5F
	mov rdi, %1
	syscall
%endmacro

; 96: gettimeofday(struct __kernel_old_timeval *tv, struct timezone *tz)
%macro SC_gettimeofday 2
	mov rax, 0x60
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 97: getrlimit(unsigned int resource, struct rlimit *rlim)
%macro SC_getrlimit 2
	mov rax, 0x61
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 98: getrusage(int who, struct rusage *ru)
%macro SC_getrusage 2
	mov rax, 0x62
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 99: sysinfo(struct sysinfo *info)
%macro SC_sysinfo 1
	mov rax, 0x63
	mov rdi, %1
	syscall
%endmacro

; 100: times(struct tms *tbuf)
%macro SC_times 1
	mov rax, 0x64
	mov rdi, %1
	syscall
%endmacro

; 101: ptrace(long request, long pid, unsigned long addr, unsigned long data)
%macro SC_ptrace 4
	mov rax, 0x65
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 102: getuid()
%macro SC_getuid 0
	mov rax, 0x66
	syscall
%endmacro

; 103: syslog(int type, char *buf, int len)
%macro SC_syslog 3
	mov rax, 0x67
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 104: getgid()
%macro SC_getgid 0
	mov rax, 0x68
	syscall
%endmacro

; 105: setuid(uid_t uid)
%macro SC_setuid 1
	mov rax, 0x69
	mov rdi, %1
	syscall
%endmacro

; 106: setgid(gid_t gid)
%macro SC_setgid 1
	mov rax, 0x6A
	mov rdi, %1
	syscall
%endmacro

; 107: geteuid()
%macro SC_geteuid 0
	mov rax, 0x6B
	syscall
%endmacro

; 108: getegid()
%macro SC_getegid 0
	mov rax, 0x6C
	syscall
%endmacro

; 109: setpgid(pid_t pid, pid_t pgid)
%macro SC_setpgid 2
	mov rax, 0x6D
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 110: getppid()
%macro SC_getppid 0
	mov rax, 0x6E
	syscall
%endmacro

; 111: getpgrp()
%macro SC_getpgrp 0
	mov rax, 0x6F
	syscall
%endmacro

; 112: setsid()
%macro SC_setsid 0
	mov rax, 0x70
	syscall
%endmacro

; 113: setreuid(uid_t ruid, uid_t euid)
%macro SC_setreuid 2
	mov rax, 0x71
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 114: setregid(gid_t rgid, gid_t egid)
%macro SC_setregid 2
	mov rax, 0x72
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 115: getgroups(int gidsetsize, gid_t *grouplist)
%macro SC_getgroups 2
	mov rax, 0x73
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 116: setgroups(int gidsetsize, gid_t *grouplist)
%macro SC_setgroups 2
	mov rax, 0x74
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 117: setresuid(uid_t ruid, uid_t euid, uid_t suid)
%macro SC_setresuid 3
	mov rax, 0x75
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 118: getresuid(uid_t *ruid, uid_t *euid, uid_t *suid)
%macro SC_getresuid 3
	mov rax, 0x76
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 119: setresgid(gid_t rgid, gid_t egid, gid_t sgid)
%macro SC_setresgid 3
	mov rax, 0x77
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 120: getresgid(gid_t *rgid, gid_t *egid, gid_t *sgid)
%macro SC_getresgid 3
	mov rax, 0x78
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 121: getpgid(pid_t pid)
%macro SC_getpgid 1
	mov rax, 0x79
	mov rdi, %1
	syscall
%endmacro

; 122: setfsuid(uid_t uid)
%macro SC_setfsuid 1
	mov rax, 0x7A
	mov rdi, %1
	syscall
%endmacro

; 123: setfsgid(gid_t gid)
%macro SC_setfsgid 1
	mov rax, 0x7B
	mov rdi, %1
	syscall
%endmacro

; 124: getsid(pid_t pid)
%macro SC_getsid 1
	mov rax, 0x7C
	mov rdi, %1
	syscall
%endmacro

; 125: capget(cap_user_header_t header, cap_user_data_t dataptr)
%macro SC_capget 2
	mov rax, 0x7D
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 126: capset(cap_user_header_t header, const cap_user_data_t data)
%macro SC_capset 2
	mov rax, 0x7E
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 127: rt_sigpending(sigset_t *uset, size_t sigsetsize)
%macro SC_rt_sigpending 2
	mov rax, 0x7F
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 128: rt_sigtimedwait(const sigset_t *uthese, siginfo_t *uinfo, const struct __kernel_timespec *uts, size_t sigsetsize)
%macro SC_rt_sigtimedwait 4
	mov rax, 0x80
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 129: rt_sigqueueinfo(pid_t pid, int sig, siginfo_t *uinfo)
%macro SC_rt_sigqueueinfo 3
	mov rax, 0x81
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 130: rt_sigsuspend(sigset_t *unewset, size_t sigsetsize)
%macro SC_rt_sigsuspend 2
	mov rax, 0x82
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 131: sigaltstack(const stack_t *uss, stack_t *uoss)
%macro SC_sigaltstack 2
	mov rax, 0x83
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 132: utime(char *filename, struct utimbuf *times)
%macro SC_utime 2
	mov rax, 0x84
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 133: mknod(const char *filename, umode_t mode, unsigned dev)
%macro SC_mknod 3
	mov rax, 0x85
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 135: personality(unsigned int personality)
%macro SC_personality 1
	mov rax, 0x87
	mov rdi, %1
	syscall
%endmacro

; 136: ustat(unsigned dev, struct ustat *ubuf)
%macro SC_ustat 2
	mov rax, 0x88
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 137: statfs(const char *path, struct statfs *buf)
%macro SC_statfs 2
	mov rax, 0x89
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 138: fstatfs(unsigned int fd, struct statfs *buf)
%macro SC_fstatfs 2
	mov rax, 0x8A
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 139: sysfs(int option, unsigned long arg1, unsigned long arg2)
%macro SC_sysfs 3
	mov rax, 0x8B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 140: getpriority(int which, int who)
%macro SC_getpriority 2
	mov rax, 0x8C
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 141: setpriority(int which, int who, int niceval)
%macro SC_setpriority 3
	mov rax, 0x8D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 142: sched_setparam(pid_t pid, struct sched_param *param)
%macro SC_sched_setparam 2
	mov rax, 0x8E
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 143: sched_getparam(pid_t pid, struct sched_param *param)
%macro SC_sched_getparam 2
	mov rax, 0x8F
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 144: sched_setscheduler(pid_t pid, int policy, struct sched_param *param)
%macro SC_sched_setscheduler 3
	mov rax, 0x90
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 145: sched_getscheduler(pid_t pid)
%macro SC_sched_getscheduler 1
	mov rax, 0x91
	mov rdi, %1
	syscall
%endmacro

; 146: sched_get_priority_max(int policy)
%macro SC_sched_get_priority_max 1
	mov rax, 0x92
	mov rdi, %1
	syscall
%endmacro

; 147: sched_get_priority_min(int policy)
%macro SC_sched_get_priority_min 1
	mov rax, 0x93
	mov rdi, %1
	syscall
%endmacro

; 148: sched_rr_get_interval(pid_t pid, struct __kernel_timespec *interval)
%macro SC_sched_rr_get_interval 2
	mov rax, 0x94
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 149: mlock(unsigned long start, size_t len)
%macro SC_mlock 2
	mov rax, 0x95
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 150: munlock(unsigned long start, size_t len)
%macro SC_munlock 2
	mov rax, 0x96
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 151: mlockall(int flags)
%macro SC_mlockall 1
	mov rax, 0x97
	mov rdi, %1
	syscall
%endmacro

; 152: munlockall()
%macro SC_munlockall 0
	mov rax, 0x98
	syscall
%endmacro

; 153: vhangup()
%macro SC_vhangup 0
	mov rax, 0x99
	syscall
%endmacro

; 154: modify_ldt(int func, void *ptr, unsigned long bytecount)
%macro SC_modify_ldt 3
	mov rax, 0x9A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 155: pivot_root(const char *new_root, const char *put_old)
%macro SC_pivot_root 2
	mov rax, 0x9B
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 156: _sysctl(struct __sysctl_args *args)  [removed in 5.9]
%macro SC__sysctl 1
	mov rax, 0x9C
	mov rdi, %1
	syscall
%endmacro

; 157: prctl(int option, unsigned long arg2, unsigned long arg3, unsigned long arg4, unsigned long arg5)
%macro SC_prctl 5
	mov rax, 0x9D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 158: arch_prctl(int option, unsigned long arg2)
%macro SC_arch_prctl 2
	mov rax, 0x9E
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 159: adjtimex(struct __kernel_timex *txc_p)
%macro SC_adjtimex 1
	mov rax, 0x9F
	mov rdi, %1
	syscall
%endmacro

; 160: setrlimit(unsigned int resource, struct rlimit *rlim)
%macro SC_setrlimit 2
	mov rax, 0xA0
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 161: chroot(const char *filename)
%macro SC_chroot 1
	mov rax, 0xA1
	mov rdi, %1
	syscall
%endmacro

; 162: sync()
%macro SC_sync 0
	mov rax, 0xA2
	syscall
%endmacro

; 163: acct(const char *name)
%macro SC_acct 1
	mov rax, 0xA3
	mov rdi, %1
	syscall
%endmacro

; 164: settimeofday(struct __kernel_old_timeval *tv, struct timezone *tz)
%macro SC_settimeofday 2
	mov rax, 0xA4
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 165: mount(char *dev_name, char *dir_name, char *type, unsigned long flags, void *data)
%macro SC_mount 5
	mov rax, 0xA5
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 166: umount2(char *name, int flags)
%macro SC_umount2 2
	mov rax, 0xA6
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 167: swapon(const char *specialfile, int swap_flags)
%macro SC_swapon 2
	mov rax, 0xA7
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 168: swapoff(const char *specialfile)
%macro SC_swapoff 1
	mov rax, 0xA8
	mov rdi, %1
	syscall
%endmacro

; 169: reboot(int magic1, int magic2, unsigned int cmd, void *arg)
%macro SC_reboot 4
	mov rax, 0xA9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 170: sethostname(char *name, int len)
%macro SC_sethostname 2
	mov rax, 0xAA
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 171: setdomainname(char *name, int len)
%macro SC_setdomainname 2
	mov rax, 0xAB
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 172: iopl(unsigned int level)
%macro SC_iopl 1
	mov rax, 0xAC
	mov rdi, %1
	syscall
%endmacro

; 173: ioperm(unsigned long from, unsigned long num, int turn_on)
%macro SC_ioperm 3
	mov rax, 0xAD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 175: init_module(void *umod, unsigned long len, const char *uargs)
%macro SC_init_module 3
	mov rax, 0xAF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 176: delete_module(const char *name_user, unsigned int flags)
%macro SC_delete_module 2
	mov rax, 0xB0
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 179: quotactl(unsigned int cmd, const char *special, qid_t id, void *addr)
%macro SC_quotactl 4
	mov rax, 0xB3
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 186: gettid()
%macro SC_gettid 0
	mov rax, 0xBA
	syscall
%endmacro

; 187: readahead(int fd, loff_t offset, size_t count)
%macro SC_readahead 3
	mov rax, 0xBB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 188: setxattr(const char *path, const char *name, const void *value, size_t size, int flags)
%macro SC_setxattr 5
	mov rax, 0xBC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 189: lsetxattr(const char *path, const char *name, const void *value, size_t size, int flags)
%macro SC_lsetxattr 5
	mov rax, 0xBD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 190: fsetxattr(int fd, const char *name, const void *value, size_t size, int flags)
%macro SC_fsetxattr 5
	mov rax, 0xBE
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 191: getxattr(const char *path, const char *name, void *value, size_t size)
%macro SC_getxattr 4
	mov rax, 0xBF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 192: lgetxattr(const char *path, const char *name, void *value, size_t size)
%macro SC_lgetxattr 4
	mov rax, 0xC0
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 193: fgetxattr(int fd, const char *name, void *value, size_t size)
%macro SC_fgetxattr 4
	mov rax, 0xC1
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 194: listxattr(const char *path, char *list, size_t size)
%macro SC_listxattr 3
	mov rax, 0xC2
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 195: llistxattr(const char *path, char *list, size_t size)
%macro SC_llistxattr 3
	mov rax, 0xC3
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 196: flistxattr(int fd, char *list, size_t size)
%macro SC_flistxattr 3
	mov rax, 0xC4
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 197: removexattr(const char *path, const char *name)
%macro SC_removexattr 2
	mov rax, 0xC5
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 198: lremovexattr(const char *path, const char *name)
%macro SC_lremovexattr 2
	mov rax, 0xC6
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 199: fremovexattr(int fd, const char *name)
%macro SC_fremovexattr 2
	mov rax, 0xC7
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 200: tkill(pid_t pid, int sig)
%macro SC_tkill 2
	mov rax, 0xC8
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 201: time(__kernel_old_time_t *tloc)
%macro SC_time 1
	mov rax, 0xC9
	mov rdi, %1
	syscall
%endmacro

; 202: futex(u32 *uaddr, int op, u32 val, const struct __kernel_timespec *utime, u32 *uaddr2, u32 val3)
%macro SC_futex 6
	mov rax, 0xCA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 203: sched_setaffinity(pid_t pid, unsigned int len, unsigned long *user_mask_ptr)
%macro SC_sched_setaffinity 3
	mov rax, 0xCB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 204: sched_getaffinity(pid_t pid, unsigned int len, unsigned long *user_mask_ptr)
%macro SC_sched_getaffinity 3
	mov rax, 0xCC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 206: io_setup(unsigned nr_events, aio_context_t *ctxp)
%macro SC_io_setup 2
	mov rax, 0xCE
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 207: io_destroy(aio_context_t ctx)
%macro SC_io_destroy 1
	mov rax, 0xCF
	mov rdi, %1
	syscall
%endmacro

; 208: io_getevents(aio_context_t ctx_id, long min_nr, long nr, struct io_event *events, struct __kernel_timespec *timeout)
%macro SC_io_getevents 5
	mov rax, 0xD0
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 209: io_submit(aio_context_t ctx_id, long nr, struct iocb * *iocbpp)
%macro SC_io_submit 3
	mov rax, 0xD1
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 210: io_cancel(aio_context_t ctx_id, struct iocb *iocb, struct io_event *result)
%macro SC_io_cancel 3
	mov rax, 0xD2
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 212: lookup_dcookie(u64 cookie64, char *buf, size_t len)  [removed in 6.7]
%macro SC_lookup_dcookie 3
	mov rax, 0xD4
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 213: epoll_create(int size)
%macro SC_epoll_create 1
	mov rax, 0xD5
	mov rdi, %1
	syscall
%endmacro

; 216: remap_file_pages(unsigned long start, unsigned long size, unsigned long prot, unsigned long pgoff, unsigned long flags)
%macro SC_remap_file_pages 5
	mov rax, 0xD8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 217: getdents64(unsigned int fd, struct linux_dirent64 *dirent, unsigned int count)
%macro SC_getdents64 3
	mov rax, 0xD9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 218: set_tid_address(int *tidptr)
%macro SC_set_tid_address 1
	mov rax, 0xDA
	mov rdi, %1
	syscall
%endmacro

; 219: restart_syscall()
%macro SC_restart_syscall 0
	mov rax, 0xDB
	syscall
%endmacro

; 220: semtimedop(int semid, struct sembuf *sops, unsigned nsops, const struct __kernel_timespec *timeout)
%macro SC_semtimedop 4
	mov rax, 0xDC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 221: fadvise64(int fd, loff_t offset, size_t len, int advice)
%macro SC_fadvise64 4
	mov rax, 0xDD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 222: timer_create(clockid_t which_clock, struct sigevent *timer_event_spec, timer_t *created_timer_id)
%macro SC_timer_create 3
	mov rax, 0xDE
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 223: timer_settime(timer_t timer_id, int flags, const struct __kernel_itimerspec *new_setting, struct __kernel_itimerspec *old_setting)
%macro SC_timer_settime 4
	mov rax, 0xDF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 224: timer_gettime(timer_t timer_id, struct __kernel_itimerspec *setting)
%macro SC_timer_gettime 2
	mov rax, 0xE0
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 225: timer_getoverrun(timer_t timer_id)
%macro SC_timer_getoverrun 1
	mov rax, 0xE1
	mov rdi, %1
	syscall
%endmacro

; 226: timer_delete(timer_t timer_id)
%macro SC_timer_delete 1
	mov rax, 0xE2
	mov rdi, %1
	syscall
%endmacro

; 227: clock_settime(clockid_t which_clock, const struct __kernel_timespec *tp)
%macro SC_clock_settime 2
	mov rax, 0xE3
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 228: clock_gettime(clockid_t which_clock, struct __kernel_timespec *tp)
%macro SC_clock_gettime 2
	mov rax, 0xE4
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 229: clock_getres(clockid_t which_clock, struct __kernel_timespec *tp)
%macro SC_clock_getres 2
	mov rax, 0xE5
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 230: clock_nanosleep(clockid_t which_clock, int flags, const struct __kernel_timespec *rqtp, struct __kernel_timespec *rmtp)
%macro SC_clock_nanosleep 4
	mov rax, 0xE6
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 231: exit_group(int error_code)
%macro SC_exit_group 1
	mov rax, 0xE7
	mov rdi, %1
	syscall
%endmacro

; 232: epoll_wait(int epfd, struct epoll_event *events, int maxevents, int timeout)
%macro SC_epoll_wait 4
	mov rax, 0xE8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 233: epoll_ctl(int epfd, int op, int fd, struct epoll_event *event)
%macro SC_epoll_ctl 4
	mov rax, 0xE9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 234: tgkill(pid_t tgid, pid_t pid, int sig)
%macro SC_tgkill 3
	mov rax, 0xEA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 235: utimes(char *filename, struct __kernel_old_timeval *utimes)
%macro SC_utimes 2
	mov rax, 0xEB
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 237: mbind(unsigned long start, unsigned long len, unsigned long mode, const unsigned long *nmask, unsigned long maxnode, unsigned flags)
%macro SC_mbind 6
	mov rax, 0xED
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 238: set_mempolicy(int mode, const unsigned long *nmask, unsigned long maxnode)
%macro SC_set_mempolicy 3
	mov rax, 0xEE
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 239: get_mempolicy(int *policy, unsigned long *nmask, unsigned long maxnode, unsigned long addr, unsigned long flags)
%macro SC_get_mempolicy 5
	mov rax, 0xEF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 240: mq_open(const char *name, int oflag, umode_t mode, struct mq_attr *attr)
%macro SC_mq_open 4
	mov rax, 0xF0
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 241: mq_unlink(const char *name)
%macro SC_mq_unlink 1
	mov rax, 0xF1
	mov rdi, %1
	syscall
%endmacro

; 242: mq_timedsend(mqd_t mqdes, const char *msg_ptr, size_t msg_len, unsigned int msg_prio, const struct __kernel_timespec *abs_timeout)
%macro SC_mq_timedsend 5
	mov rax, 0xF2
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 243: mq_timedreceive(mqd_t mqdes, char *msg_ptr, size_t msg_len, unsigned int *msg_prio, const struct __kernel_timespec *abs_timeout)
%macro SC_mq_timedreceive 5
	mov rax, 0xF3
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 244: mq_notify(mqd_t mqdes, const struct sigevent *notification)
%macro SC_mq_notify 2
	mov rax, 0xF4
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 245: mq_getsetattr(mqd_t mqdes, const struct mq_attr *mqstat, struct mq_attr *omqstat)
%macro SC_mq_getsetattr 3
	mov rax, 0xF5
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 246: kexec_load(unsigned long entry, unsigned long nr_segments, struct kexec_segment *segments, unsigned long flags)
%macro SC_kexec_load 4
	mov rax, 0xF6
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 247: waitid(int which, pid_t pid, struct siginfo *infop, int options, struct rusage *ru)
%macro SC_waitid 5
	mov rax, 0xF7
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 248: add_key(const char *_type, const char *_description, const void *_payload, size_t plen, key_serial_t destringid)
%macro SC_add_key 5
	mov rax, 0xF8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 249: request_key(const char *_type, const char *_description, const char *_callout_info, key_serial_t destringid)
%macro SC_request_key 4
	mov rax, 0xF9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 250: keyctl(int cmd, unsigned long arg2, unsigned long arg3, unsigned long arg4, unsigned long arg5)
%macro SC_keyctl 5
	mov rax, 0xFA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 251: ioprio_set(int which, int who, int ioprio)
%macro SC_ioprio_set 3
	mov rax, 0xFB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 252: ioprio_get(int which, int who)
%macro SC_ioprio_get 2
	mov rax, 0xFC
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 253: inotify_init()
%macro SC_inotify_init 0
	mov rax, 0xFD
	syscall
%endmacro

; 254: inotify_add_watch(int fd, const char *path, u32 mask)
%macro SC_inotify_add_watch 3
	mov rax, 0xFE
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 255: inotify_rm_watch(int fd, __s32 wd)
%macro SC_inotify_rm_watch 2
	mov rax, 0xFF
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 256: migrate_pages(pid_t pid, unsigned long maxnode, const unsigned long *from, const unsigned long *to)
%macro SC_migrate_pages 4
	mov rax, 0x100
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 257: openat(int dfd, const char *filename, int flags, umode_t mode)
%macro SC_openat 4
	mov rax, 0x101
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 258: mkdirat(int dfd, const char *pathname, umode_t mode)
%macro SC_mkdirat 3
	mov rax, 0x102
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 259: mknodat(int dfd, const char *filename, umode_t mode, unsigned dev)
%macro SC_mknodat 4
	mov rax, 0x103
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 260: fchownat(int dfd, const char *filename, uid_t user, gid_t group, int flag)
%macro SC_fchownat 5
	mov rax, 0x104
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 261: futimesat(int dfd, const char *filename, struct __kernel_old_timeval *utimes)
%macro SC_futimesat 3
	mov rax, 0x105
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 262: newfstatat(int dfd, const char *filename, struct stat *statbuf, int flag)
%macro SC_newfstatat 4
	mov rax, 0x106
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 263: unlinkat(int dfd, const char *pathname, int flag)
%macro SC_unlinkat 3
	mov rax, 0x107
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 264: renameat(int olddfd, const char *oldname, int newdfd, const char *newname)
%macro SC_renameat 4
	mov rax, 0x108
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 265: linkat(int olddfd, const char *oldname, int newdfd, const char *newname, int flags)
%macro SC_linkat 5
	mov rax, 0x109
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 266: symlinkat(const char *oldname, int newdfd, const char *newname)
%macro SC_symlinkat 3
	mov rax, 0x10A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 267: readlinkat(int dfd, const char *path, char *buf, int bufsiz)
%macro SC_readlinkat 4
	mov rax, 0x10B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 268: fchmodat(int dfd, const char *filename, umode_t mode)
%macro SC_fchmodat 3
	mov rax, 0x10C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 269: faccessat(int dfd, const char *filename, int mode)
%macro SC_faccessat 3
	mov rax, 0x10D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 270: pselect6(int n, fd_set *inp, fd_set *outp, fd_set *exp, struct __kernel_timespec *tsp, void *sig)
%macro SC_pselect6 6
	mov rax, 0x10E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 271: ppoll(struct pollfd *ufds, unsigned int nfds, struct __kernel_timespec *tsp, const sigset_t *sigmask, size_t sigsetsize)
%macro SC_ppoll 5
	mov rax, 0x10F
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 272: unshare(unsigned long unshare_flags)
%macro SC_unshare 1
	mov rax, 0x110
	mov rdi, %1
	syscall
%endmacro

; 273: set_robust_list(struct robust_list_head *head, size_t len)
%macro SC_set_robust_list 2
	mov rax, 0x111
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 274: get_robust_list(int pid, struct robust_list_head * *head_ptr, size_t *len_ptr)
%macro SC_get_robust_list 3
	mov rax, 0x112
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 275: splice(int fd_in, loff_t *off_in, int fd_out, loff_t *off_out, size_t len, unsigned int flags)
%macro SC_splice 6
	mov rax, 0x113
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 276: tee(int fdin, int fdout, size_t len, unsigned int flags)
%macro SC_tee 4
	mov rax, 0x114
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 277: sync_file_range(int fd, loff_t offset, loff_t nbytes, unsigned int flags)
%macro SC_sync_file_range 4
	mov rax, 0x115
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 278: vmsplice(int fd, const struct iovec *iov, unsigned long nr_segs, unsigned int flags)
%macro SC_vmsplice 4
	mov rax, 0x116
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 279: move_pages(pid_t pid, unsigned long nr_pages, const void * *pages, const int *nodes, int *status, int flags)
%macro SC_move_pages 6
	mov rax, 0x117
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 280: utimensat(int dfd, const char *filename, struct __kernel_timespec *utimes, int flags)
%macro SC_utimensat 4
	mov rax, 0x118
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 281: epoll_pwait(int epfd, struct epoll_event *events, int maxevents, int timeout, const sigset_t *sigmask, size_t sigsetsize)
%macro SC_epoll_pwait 6
	mov rax, 0x119
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 282: signalfd(int ufd, sigset_t *user_mask, size_t sizemask)
%macro SC_signalfd 3
	mov rax, 0x11A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 283: timerfd_create(int clockid, int flags)
%macro SC_timerfd_create 2
	mov rax, 0x11B
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 284: eventfd(unsigned int count)
%macro SC_eventfd 1
	mov rax, 0x11C
	mov rdi, %1
	syscall
%endmacro

; 285: fallocate(int fd, int mode, loff_t offset, loff_t len)
%macro SC_fallocate 4
	mov rax, 0x11D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 286: timerfd_settime(int ufd, int flags, const struct __kernel_itimerspec *utmr, struct __kernel_itimerspec *otmr)
%macro SC_timerfd_settime 4
	mov rax, 0x11E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 287: timerfd_gettime(int ufd, struct __kernel_itimerspec *otmr)
%macro SC_timerfd_gettime 2
	mov rax, 0x11F
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 288: accept4(int fd, struct sockaddr *upeer_sockaddr, int *upeer_addrlen, int flags)
%macro SC_accept4 4
	mov rax, 0x120
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 289: signalfd4(int ufd, sigset_t *user_mask, size_t sizemask, int flags)
%macro SC_signalfd4 4
	mov rax, 0x121
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 290: eventfd2(unsigned int count, int flags)
%macro SC_eventfd2 2
	mov rax, 0x122
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 291: epoll_create1(int flags)
%macro SC_epoll_create1 1
	mov rax, 0x123
	mov rdi, %1
	syscall
%endmacro

; 292: dup3(unsigned int oldfd, unsigned int newfd, int flags)
%macro SC_dup3 3
	mov rax, 0x124
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 293: pipe2(int *fildes, int flags)
%macro SC_pipe2 2
	mov rax, 0x125
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 294: inotify_init1(int flags)
%macro SC_inotify_init1 1
	mov rax, 0x126
	mov rdi, %1
	syscall
%endmacro

; 295: preadv(unsigned long fd, const struct iovec *vec, unsigned long vlen, unsigned long pos_l, unsigned long pos_h)
%macro SC_preadv 5
	mov rax, 0x127
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 296: pwritev(unsigned long fd, const struct iovec *vec, unsigned long vlen, unsigned long pos_l, unsigned long pos_h)
%macro SC_pwritev 5
	mov rax, 0x128
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 297: rt_tgsigqueueinfo(pid_t tgid, pid_t pid, int sig, siginfo_t *uinfo)
%macro SC_rt_tgsigqueueinfo 4
	mov rax, 0x129
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 298: perf_event_open(struct perf_event_attr *attr_uptr, pid_t pid, int cpu, int group_fd, unsigned long flags)
%macro SC_perf_event_open 5
	mov rax, 0x12A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 299: recvmmsg(int fd, struct mmsghdr *mmsg, unsigned int vlen, unsigned int flags, struct __kernel_timespec *timeout)
%macro SC_recvmmsg 5
	mov rax, 0x12B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 300: fanotify_init(unsigned int flags, unsigned int event_f_flags)
%macro SC_fanotify_init 2
	mov rax, 0x12C
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 301: fanotify_mark(int fanotify_fd, unsigned int flags, u64 mask, int fd, const char *pathname)
%macro SC_fanotify_mark 5
	mov rax, 0x12D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 302: prlimit64(pid_t pid, unsigned int resource, const struct rlimit64 *new_rlim, struct rlimit64 *old_rlim)
%macro SC_prlimit64 4
	mov rax, 0x12E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 303: name_to_handle_at(int dfd, const char *name, struct file_handle *handle, void *mnt_id, int flag)
%macro SC_name_to_handle_at 5
	mov rax, 0x12F
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 304: open_by_handle_at(int mountdirfd, struct file_handle *handle, int flags)
%macro SC_open_by_handle_at 3
	mov rax, 0x130
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 305: clock_adjtime(clockid_t which_clock, struct __kernel_timex *tx)
%macro SC_clock_adjtime 2
	mov rax, 0x131
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 306: syncfs(int fd)
%macro SC_syncfs 1
	mov rax, 0x132
	mov rdi, %1
	syscall
%endmacro

; 307: sendmmsg(int fd, struct mmsghdr *mmsg, unsigned int vlen, unsigned int flags)
%macro SC_sendmmsg 4
	mov rax, 0x133
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 308: setns(int fd, int nstype)
%macro SC_setns 2
	mov rax, 0x134
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 309: getcpu(unsigned *cpup, unsigned *nodep, void *unused)
%macro SC_getcpu 3
	mov rax, 0x135
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 310: process_vm_readv(pid_t pid, const struct iovec *lvec, unsigned long liovcnt, const struct iovec *rvec, unsigned long riovcnt, unsigned long flags)
%macro SC_process_vm_readv 6
	mov rax, 0x136
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 311: process_vm_writev(pid_t pid, const struct iovec *lvec, unsigned long liovcnt, const struct iovec *rvec, unsigned long riovcnt, unsigned long flags)
%macro SC_process_vm_writev 6
	mov rax, 0x137
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 312: kcmp(pid_t pid1, pid_t pid2, int type, unsigned long idx1, unsigned long idx2)
%macro SC_kcmp 5
	mov rax, 0x138
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 313: finit_module(int fd, const char *uargs, int flags)
%macro SC_finit_module 3
	mov rax, 0x139
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 314: sched_setattr(pid_t pid, struct sched_attr *attr, unsigned int flags)
%macro SC_sched_setattr 3
	mov rax, 0x13A
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 315: sched_getattr(pid_t pid, struct sched_attr *attr, unsigned int size, unsigned int flags)
%macro SC_sched_getattr 4
	mov rax, 0x13B
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 316: renameat2(int olddfd, const char *oldname, int newdfd, const char *newname, unsigned int flags)
%macro SC_renameat2 5
	mov rax, 0x13C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 317: seccomp(unsigned int op, unsigned int flags, void *uargs)
%macro SC_seccomp 3
	mov rax, 0x13D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 318: getrandom(char *buf, size_t count, unsigned int flags)
%macro SC_getrandom 3
	mov rax, 0x13E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 319: memfd_create(const char *uname_ptr, unsigned int flags)
%macro SC_memfd_create 2
	mov rax, 0x13F
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 320: kexec_file_load(int kernel_fd, int initrd_fd, unsigned long cmdline_len, const char *cmdline_ptr, unsigned long flags)
%macro SC_kexec_file_load 5
	mov rax, 0x140
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 321: bpf(int cmd, union bpf_attr *attr, unsigned int size, struct bpf_common_attr *attr_common, unsigned int size_common)
%macro SC_bpf 5
	mov rax, 0x141
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 322: execveat(int dfd, const char *filename, const char *const *argv, const char *const *envp, int flags)
%macro SC_execveat 5
	mov rax, 0x142
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 323: userfaultfd(int flags)
%macro SC_userfaultfd 1
	mov rax, 0x143
	mov rdi, %1
	syscall
%endmacro

; 324: membarrier(int cmd, unsigned int flags, int cpu_id)
%macro SC_membarrier 3
	mov rax, 0x144
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 325: mlock2(unsigned long start, size_t len, int flags)
%macro SC_mlock2 3
	mov rax, 0x145
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 326: copy_file_range(int fd_in, loff_t *off_in, int fd_out, loff_t *off_out, size_t len, unsigned int flags)
%macro SC_copy_file_range 6
	mov rax, 0x146
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 327: preadv2(unsigned long fd, const struct iovec *vec, unsigned long vlen, unsigned long pos_l, unsigned long pos_h, rwf_t flags)
%macro SC_preadv2 6
	mov rax, 0x147
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 328: pwritev2(unsigned long fd, const struct iovec *vec, unsigned long vlen, unsigned long pos_l, unsigned long pos_h, rwf_t flags)
%macro SC_pwritev2 6
	mov rax, 0x148
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 329: pkey_mprotect(unsigned long start, size_t len, unsigned long prot, int pkey)
%macro SC_pkey_mprotect 4
	mov rax, 0x149
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 330: pkey_alloc(unsigned long flags, unsigned long init_val)
%macro SC_pkey_alloc 2
	mov rax, 0x14A
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 331: pkey_free(int pkey)
%macro SC_pkey_free 1
	mov rax, 0x14B
	mov rdi, %1
	syscall
%endmacro

; 332: statx(int dfd, const char *path, unsigned flags, unsigned mask, struct statx *buffer)
%macro SC_statx 5
	mov rax, 0x14C
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 333: io_pgetevents(aio_context_t ctx_id, long min_nr, long nr, struct io_event *events, struct __kernel_timespec *timeout, const struct __aio_sigset *usig)
%macro SC_io_pgetevents 6
	mov rax, 0x14D
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 334: rseq(struct rseq *rseq, uint32_t rseq_len, int flags, uint32_t sig)
%macro SC_rseq 4
	mov rax, 0x14E
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 335: uretprobe()
%macro SC_uretprobe 0
	mov rax, 0x14F
	syscall
%endmacro

; 336: uprobe()
%macro SC_uprobe 0
	mov rax, 0x150
	syscall
%endmacro

; 424: pidfd_send_signal(int pidfd, int sig, siginfo_t *info, unsigned int flags)
%macro SC_pidfd_send_signal 4
	mov rax, 0x1A8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 425: io_uring_setup(u32 entries, struct io_uring_params *p)
%macro SC_io_uring_setup 2
	mov rax, 0x1A9
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 426: io_uring_enter(unsigned int fd, u32 to_submit, u32 min_complete, u32 flags, const void *argp, size_t argsz)
%macro SC_io_uring_enter 6
	mov rax, 0x1AA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 427: io_uring_register(unsigned int fd, unsigned int op, void *arg, unsigned int nr_args)
%macro SC_io_uring_register 4
	mov rax, 0x1AB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 428: open_tree(int dfd, const char *path, unsigned flags)
%macro SC_open_tree 3
	mov rax, 0x1AC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 429: move_mount(int from_dfd, const char *from_path, int to_dfd, const char *to_path, unsigned int ms_flags)
%macro SC_move_mount 5
	mov rax, 0x1AD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 430: fsopen(const char *fs_name, unsigned int flags)
%macro SC_fsopen 2
	mov rax, 0x1AE
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 431: fsconfig(int fs_fd, unsigned int cmd, const char *key, const void *value, int aux)
%macro SC_fsconfig 5
	mov rax, 0x1AF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 432: fsmount(int fs_fd, unsigned int flags, unsigned int ms_flags)
%macro SC_fsmount 3
	mov rax, 0x1B0
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 433: fspick(int dfd, const char *path, unsigned int flags)
%macro SC_fspick 3
	mov rax, 0x1B1
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 434: pidfd_open(pid_t pid, unsigned int flags)
%macro SC_pidfd_open 2
	mov rax, 0x1B2
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 435: clone3(struct clone_args *uargs, size_t size)
%macro SC_clone3 2
	mov rax, 0x1B3
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 436: close_range(unsigned int fd, unsigned int max_fd, unsigned int flags)
%macro SC_close_range 3
	mov rax, 0x1B4
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 437: openat2(int dfd, const char *filename, struct open_how *how, size_t size)
%macro SC_openat2 4
	mov rax, 0x1B5
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 438: pidfd_getfd(int pidfd, int fd, unsigned int flags)
%macro SC_pidfd_getfd 3
	mov rax, 0x1B6
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 439: faccessat2(int dfd, const char *filename, int mode, int flags)
%macro SC_faccessat2 4
	mov rax, 0x1B7
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 440: process_madvise(int pidfd, const struct iovec *vec, size_t vlen, int behavior, unsigned int flags)
%macro SC_process_madvise 5
	mov rax, 0x1B8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 441: epoll_pwait2(int epfd, struct epoll_event *events, int maxevents, const struct __kernel_timespec *timeout, const sigset_t *sigmask, size_t sigsetsize)
%macro SC_epoll_pwait2 6
	mov rax, 0x1B9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 442: mount_setattr(int dfd, const char *path, unsigned int flags, struct mount_attr *uattr, size_t usize)
%macro SC_mount_setattr 5
	mov rax, 0x1BA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 443: quotactl_fd(unsigned int fd, unsigned int cmd, qid_t id, void *addr)
%macro SC_quotactl_fd 4
	mov rax, 0x1BB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 444: landlock_create_ruleset(const struct landlock_ruleset_attr *attr, size_t size, __u32 flags)
%macro SC_landlock_create_ruleset 3
	mov rax, 0x1BC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 445: landlock_add_rule(int ruleset_fd, enum landlock_rule_type rule_type, const void *rule_attr, __u32 flags)
%macro SC_landlock_add_rule 4
	mov rax, 0x1BD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 446: landlock_restrict_self(int ruleset_fd, __u32 flags)
%macro SC_landlock_restrict_self 2
	mov rax, 0x1BE
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 447: memfd_secret(unsigned int flags)
%macro SC_memfd_secret 1
	mov rax, 0x1BF
	mov rdi, %1
	syscall
%endmacro

; 448: process_mrelease(int pidfd, unsigned int flags)
%macro SC_process_mrelease 2
	mov rax, 0x1C0
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

; 449: futex_waitv(struct futex_waitv *waiters, unsigned int nr_futexes, unsigned int flags, struct __kernel_timespec *timeout, clockid_t clockid)
%macro SC_futex_waitv 5
	mov rax, 0x1C1
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 450: set_mempolicy_home_node(unsigned long start, unsigned long len, unsigned long home_node, unsigned long flags)
%macro SC_set_mempolicy_home_node 4
	mov rax, 0x1C2
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 451: cachestat(unsigned int fd, struct cachestat_range *cstat_range, struct cachestat *cstat, unsigned int flags)
%macro SC_cachestat 4
	mov rax, 0x1C3
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 452: fchmodat2(int dfd, const char *filename, umode_t mode, unsigned int flags)
%macro SC_fchmodat2 4
	mov rax, 0x1C4
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 453: map_shadow_stack(unsigned long addr, unsigned long size, unsigned int flags)
%macro SC_map_shadow_stack 3
	mov rax, 0x1C5
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 454: futex_wake(void *uaddr, unsigned long mask, int nr, unsigned int flags)
%macro SC_futex_wake 4
	mov rax, 0x1C6
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 455: futex_wait(void *uaddr, unsigned long val, unsigned long mask, unsigned int flags, struct __kernel_timespec *timespec, clockid_t clockid)
%macro SC_futex_wait 6
	mov rax, 0x1C7
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 456: futex_requeue(struct futex_waitv *waiters, unsigned int flags, int nr_wake, int nr_requeue)
%macro SC_futex_requeue 4
	mov rax, 0x1C8
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 457: statmount(const struct mnt_id_req *req, struct statmount *buf, size_t bufsize, unsigned int flags)
%macro SC_statmount 4
	mov rax, 0x1C9
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 458: listmount(const struct mnt_id_req *req, u64 *mnt_ids, size_t nr_mnt_ids, unsigned int flags)
%macro SC_listmount 4
	mov rax, 0x1CA
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 459: lsm_get_self_attr(unsigned int attr, struct lsm_ctx *ctx, u32 *size, u32 flags)
%macro SC_lsm_get_self_attr 4
	mov rax, 0x1CB
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 460: lsm_set_self_attr(unsigned int attr, struct lsm_ctx *ctx, u32 size, u32 flags)
%macro SC_lsm_set_self_attr 4
	mov rax, 0x1CC
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 461: lsm_list_modules(u64 *ids, u32 *size, u32 flags)
%macro SC_lsm_list_modules 3
	mov rax, 0x1CD
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 462: mseal(unsigned long start, size_t len, unsigned long flags)
%macro SC_mseal 3
	mov rax, 0x1CE
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	syscall
%endmacro

; 463: setxattrat(int dfd, const char *path, unsigned int at_flags, const char *name, const struct xattr_args *args, size_t size)
%macro SC_setxattrat 6
	mov rax, 0x1CF
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 464: getxattrat(int dfd, const char *path, unsigned int at_flags, const char *name, struct xattr_args *args, size_t size)
%macro SC_getxattrat 6
	mov rax, 0x1D0
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	mov r9, %6
	syscall
%endmacro

; 465: listxattrat(int dfd, const char *path, unsigned int at_flags, char *list, size_t size)
%macro SC_listxattrat 5
	mov rax, 0x1D1
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 466: removexattrat(int dfd, const char *path, unsigned int at_flags, const char *name)
%macro SC_removexattrat 4
	mov rax, 0x1D2
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 467: open_tree_attr(int dfd, const char *path, unsigned flags, struct mount_attr *uattr, size_t usize)
%macro SC_open_tree_attr 5
	mov rax, 0x1D3
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 468: file_getattr(int dfd, const char *filename, struct file_attr *attr, size_t usize, unsigned int at_flags)
%macro SC_file_getattr 5
	mov rax, 0x1D4
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 469: file_setattr(int dfd, const char *filename, struct file_attr *attr, size_t usize, unsigned int at_flags)
%macro SC_file_setattr 5
	mov rax, 0x1D5
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	mov r8, %5
	syscall
%endmacro

; 470: listns(const struct ns_id_req *req, u64 *ns_ids, size_t nr_ns_ids, unsigned int flags)
%macro SC_listns 4
	mov rax, 0x1D6
	mov rdi, %1
	mov rsi, %2
	mov rdx, %3
	mov r10, %4
	syscall
%endmacro

; 471: rseq_slice_yield()
%macro SC_rseq_slice_yield 0
	mov rax, 0x1D7
	syscall
%endmacro

; 472: fchroot(int fd, unsigned int flags)
%macro SC_fchroot 2
	mov rax, 0x1D8
	mov rdi, %1
	mov rsi, %2
	syscall
%endmacro

%endif ; SYSCALL_MACROS_INC
