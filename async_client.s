	.file	"async_client.s"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%Y-%m-%dT%H:%M:%S"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"{\"correlationId\":\"%s\",\"amount\":%.12f,\"requestedAt\":\"%s.000Z\"}"
	.section	.rodata.str1.1
.LC2:
	.string	"/payments"
	.section	.rodata.str1.8
	.align 8
.LC3:
	.string	"POST %s HTTP/1.1\r\nHost: %s\r\nContent-Type: application/json\r\nContent-Length: %zu\r\nConnection: keep-alive\r\n\r\n%.*s"
	.text
	.p2align 4
	.type	schedule_on_conn, @function
schedule_on_conn:
.LFB32:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rsi, %r12
	addq	$56, %rsi
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	movl	$1, %edi
	subq	$392, %rsp
	.cfi_def_cfa_offset 448
	movq	%fs:40, %rax
	movq	%rax, 376(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rbp
	leaq	80(%rsp), %r14
	call	*clock_gettime@GOTPCREL(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%r12, 24(%rbx)
	leaq	8(%rsp), %rdi
	vmovdqu	%xmm0, 688(%rbx)
	movq	40(%r12), %r15
	movq	%rbp, %rsi
	leaq	112(%rsp), %r13
	movq	$0, 960(%rbx)
	movq	48(%r12), %rax
	movq	%rax, 8(%rsp)
	call	*gmtime_r@GOTPCREL(%rip)
	movq	%rbp, %rcx
	leaq	.LC0(%rip), %rdx
	movl	$24, %esi
	movq	%r14, %rdi
	call	*strftime@GOTPCREL(%rip)
	vmovq	%r15, %xmm0
	movq	%r12, %rcx
	movq	%r13, %rdi
	movq	%r14, %r8
	leaq	.LC1(%rip), %rdx
	movl	$256, %esi
	movl	$1, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	16(%rbx), %rdx
	leaq	.LC2(%rip), %rcx
	leaq	48(%rbx), %rdi
	movslq	%eax, %r9
	movl	$640, %esi
	movq	8(%rdx), %r8
	pushq	%r13
	.cfi_def_cfa_offset 456
	leaq	.LC3(%rip), %rdx
	pushq	%rax
	.cfi_def_cfa_offset 464
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%rbp, %rsi
	movl	$1, %edi
	cltq
	movq	%rax, 688(%rbx)
	call	*clock_gettime@GOTPCREL(%rip)
	movq	40(%rsp), %rsi
	movabsq	$4835703278458516699, %rax
	imulq	$1000, 32(%rsp), %rcx
	movl	4(%rbx), %r13d
	imulq	%rsi
	sarq	$63, %rsi
	sarq	$18, %rdx
	subq	%rsi, %rdx
	movl	$3, %esi
	leaq	(%rcx,%rdx), %rax
	movq	16(%rbx), %rcx
	vmovq	%rax, %xmm1
	movslq	36(%rcx), %rdx
	movl	(%rcx), %r12d
	movl	$2, 8(%rbx)
	movq	%rbp, %rcx
	movl	$-2147483643, 32(%rsp)
	movq	%rbx, 36(%rsp)
	addq	%rax, %rdx
	movl	%r12d, %edi
	vpinsrq	$1, %rdx, %xmm1, %xmm0
	movl	%r13d, %edx
	vmovdqu	%xmm0, 32(%rbx)
	call	*epoll_ctl@GOTPCREL(%rip)
	popq	%rdx
	.cfi_def_cfa_offset 456
	popq	%rcx
	.cfi_def_cfa_offset 448
	testl	%eax, %eax
	js	.L7
.L1:
	movq	376(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L8
	addq	$392, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	.cfi_restore_state
	movq	%rbp, %rcx
	movl	%r13d, %edx
	movl	$1, %esi
	movl	%r12d, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	jmp	.L1
.L8:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE32:
	.size	schedule_on_conn, .-schedule_on_conn
	.p2align 4
	.type	initiate_connect, @function
initiate_connect:
.LFB35:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$40, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	movq	16(%rdi), %rax
	movq	24(%rax), %rax
	movl	12(%rax), %edx
	movl	8(%rax), %esi
	movl	4(%rax), %edi
	call	*socket@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L16
	movl	%eax, %ebx
	xorl	%edx, %edx
	movl	%eax, %edi
	movl	$3, %esi
	xorl	%eax, %eax
	leaq	12(%rsp), %r12
	call	*fcntl@GOTPCREL(%rip)
	movl	$4, %esi
	movl	%ebx, %edi
	orb	$8, %ah
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movl	$1, 12(%rsp)
	movl	$4, %r8d
	movq	%r12, %rcx
	movl	$1, %edx
	movl	$6, %esi
	movl	%ebx, %edi
	call	*setsockopt@GOTPCREL(%rip)
	movl	$30, %edx
	movl	$6, %esi
	movl	%ebx, %edi
	movl	$4, %r8d
	movq	%r12, %rcx
	call	*setsockopt@GOTPCREL(%rip)
	movq	16(%rbp), %rax
	movl	%ebx, 4(%rbp)
	movl	%ebx, %edi
	movq	24(%rax), %rax
	movl	16(%rax), %edx
	movq	24(%rax), %rsi
	call	*connect@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.L20
	call	*__errno_location@GOTPCREL(%rip)
	movl	4(%rbp), %ebx
	cmpl	$115, (%rax)
	je	.L21
	testl	%ebx, %ebx
	jns	.L22
.L16:
	movabsq	$21474836479, %rax
	movq	%rax, 4(%rbp)
.L9:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L23
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	.cfi_restore_state
	movq	16(%rbp), %rax
	xorl	%ecx, %ecx
	movl	%ebx, %edx
	movl	$2, %esi
	movl	(%rax), %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	4(%rbp), %edi
	call	*close@GOTPCREL(%rip)
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L21:
	movq	16(%rbp), %rax
	movl	$0, 8(%rbp)
	movq	%r12, %rcx
	movl	%ebx, %edx
	movl	$3, %esi
	movl	(%rax), %r13d
	movl	$-2147483643, 12(%rsp)
	movq	%rbp, 16(%rsp)
	movl	%r13d, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L9
	movq	%r12, %rcx
	movl	%ebx, %edx
	movl	$1, %esi
	movl	%r13d, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L20:
	movq	16(%rbp), %rax
	movl	4(%rbp), %r13d
	movl	$1, 8(%rbp)
	movq	%r12, %rcx
	movl	$3, %esi
	movl	(%rax), %ebx
	movl	$-2147483643, 12(%rsp)
	movl	%r13d, %edx
	movq	%rbp, 16(%rsp)
	movl	%ebx, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L9
	movq	%r12, %rcx
	movl	%r13d, %edx
	movl	$1, %esi
	movl	%ebx, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	jmp	.L9
.L23:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE35:
	.size	initiate_connect, .-initiate_connect
	.p2align 4
	.globl	now_ms_mono
	.type	now_ms_mono, @function
now_ms_mono:
.LFB24:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$1, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	8(%rsp), %rcx
	movabsq	$4835703278458516699, %rax
	imulq	$1000, (%rsp), %rsi
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$18, %rdx
	subq	%rcx, %rdx
	leaq	(%rsi,%rdx), %rax
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L27
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L27:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE24:
	.size	now_ms_mono, .-now_ms_mono
	.section	.rodata.str1.1
.LC5:
	.string	"getaddrinfo(%s:%s): %s\n"
	.text
	.p2align 4
	.globl	processor_create
	.type	processor_create, @function
processor_create:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovd	%ecx, %xmm2
	vpinsrd	$1, %r8d, %xmm2, %xmm1
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	.cfi_offset 15, -24
	movq	%r9, %r15
	pushq	%r14
	.cfi_offset 14, -32
	movq	%rdx, %r14
	pushq	%r13
	.cfi_offset 13, -40
	movq	%rsi, %r13
	pushq	%r12
	.cfi_offset 12, -48
	movl	%ecx, %r12d
	pushq	%rbx
	subq	$88, %rsp
	.cfi_offset 3, -56
	movl	%edi, 4(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	cmpq	$0, pending(%rip)
	vmovq	%xmm1, 8(%rsp)
	je	.L36
	cmpq	$0, out_req_arena(%rip)
	je	.L37
.L30:
	movl	$104, %esi
	movl	$1, %edi
	call	*calloc@GOTPCREL(%rip)
	movq	%r13, %rdi
	movq	%rax, %rbx
	movl	4(%rsp), %eax
	movl	%eax, (%rbx)
	movq	8(%rsp), %rax
	movq	%rax, 32(%rbx)
	call	*strdup@GOTPCREL(%rip)
	movq	%r14, %rdi
	movq	%rax, 8(%rbx)
	call	*strdup@GOTPCREL(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%r15, 88(%rbx)
	leaq	24(%rbx), %rcx
	movq	%rax, 16(%rbx)
	movq	.LC4(%rip), %rax
	leaq	16(%rsp), %rdx
	movq	%r14, %rsi
	vmovdqu	%ymm0, 48(%rbx)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%r13, %rdi
	vmovdqu	%ymm0, 16(%rsp)
	movl	$0, 96(%rbx)
	movq	%rax, 20(%rsp)
	vmovdqa	%xmm0, 48(%rsp)
	vzeroupper
	call	*getaddrinfo@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L38
	movslq	%r12d, %r13
	movl	$968, %esi
	movq	%r13, %rdi
	call	*calloc@GOTPCREL(%rip)
	movq	%rax, 40(%rbx)
	movq	%rax, %rdi
	testl	%r12d, %r12d
	jle	.L28
	imulq	$968, %r13, %r12
	xorl	%r14d, %r14d
	movq	.LC6(%rip), %r13
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L39:
	movq	40(%rbx), %rdi
.L33:
	addq	%r14, %rdi
	addq	$968, %r14
	movq	%r13, (%rdi)
	movl	$4, 8(%rdi)
	movq	%rbx, 16(%rdi)
	call	initiate_connect
	cmpq	%r14, %r12
	jne	.L39
.L28:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L40
	addq	$88, %rsp
	movq	%rbx, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L36:
	.cfi_restore_state
	movl	$4096, %edi
	call	*stack_create@GOTPCREL(%rip)
	cmpq	$0, out_req_arena(%rip)
	movq	%rax, pending(%rip)
	jne	.L30
	.p2align 4,,10
	.p2align 3
.L37:
	movl	$8388608, %edi
	call	*arena_create@GOTPCREL(%rip)
	movq	%rax, out_req_arena(%rip)
	jmp	.L30
.L38:
	movl	%eax, %edi
	call	*gai_strerror@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	movq	%r14, %rcx
	movq	%r13, %rdx
	movq	%rax, %r8
	leaq	.LC5(%rip), %rsi
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L40:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE42:
	.size	processor_create, .-processor_create
	.p2align 4
	.globl	processor_submit_payment
	.type	processor_submit_payment, @function
processor_submit_payment:
.LFB43:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	.cfi_offset 13, -24
	vmovq	%xmm0, %r13
	pushq	%r12
	.cfi_offset 12, -32
	movq	%rdx, %r12
	pushq	%rbx
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	movl	$72, %esi
	subq	$8, %rsp
	movq	out_req_arena(%rip), %rdi
	call	*arena_alloc@GOTPCREL(%rip)
	vmovdqu	(%rbx), %ymm1
	movq	pending(%rip), %rdi
	movq	%rax, %rsi
	vmovdqu	%ymm1, (%rax)
	movl	32(%rbx), %eax
	movq	%r13, 40(%rsi)
	movq	%r12, 48(%rsi)
	movl	%eax, 32(%rsi)
	movb	$0, 36(%rsi)
	vzeroupper
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	jmp	*stack_push@GOTPCREL(%rip)
	.cfi_endproc
.LFE43:
	.size	processor_submit_payment, .-processor_submit_payment
	.section	.rodata.str1.8
	.align 8
.LC10:
	.string	"Connection error on %s:%s: %s\n"
	.section	.rodata.str1.1
.LC11:
	.string	"route_failure: %d\n"
.LC13:
	.string	"HTTP/1.1 200"
.LC14:
	.string	"HTTP/1.1 500"
	.text
	.p2align 4
	.globl	processor_on_event
	.type	processor_on_event, @function
processor_on_event:
.LFB44:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$48, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	testq	%rdi, %rdi
	je	.L43
	movl	4(%rdi), %r12d
	movq	%rdi, %rbx
	testl	%r12d, %r12d
	js	.L43
	movl	8(%rdi), %eax
	movl	%esi, %edx
	movl	%esi, %ebp
	andl	$4, %edx
	testl	%eax, %eax
	jne	.L45
	testl	%edx, %edx
	jne	.L120
.L43:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L115
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	.cfi_restore_state
	cmpl	$2, %eax
	jne	.L55
	testl	%edx, %edx
	jne	.L121
.L55:
	andl	$1, %ebp
	je	.L43
	movl	8(%rbx), %eax
	subl	$2, %eax
	cmpl	$1, %eax
	ja	.L43
	movq	960(%rbx), %rax
	leaq	704(%rbx), %rbp
	movl	$256, %r12d
	jmp	.L68
	.p2align 4,,10
	.p2align 3
.L123:
	addq	960(%rbx), %rax
	movq	%rax, 960(%rbx)
	cmpq	$11, %rax
	ja	.L122
.L68:
	movq	%r12, %rdx
	movl	4(%rbx), %edi
	leaq	0(%rbp,%rax), %rsi
	subq	%rax, %rdx
	call	*read@GOTPCREL(%rip)
	testq	%rax, %rax
	jg	.L123
	movl	4(%rbx), %r12d
	movq	16(%rbx), %rbp
	je	.L124
	call	*__errno_location@GOTPCREL(%rip)
	cmpl	$11, (%rax)
	je	.L73
	testl	%r12d, %r12d
	js	.L74
	movl	0(%rbp), %edi
	xorl	%ecx, %ecx
	movl	%r12d, %edx
	movl	$2, %esi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	4(%rbx), %edi
	call	*close@GOTPCREL(%rip)
	movq	16(%rbx), %rbp
.L74:
	movabsq	$21474836479, %rax
	movq	24(%rbx), %r12
	movq	$0, 24(%rbx)
	movl	$3, %esi
	movq	%rax, 4(%rbx)
.L119:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movl	80(%rbp), %edx
	movl	$50, %eax
	testl	%edx, %edx
	je	.L71
	leal	(%rdx,%rdx), %eax
	movl	$2000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
.L71:
	movl	%eax, 80(%rbp)
	leaq	16(%rsp), %rsi
	movl	$1, %edi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	24(%rsp), %rcx
	movabsq	$4835703278458516699, %rax
	imulq	$1000, 16(%rsp), %rsi
	movq	pending(%rip), %rdi
	imulq	%rcx
	sarq	$63, %rcx
	movslq	80(%rbp), %rax
	sarq	$18, %rdx
	subq	%rcx, %rdx
	addq	%rdx, %rsi
	addq	%rsi, %rax
	movq	%r12, %rsi
	movq	%rax, 72(%rbp)
	call	*stack_push@GOTPCREL(%rip)
	movl	4(%rbx), %edx
	testl	%edx, %edx
	js	.L72
.L114:
	movl	$1, 8(%rbx)
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L120:
	movl	%r12d, %edi
	leaq	8(%rsp), %rcx
	leaq	12(%rsp), %r8
	movl	$4, %edx
	movl	$1, %esi
	movl	$0, 8(%rsp)
	movl	$4, 12(%rsp)
	call	*getsockopt@GOTPCREL(%rip)
	movl	8(%rsp), %edi
	testl	%eax, %eax
	js	.L47
	testl	%edi, %edi
	jne	.L47
	movq	pending(%rip), %rdi
	movl	$1, 8(%rbx)
	cmpq	$0, 16(%rdi)
	je	.L43
	call	*stack_pop@GOTPCREL(%rip)
	movq	%rax, %rsi
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L115
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	jmp	schedule_on_conn
	.p2align 4,,10
	.p2align 3
.L121:
	.cfi_restore_state
	movq	696(%rdi), %rax
	movq	688(%rdi), %rdx
	leaq	48(%rdi), %r13
	cmpq	%rdx, %rax
	jnb	.L58
.L57:
	subq	%rax, %rdx
	leaq	0(%r13,%rax), %rsi
	movl	%r12d, %edi
	call	*write@GOTPCREL(%rip)
	testq	%rax, %rax
	jg	.L125
	movl	4(%rbx), %r12d
	je	.L59
	call	*__errno_location@GOTPCREL(%rip)
	cmpl	$11, (%rax)
	je	.L126
.L59:
	testl	%r12d, %r12d
	js	.L60
	movq	16(%rbx), %rax
	xorl	%ecx, %ecx
	movl	%r12d, %edx
	movl	$2, %esi
	movl	(%rax), %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	4(%rbx), %edi
	call	*close@GOTPCREL(%rip)
.L60:
	movabsq	$21474836479, %rax
	movq	24(%rbx), %rbp
	movq	$0, 24(%rbx)
	movl	$1, %esi
	movq	%rax, 4(%rbx)
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	movq	16(%rbx), %r12
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movl	80(%r12), %edx
	movl	$50, %eax
	testl	%edx, %edx
	je	.L61
	leal	(%rdx,%rdx), %eax
	movl	$2000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
.L61:
	movl	%eax, 80(%r12)
	leaq	16(%rsp), %rsi
	movl	$1, %edi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	24(%rsp), %rcx
	movabsq	$4835703278458516699, %rax
	imulq	$1000, 16(%rsp), %rsi
	movq	pending(%rip), %rdi
	imulq	%rcx
	sarq	$63, %rcx
	movslq	80(%r12), %rax
	sarq	$18, %rdx
	subq	%rcx, %rdx
	addq	%rdx, %rsi
	addq	%rsi, %rax
	movq	%rbp, %rsi
	movq	%rax, 72(%r12)
	call	*stack_push@GOTPCREL(%rip)
	movl	4(%rbx), %eax
	sarl	$31, %eax
	andl	$3, %eax
	incl	%eax
	movl	%eax, 8(%rbx)
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L47:
	call	*strerror@GOTPCREL(%rip)
	leaq	.LC10(%rip), %rdi
	movq	%rax, %rcx
	movq	16(%rbx), %rax
	movq	16(%rax), %rdx
	movq	8(%rax), %rsi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	16(%rbx), %rbp
	movl	$50, %eax
	movl	80(%rbp), %edx
	testl	%edx, %edx
	je	.L49
	leal	(%rdx,%rdx), %eax
	movl	$2000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
.L49:
	movl	%eax, 80(%rbp)
	leaq	16(%rsp), %rsi
	movl	$1, %edi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	24(%rsp), %rcx
	movabsq	$4835703278458516699, %rax
	imulq	$1000, 16(%rsp), %rsi
	imulq	%rcx
	sarq	$63, %rcx
	movslq	80(%rbp), %rax
	sarq	$18, %rdx
	subq	%rcx, %rdx
	addq	%rdx, %rsi
	movl	4(%rbx), %edx
	addq	%rsi, %rax
	movq	%rax, 72(%rbp)
	testl	%edx, %edx
	js	.L50
	movq	16(%rbx), %rax
	xorl	%ecx, %ecx
	movl	$2, %esi
	movl	(%rax), %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	4(%rbx), %edi
	call	*close@GOTPCREL(%rip)
.L50:
	movabsq	$21474836479, %rax
	movq	%rax, 4(%rbx)
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L122:
	leaq	16(%rsp), %r12
	movl	$1, %edi
	movq	16(%rbx), %r13
	movq	24(%rbx), %r14
	movq	%r12, %rsi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	16(%rsp), %rax
	vxorps	%xmm0, %xmm0, %xmm0
	movq	56(%r13), %rcx
	subq	56(%r14), %rax
	incq	%rcx
	vcvtsi2sdq	%rax, %xmm0, %xmm1
	movq	24(%rsp), %rax
	subq	64(%r14), %rax
	vcvtsi2sdq	%rax, %xmm0, %xmm2
	vcvtsi2sdq	48(%r13), %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	vfmadd132sd	.LC12(%rip), %xmm2, %xmm1
	vcvttsd2siq	%xmm1, %rax
	vmovq	%rax, %xmm3
	vpinsrq	$1, %rcx, %xmm3, %xmm0
	vmovdqu	%xmm0, 48(%r13)
	cmpq	$9, %rcx
	jle	.L77
	cqto
	vpxor	%xmm0, %xmm0, %xmm0
	idivq	%rcx
	vmovdqu	%xmm0, 48(%r13)
	movq	%rax, 64(%r13)
.L77:
	movq	960(%rbx), %r14
	movl	$12, %ecx
	leaq	.LC13(%rip), %rdx
	movq	%rbp, %rdi
	movq	%r14, %rsi
	call	*memmem@GOTPCREL(%rip)
	movq	24(%rbx), %r13
	testq	%rax, %rax
	jne	.L127
	movl	$12, %ecx
	leaq	.LC14(%rip), %rdx
	movq	%r14, %rsi
	movq	%rbp, %rdi
	call	*memmem@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L79
	movq	16(%rbx), %rbp
	movq	$0, 960(%rbx)
	movl	$50, %eax
	movq	$0, 24(%rbx)
	movl	80(%rbp), %edx
	testl	%edx, %edx
	je	.L80
	leal	(%rdx,%rdx), %eax
	movl	$2000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
.L80:
	movl	%eax, 80(%rbp)
	movq	%r12, %rsi
	movl	$1, %edi
	call	*clock_gettime@GOTPCREL(%rip)
	movq	24(%rsp), %rcx
	movabsq	$4835703278458516699, %rax
	imulq	$1000, 16(%rsp), %rsi
	movq	pending(%rip), %rdi
	imulq	%rcx
	sarq	$63, %rcx
	movslq	80(%rbp), %rax
	sarq	$18, %rdx
	subq	%rcx, %rdx
	addq	%rdx, %rsi
	addq	%rsi, %rax
	movq	%r13, %rsi
	movq	%rax, 72(%rbp)
	call	*stack_push@GOTPCREL(%rip)
	movl	4(%rbx), %eax
	testl	%eax, %eax
	jns	.L114
.L72:
	movl	$4, 8(%rbx)
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L125:
	movq	688(%rbx), %rdx
	addq	696(%rbx), %rax
	movq	%rax, 696(%rbx)
	movl	4(%rbx), %r12d
	cmpq	%rdx, %rax
	jb	.L57
.L58:
	movq	16(%rbx), %rcx
	movl	(%rcx), %r13d
	cmpq	%rdx, %rax
	je	.L128
	movl	$-2147483643, 16(%rsp)
.L117:
	movq	%rbx, 20(%rsp)
	leaq	16(%rsp), %r14
	movl	%r12d, %edx
	movl	$3, %esi
	movq	%r14, %rcx
	movl	%r13d, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L55
	movq	%r14, %rcx
	movl	%r12d, %edx
	movl	$1, %esi
	movl	%r13d, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L73:
	movl	0(%rbp), %ebp
	movq	%rbx, 20(%rsp)
	leaq	16(%rsp), %rbx
	movl	%r12d, %edx
	movl	$-2147483647, 16(%rsp)
	movq	%rbx, %rcx
	movl	$3, %esi
	movl	%ebp, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L43
	movq	%rbx, %rcx
	movl	%r12d, %edx
	movl	$1, %esi
	movl	%ebp, %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L127:
	movq	16(%rbx), %rax
	movq	48(%r13), %rsi
	movq	$0, 960(%rbx)
	movl	$0, 80(%rax)
	movq	88(%rax), %rdi
	call	*db_add@GOTPCREL(%rip)
	movq	24(%rbx), %rsi
	movq	out_req_arena(%rip), %rdi
	call	*arena_release@GOTPCREL(%rip)
	movq	$0, 24(%rbx)
	jmp	.L114
.L124:
	testl	%r12d, %r12d
	js	.L70
	movl	0(%rbp), %edi
	xorl	%ecx, %ecx
	movl	%r12d, %edx
	movl	$2, %esi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	4(%rbx), %edi
	call	*close@GOTPCREL(%rip)
	movq	16(%rbx), %rbp
.L70:
	movabsq	$21474836479, %rax
	movq	24(%rbx), %r12
	movl	$2, %esi
	movq	$0, 24(%rbx)
	movq	%rax, 4(%rbx)
	jmp	.L119
.L126:
	movq	696(%rbx), %rax
	movq	688(%rbx), %rdx
	jmp	.L58
.L79:
	movq	out_req_arena(%rip), %rdi
	movq	%r13, %rsi
	call	*arena_release@GOTPCREL(%rip)
	movq	$0, 24(%rbx)
	movl	$1, 8(%rbx)
	jmp	.L43
.L128:
	movl	$3, 8(%rbx)
	movl	$-2147483647, 16(%rsp)
	jmp	.L117
.L115:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE44:
	.size	processor_on_event, .-processor_on_event
	.p2align 4
	.globl	processor_on_tick
	.type	processor_on_tick, @function
processor_on_tick:
.LFB45:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	batch_size_tick(%rip), %ecx
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movl	96(%rdi), %eax
	testl	%ecx, %ecx
	jle	.L136
	movl	%esi, %ebp
	xorl	%ebx, %ebx
	jmp	.L133
	.p2align 4,,10
	.p2align 3
.L132:
	incl	%ebx
	cmpl	%ecx, %ebx
	jge	.L141
.L133:
	leal	(%rbx,%rax), %edi
	movslq	%edi, %rdi
	imulq	$968, %rdi, %rdi
	addq	40(%r12), %rdi
	movl	8(%rdi), %edx
	cmpl	$4, %edx
	je	.L140
	cmpl	$1, %edx
	jne	.L132
	movl	4(%rdi), %edx
	testl	%edx, %edx
	jns	.L132
	movl	$4, 8(%rdi)
.L140:
	call	initiate_connect
	movl	batch_size_tick(%rip), %ecx
	incl	%ebx
	movl	96(%r12), %eax
	cmpl	%ecx, %ebx
	jl	.L133
.L141:
	testb	%bpl, %bpl
	jne	.L142
.L136:
	addl	%ecx, %eax
	cltd
	idivl	32(%r12)
	movl	%edx, 96(%r12)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L142:
	.cfi_restore_state
	movq	pending(%rip), %rdx
	cmpq	$0, 16(%rdx)
	je	.L136
	testl	%ecx, %ecx
	jle	.L136
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L135:
	leal	0(%rbp,%rax), %ebx
	movslq	%ebx, %rbx
	imulq	$968, %rbx, %rbx
	addq	40(%r12), %rbx
	cmpl	$1, 8(%rbx)
	jne	.L134
	movq	pending(%rip), %rdi
	cmpq	$0, 16(%rdi)
	je	.L134
	call	*stack_pop@GOTPCREL(%rip)
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	schedule_on_conn
	movl	batch_size_tick(%rip), %ecx
	movl	96(%r12), %eax
.L134:
	incl	%ebp
	cmpl	%ecx, %ebp
	jl	.L135
	jmp	.L136
	.cfi_endproc
.LFE45:
	.size	processor_on_tick, .-processor_on_tick
	.p2align 4
	.globl	set_batch_size_tick
	.type	set_batch_size_tick, @function
set_batch_size_tick:
.LFB46:
	.cfi_startproc
	endbr64
	movl	%edi, batch_size_tick(%rip)
	ret
	.cfi_endproc
.LFE46:
	.size	set_batch_size_tick, .-set_batch_size_tick
	.globl	batch_size_tick
	.data
	.align 4
	.type	batch_size_tick, @object
	.size	batch_size_tick, 4
batch_size_tick:
	.long	8
	.globl	out_req_arena
	.bss
	.align 8
	.type	out_req_arena, @object
	.size	out_req_arena, 8
out_req_arena:
	.zero	8
	.globl	pending
	.align 8
	.type	pending, @object
	.size	pending, 8
pending:
	.zero	8
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	2
	.long	1
	.align 8
.LC6:
	.long	-889275714
	.long	-1
	.align 8
.LC12:
	.long	0
	.long	1104006501
	.ident	"Asm x86_64"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
