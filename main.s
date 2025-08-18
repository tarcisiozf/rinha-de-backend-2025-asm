	.file	"main.s"
	.text
	.p2align 4
	.type	cleanup, @function
cleanup:
.LFB25:
	.cfi_startproc
	endbr64
	movl	lfd(%rip), %edi
	testl	%edi, %edi
	jns	.L8
	leaq	sock_path(%rip), %rdi
	jmp	*unlink@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L8:
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	*close@GOTPCREL(%rip)
	leaq	sock_path(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	*unlink@GOTPCREL(%rip)
	.cfi_endproc
.LFE25:
	.size	cleanup, .-cleanup
	.p2align 4
	.type	on_sig, @function
on_sig:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	xorl	%edi, %edi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	*_exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE26:
	.size	on_sig, .-on_sig
	.section	.text.unlikely,"ax",@progbits
	.type	die, @function
die:
.LFB24:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	pushq	%rax
	.cfi_def_cfa_offset 16
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*_exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE24:
	.size	die, .-die
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\r\n\r\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"Invalid HTTP request: no header end found\n"
	.section	.rodata.str1.1
.LC2:
	.string	"POST "
	.section	.rodata.str1.8
	.align 8
.LC4:
	.string	"HTTP/1.1 200 OK\r\nContent-Length: 0\r\nConnection: keep-alive\r\n\r\n"
	.section	.rodata.str1.1
.LC5:
	.string	"purge"
.LC6:
	.string	"Content-Length: "
.LC8:
	.string	"amount"
.LC9:
	.string	"from="
.LC10:
	.string	"%4d-%2d-%2dT%2d:%2d:%2d.%3dZ"
.LC12:
	.string	"to="
	.section	.rodata.str1.8
	.align 8
.LC13:
	.string	"{\"default\":{\"totalRequests\":%ld,\"totalAmount\":%.8f},\"fallback\":{\"totalRequests\":%ld,\"totalAmount\":%.8f}}"
	.align 8
.LC14:
	.string	"HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: %ld\r\nConnection: keep-alive\r\n\r\n%s"
	.section	.rodata.str1.1
.LC15:
	.string	"epoll_ctl MOD"
	.section	.text.unlikely
.LCOLDB17:
	.text
.LHOTB17:
	.p2align 4
	.type	conn_process, @function
conn_process:
.LFB35:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$4, %ecx
	leaq	.LC0(%rip), %rdx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%r10
	pushq	%rbx
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 10, -56
	.cfi_offset 3, -64
	movq	%rdi, %rbx
	subq	$432, %rsp
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	movq	32(%rdi), %r14
	movq	24(%rdi), %r13
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	*memmem@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L61
	leaq	4(%rax), %r12
	movl	$5, %edx
	leaq	.LC2(%rip), %rsi
	movq	%r13, %rdi
	subq	%r13, %r12
	call	*strncmp@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L15
	leaq	.LC4(%rip), %rax
	vmovdqa	.LC3(%rip), %xmm0
	movl	$2, 4(%rbx)
	movl	$5, %ecx
	movq	%rax, 40(%rbx)
	leaq	.LC5(%rip), %rdx
	movq	%r14, %rsi
	movq	%r13, %rdi
	vmovdqu	%xmm0, 48(%rbx)
	call	*memmem@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L62
	cmpq	%r14, %r12
	jb	.L60
	xorl	%r8d, %r8d
	leaq	-384(%rbp), %r15
.L33:
	movq	%r8, 16(%rbx)
	cmpq	%r12, %r14
	jnb	.L63
.L37:
	movl	$-2147483643, -384(%rbp)
	movl	(%rbx), %edx
	movq	%r15, %rcx
	movl	$3, %esi
	movq	%rbx, -380(%rbp)
	movl	epfd(%rip), %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L54
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L64
	leaq	-48(%rbp), %rsp
	popq	%rbx
	popq	%r10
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
.L62:
	.cfi_restore_state
	movq	payment_content_length(%rip), %r8
	testq	%r8, %r8
	jne	.L17
	movl	$16, %ecx
	leaq	.LC6(%rip), %rdx
	movq	%r14, %rsi
	movq	%r13, %rdi
	movq	%r8, -408(%rbp)
	call	*memmem@GOTPCREL(%rip)
	movq	-408(%rbp), %r8
	testq	%rax, %rax
	je	.L17
	movzbl	16(%rax), %edx
	leal	-48(%rdx), %ecx
	cmpb	$9, %cl
	ja	.L17
	addq	$17, %rax
	.p2align 4,,10
	.p2align 3
.L18:
	subl	$48, %edx
	leaq	(%r8,%r8,4), %rcx
	incq	%rax
	movsbq	%dl, %rdx
	leaq	(%rdx,%rcx,2), %r8
	movq	%r8, payment_content_length(%rip)
	movzbl	-1(%rax), %edx
	leal	-48(%rdx), %ecx
	cmpb	$9, %cl
	jbe	.L18
.L17:
	vxorpd	%xmm0, %xmm0, %xmm0
	vcomisd	amount(%rip), %xmm0
	jne	.L19
	movl	$6, %ecx
	leaq	.LC8(%rip), %rdx
	movq	%r14, %rsi
	movq	%r13, %rdi
	movq	%r8, -408(%rbp)
	call	*memmem@GOTPCREL(%rip)
	movq	-408(%rbp), %r8
	testq	%rax, %rax
	je	.L19
	leaq	8(%rax), %rdi
	xorl	%esi, %esi
	call	*strtod@GOTPCREL(%rip)
	movq	24(%rbx), %r13
	movq	-408(%rbp), %r8
	vmovsd	%xmm0, amount(%rip)
.L19:
	xorl	%edi, %edi
	movq	%r8, -408(%rbp)
	leaq	18(%r13,%r12), %r13
	call	*time@GOTPCREL(%rip)
	vmovsd	amount(%rip), %xmm0
	movq	P_default(%rip), %rdi
	movq	%r13, %rsi
	movq	%rax, %rdx
	call	*processor_submit_payment@GOTPCREL(%rip)
	movl	nreqs(%rip), %eax
	movq	-408(%rbp), %r8
	leal	1(%rax), %edx
	imull	$652835029, %eax, %eax
	movl	%edx, nreqs(%rip)
	addl	$17179868, %eax
	rorx	$2, %eax, %eax
	cmpl	$8589934, %eax
	ja	.L21
	cmpb	$0, is_app_one(%rip)
	movq	query_request(%rip), %rax
	je	.L22
	movl	%edx, 4(%rax)
	movl	8(%rax), %eax
	movl	%eax, other_reqs(%rip)
.L21:
	movq	32(%rbx), %r14
	leaq	-384(%rbp), %r15
	cmpq	%r14, %r12
	jnb	.L33
	movq	%r14, %rax
	subq	%r12, %rax
	cmpq	%r8, %rax
	jnb	.L35
	subq	%r14, %r12
	movq	24(%rbx), %r13
	xorl	%eax, %eax
	leaq	-384(%rbp), %r15
	addq	%r8, %r12
	movq	%r12, 16(%rbx)
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L15:
	movl	$5, %ecx
	leaq	.LC9(%rip), %rdx
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	*memmem@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L23
	subq	$8, %rsp
	leaq	-388(%rbp), %r11
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rax, -472(%rbp)
	leaq	-368(%rbp), %rcx
	leaq	-364(%rbp), %rdx
	vmovdqu	%ymm0, -384(%rbp)
	movq	%rcx, -416(%rbp)
	leaq	-384(%rbp), %r15
	leaq	-376(%rbp), %r9
	movq	%rdx, -424(%rbp)
	leaq	-372(%rbp), %r8
	leaq	5(%rax), %rdi
	vmovdqu	%ymm0, -360(%rbp)
	leaq	.LC10(%rip), %rax
	leaq	-380(%rbp), %r14
	movl	$0, -388(%rbp)
	movq	%rax, %rsi
	pushq	%r11
	movq	%r11, -464(%rbp)
	pushq	%r15
	pushq	%r14
	movq	%r9, -456(%rbp)
	movq	%r8, -448(%rbp)
	movq	%rax, -432(%rbp)
	xorl	%eax, %eax
	vzeroupper
	call	*__isoc23_sscanf@GOTPCREL(%rip)
	movq	.LC11(%rip), %rax
	vmovq	-368(%rbp), %xmm0
	addq	$32, %rsp
	movq	%r15, %rdi
	vmovq	%rax, %xmm4
	movq	%rax, -440(%rbp)
	vpaddd	%xmm4, %xmm0, %xmm0
	vmovq	%xmm0, -368(%rbp)
	call	*timegm@GOTPCREL(%rip)
	movq	-472(%rbp), %r10
	movq	32(%rbx), %rsi
	movl	$3, %ecx
	imulq	$1000, %rax, %r13
	movslq	-388(%rbp), %rax
	leaq	.LC12(%rip), %rdx
	movq	%r10, %rdi
	addq	%rax, %r13
	movq	%r10, %rax
	subq	24(%rbx), %rax
	movq	%r13, -408(%rbp)
	subq	%rax, %rsi
	call	*memmem@GOTPCREL(%rip)
	movq	-448(%rbp), %r8
	movq	-456(%rbp), %r9
	testq	%rax, %rax
	movq	-464(%rbp), %r11
	je	.L65
.L24:
	subq	$8, %rsp
	vpxor	%xmm0, %xmm0, %xmm0
	movl	$0, -388(%rbp)
	movq	-416(%rbp), %rcx
	vmovdqu	%ymm0, -384(%rbp)
	movq	-424(%rbp), %rdx
	movq	-432(%rbp), %rsi
	leaq	3(%rax), %rdi
	vmovdqu	%ymm0, -360(%rbp)
	xorl	%eax, %eax
	pushq	%r11
	pushq	%r15
	pushq	%r14
	vzeroupper
	call	*__isoc23_sscanf@GOTPCREL(%rip)
	vmovq	-368(%rbp), %xmm0
	vmovq	-440(%rbp), %xmm5
	addq	$32, %rsp
	movq	%r15, %rdi
	vpaddd	%xmm5, %xmm0, %xmm0
	vmovq	%xmm0, -368(%rbp)
	call	*timegm@GOTPCREL(%rip)
	imulq	$1000, %rax, %rdx
	movslq	-388(%rbp), %rax
	addq	%rax, %rdx
	movq	%rdx, %rcx
.L26:
	movq	query_request(%rip), %rax
	vmovq	-408(%rbp), %xmm3
	movq	%r13, %rsi
	movq	%rdx, -408(%rbp)
	movq	db_default(%rip), %rdi
	movl	$1, (%rax)
	vpinsrq	$1, %rcx, %xmm3, %xmm0
	vmovdqu	%xmm0, 16(%rax)
	call	*db_query@GOTPCREL(%rip)
	movq	-408(%rbp), %rdx
	movq	db_fallback(%rip), %rdi
	movq	%r13, %rsi
	movq	%rax, %r14
	call	*db_query@GOTPCREL(%rip)
	movq	query_request(%rip), %rdx
	movq	%rax, %r13
	movl	(%rdx), %ecx
	testl	%ecx, %ecx
	je	.L27
	.p2align 4,,10
	.p2align 3
.L28:
	call	*sched_yield@GOTPCREL(%rip)
	movq	query_request(%rip), %rdx
	movl	(%rdx), %eax
	testl	%eax, %eax
	jne	.L28
.L27:
	movq	32(%rdx), %rcx
	movq	%r13, %r8
	vxorps	%xmm0, %xmm0, %xmm0
	vmovsd	amount(%rip), %xmm2
	addq	%r14, %rcx
	addq	40(%rdx), %r8
	vcvtsi2sdq	%r8, %xmm0, %xmm1
	jns	.L30
	movq	%r8, %rax
	movq	%r8, %rdx
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm0, %xmm1
	vaddsd	%xmm1, %xmm1, %xmm1
.L30:
	vmulsd	%xmm2, %xmm1, %xmm1
	testq	%rcx, %rcx
	js	.L31
	vcvtsi2sdq	%rcx, %xmm0, %xmm0
.L32:
	vmulsd	%xmm2, %xmm0, %xmm0
	leaq	-320(%rbp), %r14
	leaq	.LC13(%rip), %rdx
	movl	$256, %esi
	movq	%r14, %rdi
	movl	$2, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	buf_arena(%rip), %rdi
	movl	$320, %esi
	movl	%eax, -408(%rbp)
	call	*arena_alloc@GOTPCREL(%rip)
	movslq	-408(%rbp), %rcx
	movq	%r14, %r8
	leaq	.LC14(%rip), %rdx
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	$320, %esi
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	32(%rbx), %r14
	movq	$0, 56(%rbx)
	cltq
	movq	%r13, 40(%rbx)
	movq	%rax, 48(%rbx)
	movl	$2, 4(%rbx)
	cmpq	%r14, %r12
	jnb	.L42
	movq	24(%rbx), %r13
	jmp	.L34
.L35:
	movq	24(%rbx), %r13
	.p2align 4,,10
	.p2align 3
.L60:
	leaq	-384(%rbp), %r15
.L34:
	movq	$0, 16(%rbx)
	xorl	%eax, %eax
.L36:
	addq	%r14, %r13
	movq	%rax, 32(%rbx)
	movq	%r13, 24(%rbx)
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L23:
	movq	%r13, %rdi
	movl	$3, %ecx
	leaq	.LC12(%rip), %rdx
	movq	%r14, %rsi
	call	*memmem@GOTPCREL(%rip)
	xorl	%r13d, %r13d
	testq	%rax, %rax
	je	.L40
	leaq	-368(%rbp), %rsi
	movq	$0, -408(%rbp)
	leaq	-384(%rbp), %r15
	movq	%rsi, -416(%rbp)
	leaq	-364(%rbp), %rsi
	leaq	-376(%rbp), %r9
	movq	%rsi, -424(%rbp)
	leaq	.LC10(%rip), %rsi
	leaq	-372(%rbp), %r8
	movq	%rsi, -432(%rbp)
	movq	.LC11(%rip), %rsi
	leaq	-388(%rbp), %r11
	leaq	-380(%rbp), %r14
	movq	%rsi, -440(%rbp)
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L42:
	xorl	%r8d, %r8d
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L31:
	movq	%rcx, %rax
	movq	%rcx, %rdx
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L65:
	testq	%r13, %r13
	je	.L41
	leaq	86400000(%r13), %rcx
	movq	%rcx, %rdx
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L40:
	movq	$0, -408(%rbp)
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	leaq	-384(%rbp), %r15
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L22:
	movl	%edx, 8(%rax)
	movl	4(%rax), %eax
	movl	%eax, other_reqs(%rip)
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L63:
	cmpq	%r14, %r12
	movq	%r14, %rax
	movq	24(%rbx), %r13
	cmova	%r14, %r12
	subq	%r12, %rax
	movq	%r12, %r14
	jmp	.L36
.L41:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	jmp	.L26
.L61:
	movq	stderr(%rip), %rcx
	leaq	.LC1(%rip), %rdi
	movl	$42, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L64:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	conn_process.cold, @function
conn_process.cold:
.LFSB35:
.L54:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -64
	.cfi_offset 6, -16
	.cfi_offset 10, -56
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	leaq	.LC15(%rip), %rdi
	call	die
	.cfi_endproc
.LFE35:
	.text
	.size	conn_process, .-conn_process
	.section	.text.unlikely
	.size	conn_process.cold, .-conn_process.cold
.LCOLDE17:
	.text
.LHOTE17:
	.p2align 4
	.globl	parse_iso8601_utc
	.type	parse_iso8601_utc, @function
parse_iso8601_utc:
.LFB31:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	.LC10(%rip), %rsi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r10
	leaq	-60(%rbp), %rdx
	leaq	-64(%rbp), %rcx
	leaq	-72(%rbp), %r9
	leaq	-68(%rbp), %r8
	pushq	%rbx
	.cfi_offset 10, -24
	.cfi_offset 3, -32
	leaq	-80(%rbp), %rbx
	subq	$88, %rsp
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	leaq	-84(%rbp), %rax
	vmovdqu	%ymm0, -80(%rbp)
	movl	$0, -84(%rbp)
	vmovdqu	%ymm0, -56(%rbp)
	pushq	%rax
	leaq	-76(%rbp), %rax
	pushq	%rbx
	pushq	%rax
	xorl	%eax, %eax
	vzeroupper
	call	*__isoc23_sscanf@GOTPCREL(%rip)
	vmovq	-64(%rbp), %xmm0
	vmovq	.LC11(%rip), %xmm1
	addq	$32, %rsp
	movq	%rbx, %rdi
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, -64(%rbp)
	call	*timegm@GOTPCREL(%rip)
	movslq	-84(%rbp), %rdx
	imulq	$1000, %rax, %rax
	addq	%rdx, %rax
	movq	-24(%rbp), %rdx
	subq	%fs:40, %rdx
	jne	.L69
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r10
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L69:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE31:
	.size	parse_iso8601_utc, .-parse_iso8601_utc
	.section	.rodata.str1.1
.LC18:
	.string	"/shm/query"
.LC19:
	.string	"APP_ID"
.LC20:
	.string	"APP_ID not set"
.LC21:
	.string	"APP_1"
.LC22:
	.string	"HOST_DEFAULT"
.LC23:
	.string	"PORT_DEFAULT"
.LC24:
	.string	"HOST_FALLBACK"
.LC25:
	.string	"PORT_FALLBACK"
.LC26:
	.string	"APP_SOCK_PATH"
.LC27:
	.string	"socket"
.LC28:
	.string	"bind"
.LC29:
	.string	"listen"
.LC30:
	.string	"epoll_create1"
.LC31:
	.string	"POOL_DEFAULT"
.LC32:
	.string	"POOL_FALLBACK"
.LC33:
	.string	"REQ_TIMEOUT_MS"
.LC34:
	.string	"SCHED_BENCH_SIZE"
.LC35:
	.string	"a: %d, b: %d, c: %d, d: %d\n"
.LC36:
	.string	"epoll_ctl ADD lfd"
.LC37:
	.string	"epoll_wait"
.LC38:
	.string	"accept4"
.LC39:
	.string	"epoll_ctl ADD"
	.section	.text.unlikely
.LCOLDB40:
	.section	.text.startup,"ax",@progbits
.LHOTB40:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB41:
	.cfi_startproc
	endbr64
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
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	-49152(%rsp), %r11
	.cfi_def_cfa 11, 49208
.LPSRL0:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	.cfi_def_cfa_register 7
	subq	$104, %rsp
	.cfi_def_cfa_offset 49312
	movl	$32768, %edi
	movq	%fs:40, %rax
	movq	%rax, 49240(%rsp)
	xorl	%eax, %eax
	call	*db_create@GOTPCREL(%rip)
	movl	$32768, %edi
	movq	%rax, db_default(%rip)
	call	*db_create@GOTPCREL(%rip)
	movl	$8388608, %edi
	movq	%rax, db_fallback(%rip)
	call	*arena_create@GOTPCREL(%rip)
	movl	$8388608, %edi
	movq	%rax, conn_arena(%rip)
	call	*arena_create@GOTPCREL(%rip)
	leaq	.LC18(%rip), %rdi
	movl	$48, %esi
	movq	%rax, buf_arena(%rip)
	call	*shmem_create@GOTPCREL(%rip)
	leaq	.LC19(%rip), %rdi
	movq	%rax, query_request(%rip)
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.L71
	leaq	.LC20(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	movq	49240(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L169
	addq	$49256, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	$1, %eax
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
.L71:
	.cfi_restore_state
	leaq	.LC21(%rip), %rsi
	movq	%rax, %rdi
	leaq	sock_path(%rip), %r12
	call	*strcmp@GOTPCREL(%rip)
	leaq	.LC22(%rip), %rdi
	testl	%eax, %eax
	sete	is_app_one(%rip)
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC23(%rip), %rdi
	movq	%rax, (%rsp)
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC24(%rip), %rdi
	movq	%rax, 8(%rsp)
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC25(%rip), %rdi
	movq	%rax, 16(%rsp)
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC26(%rip), %rdi
	movq	%rax, 24(%rsp)
	call	*getenv@GOTPCREL(%rip)
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L72
	cmpb	$0, (%rax)
	jne	.L170
.L72:
	leaq	on_sig(%rip), %rbx
	movl	$2, %edi
	movq	%rbx, %rsi
	call	*signal@GOTPCREL(%rip)
	movq	%rbx, %rsi
	movl	$15, %edi
	call	*signal@GOTPCREL(%rip)
	leaq	cleanup(%rip), %rdi
	call	*atexit@GOTPCREL(%rip)
	movq	%r12, %rdi
	call	*unlink@GOTPCREL(%rip)
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$1, %edi
	call	*socket@GOTPCREL(%rip)
	movl	%eax, %ebp
	testl	%eax, %eax
	js	.L156
	movb	$0, 189(%rsp)
	leaq	82(%rsp), %rdi
	movl	$107, %edx
	movq	%r12, %rsi
	movw	$1, 80(%rsp)
	leaq	80(%rsp), %rbx
	call	*strncpy@GOTPCREL(%rip)
	movl	$110, %edx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	*bind@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L157
	movl	$438, %esi
	movq	%r12, %rdi
	call	*chmod@GOTPCREL(%rip)
	movl	$16384, %esi
	movl	%ebp, %edi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L158
	movl	$524288, %edi
	movl	%ebp, lfd(%rip)
	call	*epoll_create1@GOTPCREL(%rip)
	movl	%eax, epfd(%rip)
	testl	%eax, %eax
	js	.L159
	leaq	.LC31(%rip), %r12
	movl	$16, %ebp
	movq	%r12, %rdi
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L77
	movq	%r12, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
	movl	%eax, %ebp
.L77:
	leaq	.LC32(%rip), %r12
	movq	%r12, %rdi
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L78
	movq	%r12, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
	movl	%eax, %r13d
.L79:
	leaq	.LC33(%rip), %r14
	movl	$5000, %r12d
	movq	%r14, %rdi
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L80
	movq	%r14, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
	movl	%eax, %r12d
.L80:
	leaq	.LC34(%rip), %r15
	movl	$8, %r14d
	movq	%r15, %rdi
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L81
	movq	%r15, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
	movl	%eax, %r14d
.L81:
	movl	%r14d, %edi
	call	*set_batch_size_tick@GOTPCREL(%rip)
	movl	%r14d, %r8d
	movl	%r12d, %ecx
	movl	%r13d, %edx
	movl	%ebp, %esi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	movl	$256, %r14d
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	db_default(%rip), %r9
	movq	8(%rsp), %rdx
	movl	%r12d, %r8d
	movq	(%rsp), %rsi
	movl	epfd(%rip), %edi
	movl	%ebp, %ecx
	call	*processor_create@GOTPCREL(%rip)
	movq	db_fallback(%rip), %r9
	movq	24(%rsp), %rdx
	movl	%r12d, %r8d
	movq	16(%rsp), %rsi
	movl	epfd(%rip), %edi
	movl	%r13d, %ecx
	movq	%rax, P_default(%rip)
	call	*processor_create@GOTPCREL(%rip)
	xorl	%edi, %edi
	movl	lfd(%rip), %edx
	leaq	32(%rsp), %rcx
	movq	%rdi, 36(%rsp)
	movl	epfd(%rip), %edi
	movl	$1, %esi
	movq	%rax, P_fallback(%rip)
	movl	$1, 32(%rsp)
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L160
.L82:
	movl	epfd(%rip), %edi
	movl	$10, %ecx
	movl	$4096, %edx
	movq	%rbx, %rsi
	call	*epoll_wait@GOTPCREL(%rip)
	movslq	%eax, %r13
	testl	%r13d, %r13d
	jns	.L83
	call	*__errno_location@GOTPCREL(%rip)
	cmpl	$4, (%rax)
	je	.L82
	jmp	.L161
.L83:
	movq	query_request(%rip), %r12
	cmpl	$0, (%r12)
	jne	.L171
.L85:
	imulq	$12, %r13, %r13
	movq	%rbx, %r12
	addq	%rbx, %r13
	jmp	.L118
.L95:
	movl	(%r12), %r15d
	testb	$24, %r15b
	je	.L97
	xorl	%ecx, %ecx
	testb	$5, %r15b
	je	.L167
.L97:
	testb	$1, %r15b
	jne	.L105
.L99:
	andb	$4, %r15b
	jne	.L108
.L89:
	addq	$12, %r12
.L118:
	cmpq	%r12, %r13
	je	.L172
	movq	4(%r12), %rbp
	testq	%rbp, %rbp
	je	.L173
	movl	0(%rbp), %edx
	cmpl	$-889275714, %edx
	je	.L174
	testl	%edx, %edx
	js	.L89
	cmpq	$0, 24(%rbp)
	jne	.L95
	cmpq	$0, 40(%rbp)
	jne	.L95
	jmp	.L89
.L175:
	movq	16(%rbp), %rdx
	testq	%rdx, %rdx
	je	.L105
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	cmpq	%rax, %rcx
	movq	%rax, %rsi
	cmovbe	%rcx, %rsi
	testq	%rsi, %rsi
	je	.L103
	subq	%rsi, %rcx
	addq	%rsi, 24(%rbp)
	movq	%rcx, 32(%rbp)
.L103:
	subq	%rax, %rdx
	movq	%rdx, 16(%rbp)
.L105:
	movq	32(%rbp), %rsi
	movq	%r14, %rdx
	movl	0(%rbp), %edi
	subq	%rsi, %rdx
	addq	24(%rbp), %rsi
	call	*read@GOTPCREL(%rip)
	testq	%rax, %rax
	jle	.L100
	movq	32(%rbp), %rcx
	movl	4(%rbp), %edx
	addq	%rax, %rcx
	movq	%rcx, 32(%rbp)
	cmpl	$1, %edx
	je	.L175
	testl	%edx, %edx
	jne	.L105
	movq	%rbp, %rdi
	call	conn_process
	jmp	.L105
.L112:
	movl	0(%rbp), %edi
	subq	%rsi, %rdx
	addq	40(%rbp), %rsi
	call	*write@GOTPCREL(%rip)
	testq	%rax, %rax
	jle	.L109
	addq	%rax, 56(%rbp)
.L108:
	movq	56(%rbp), %rsi
	movq	48(%rbp), %rdx
	cmpq	%rdx, %rsi
	jb	.L112
	movq	16(%rbp), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, 48(%rbp)
	testq	%rax, %rax
	jne	.L176
	cmpb	$0, 8(%rbp)
	je	.L116
	xorl	%eax, %eax
	cmpq	$0, 32(%rbp)
	movl	%eax, 4(%rbp)
	jne	.L177
.L117:
	movl	$-2147483647, 68(%rsp)
	movl	0(%rbp), %edx
	leaq	68(%rsp), %rcx
	movl	$3, %esi
	movq	%rbp, 72(%rsp)
	movl	epfd(%rip), %edi
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L89
	jmp	.L115
.L100:
	je	.L166
	call	*__errno_location@GOTPCREL(%rip)
	cmpl	$11, (%rax)
	je	.L99
.L166:
	movl	0(%rbp), %edx
	movl	epfd(%rip), %edi
	xorl	%ecx, %ecx
	movl	$2, %esi
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	0(%rbp), %edi
	call	*close@GOTPCREL(%rip)
	movq	24(%rbp), %rsi
	movq	buf_arena(%rip), %rdi
	call	*arena_release@GOTPCREL(%rip)
	movq	conn_arena(%rip), %rdi
	movq	%rbp, %rsi
	call	*arena_release@GOTPCREL(%rip)
	jmp	.L99
.L172:
	call	*now_ms_mono@GOTPCREL(%rip)
	movq	P_default(%rip), %rdi
	movq	P_fallback(%rip), %rdx
	cmpq	72(%rdi), %rax
	jle	.L120
	movq	64(%rdx), %rcx
	testq	%rcx, %rcx
	je	.L128
	cmpq	64(%rdi), %rcx
	jl	.L120
.L128:
	movl	$1, %esi
	xorl	%ebp, %ebp
.L121:
	call	*processor_on_tick@GOTPCREL(%rip)
	movq	P_fallback(%rip), %rdi
	movl	%ebp, %esi
	call	*processor_on_tick@GOTPCREL(%rip)
	jmp	.L82
.L174:
	movl	(%r12), %esi
	movq	%rbp, %rdi
	call	*processor_on_event@GOTPCREL(%rip)
	jmp	.L89
.L173:
	leaq	68(%rsp), %rax
	movq	%rax, (%rsp)
.L91:
	movl	lfd(%rip), %edi
	movl	$526336, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	call	*accept4@GOTPCREL(%rip)
	movl	%eax, %ebp
	testl	%eax, %eax
	jns	.L87
	call	*__errno_location@GOTPCREL(%rip)
	movl	(%rax), %eax
	cmpl	$11, %eax
	je	.L89
	cmpl	$4, %eax
	je	.L91
	jmp	.L90
.L87:
	movq	conn_arena(%rip), %rdi
	movl	$64, %esi
	call	*arena_alloc@GOTPCREL(%rip)
	movq	buf_arena(%rip), %rdi
	movl	$256, %esi
	movq	%rax, %r15
	call	*arena_alloc@GOTPCREL(%rip)
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	movl	%ebp, (%r15)
	movq	%rdx, 32(%r15)
	movl	epfd(%rip), %edi
	movl	%ebp, %edx
	movl	$1, %esi
	movl	%ecx, 4(%r15)
	movq	(%rsp), %rcx
	movq	%rax, 24(%r15)
	movb	$1, 8(%r15)
	movl	$-2147483647, 68(%rsp)
	movq	%r15, 72(%rsp)
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L91
	jmp	.L162
.L109:
	movl	0(%rbp), %edx
	movl	epfd(%rip), %r15d
	je	.L110
	movl	%edx, (%rsp)
	call	*__errno_location@GOTPCREL(%rip)
	movl	(%rsp), %edx
	cmpl	$11, (%rax)
	je	.L178
.L110:
	xorl	%ecx, %ecx
	movl	$2, %esi
	movl	%r15d, %edi
.L168:
	call	*epoll_ctl@GOTPCREL(%rip)
	movl	0(%rbp), %edi
	call	*close@GOTPCREL(%rip)
	movq	24(%rbp), %rsi
	movq	buf_arena(%rip), %rdi
	call	*arena_release@GOTPCREL(%rip)
	movq	conn_arena(%rip), %rdi
	movq	%rbp, %rsi
	call	*arena_release@GOTPCREL(%rip)
	jmp	.L89
.L120:
	cmpq	72(%rdx), %rax
	jle	.L129
	movl	other_reqs(%rip), %eax
	xorl	%ebp, %ebp
	addl	nreqs(%rip), %eax
	cmpl	$11999, %eax
	setg	%bpl
	xorl	%esi, %esi
	jmp	.L121
.L116:
	movl	0(%rbp), %edx
	xorl	%ecx, %ecx
.L167:
	movl	epfd(%rip), %edi
	movl	$2, %esi
	jmp	.L168
.L171:
	movq	24(%r12), %rdx
	movq	16(%r12), %rsi
	movq	db_default(%rip), %rdi
	call	*db_query@GOTPCREL(%rip)
	movq	db_fallback(%rip), %rdi
	movq	%rax, 32(%r12)
	movq	query_request(%rip), %r12
	movq	16(%r12), %rsi
	movq	24(%r12), %rdx
	call	*db_query@GOTPCREL(%rip)
	xorl	%esi, %esi
	movq	%rax, 40(%r12)
	movq	query_request(%rip), %rax
	movl	%esi, (%rax)
	jmp	.L85
.L129:
	xorl	%esi, %esi
	xorl	%ebp, %ebp
	jmp	.L121
.L176:
	movq	32(%rbp), %rdx
	movl	$1, 4(%rbp)
	testq	%rdx, %rdx
	je	.L114
	cmpq	%rdx, %rax
	movq	%rdx, %rsi
	cmovbe	%rax, %rsi
	subq	%rsi, %rdx
	subq	%rsi, %rax
	addq	%rsi, 24(%rbp)
	movq	%rdx, 32(%rbp)
	movq	%rax, 16(%rbp)
.L114:
	movl	0(%rbp), %edx
	movl	epfd(%rip), %edi
	leaq	56(%rsp), %rcx
	movl	$3, %esi
	movl	$-2147483647, 56(%rsp)
	movq	%rbp, 60(%rsp)
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L89
	jmp	.L115
.L177:
	movq	%rbp, %rdi
	call	conn_process
	jmp	.L117
.L178:
	leaq	44(%rsp), %rcx
	movl	$3, %esi
	movl	%r15d, %edi
	movl	$-2147483643, 44(%rsp)
	movq	%rbp, 48(%rsp)
	call	*epoll_ctl@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L89
	jmp	.L115
.L169:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L78:
	movl	%ebp, %eax
	movl	$2, %ecx
	cltd
	idivl	%ecx
	movl	%eax, %r13d
	jmp	.L79
.L170:
	movl	$255, %edx
	movq	%r12, %rdi
	call	*strncpy@GOTPCREL(%rip)
	movb	$0, 255+sock_path(%rip)
	jmp	.L72
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB41:
.L115:
	.cfi_def_cfa_offset 49312
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	leaq	.LC15(%rip), %rdi
	call	die
.L157:
	leaq	.LC28(%rip), %rdi
	call	die
.L156:
	leaq	.LC27(%rip), %rdi
	call	die
.L162:
	leaq	.LC39(%rip), %rdi
	call	die
.L160:
	leaq	.LC36(%rip), %rdi
	call	die
.L90:
	leaq	.LC38(%rip), %rdi
	call	die
.L161:
	leaq	.LC37(%rip), %rdi
	call	die
.L159:
	leaq	.LC30(%rip), %rdi
	call	die
.L158:
	leaq	.LC29(%rip), %rdi
	call	die
	.cfi_endproc
.LFE41:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE40:
	.section	.text.startup
.LHOTE40:
	.globl	payment_content_length
	.bss
	.align 8
	.type	payment_content_length, @object
	.size	payment_content_length, 8
payment_content_length:
	.zero	8
	.globl	other_reqs
	.align 4
	.type	other_reqs, @object
	.size	other_reqs, 4
other_reqs:
	.zero	4
	.globl	nreqs
	.align 4
	.type	nreqs, @object
	.size	nreqs, 4
nreqs:
	.zero	4
	.globl	is_app_one
	.type	is_app_one, @object
	.size	is_app_one, 1
is_app_one:
	.zero	1
	.globl	amount
	.align 8
	.type	amount, @object
	.size	amount, 8
amount:
	.zero	8
	.globl	query_request
	.align 8
	.type	query_request, @object
	.size	query_request, 8
query_request:
	.zero	8
	.globl	db_fallback
	.align 8
	.type	db_fallback, @object
	.size	db_fallback, 8
db_fallback:
	.zero	8
	.globl	db_default
	.align 8
	.type	db_default, @object
	.size	db_default, 8
db_default:
	.zero	8
	.local	P_fallback
	.comm	P_fallback,8,8
	.local	P_default
	.comm	P_default,8,8
	.globl	buf_arena
	.align 8
	.type	buf_arena, @object
	.size	buf_arena, 8
buf_arena:
	.zero	8
	.globl	conn_arena
	.align 8
	.type	conn_arena, @object
	.size	conn_arena, 8
conn_arena:
	.zero	8
	.data
	.align 32
	.type	sock_path, @object
	.size	sock_path, 256
sock_path:
	.string	"/sockets/backend1.sock"
	.zero	233
	.align 4
	.type	lfd, @object
	.size	lfd, 4
lfd:
	.long	-1
	.align 4
	.type	epfd, @object
	.size	epfd, 4
epfd:
	.long	-1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.quad	62
	.quad	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC11:
	.long	-1
	.long	-1900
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
