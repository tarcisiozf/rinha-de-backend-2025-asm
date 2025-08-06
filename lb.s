	.file	"lb.s"
	.text
	.section	.text.unlikely,"ax",@progbits
	.type	fatal_error, @function
fatal_error:
.LFB189:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	pushq	%rax
	.cfi_def_cfa_offset 16
	call	*perror@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE189:
	.size	fatal_error, .-fatal_error
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Memory usage: %ld KB\n"
	.text
	.p2align 4
	.type	print_memory_usage, @function
print_memory_usage:
.LFB190:
	.cfi_startproc
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	xorl	%edi, %edi
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	*getrusage@GOTPCREL(%rip)
	movq	32(%rsp), %rsi
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rdi
	call	*printf@GOTPCREL(%rip)
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L8
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE190:
	.size	print_memory_usage, .-print_memory_usage
	.section	.rodata.str1.1
.LC1:
	.string	"^C pressed. Shutting down."
.LC2:
	.string	"active_conns: %d\n"
	.text
	.p2align 4
	.type	sigint_handler, @function
sigint_handler:
.LFB191:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	leaq	.LC1(%rip), %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	*puts@GOTPCREL(%rip)
	leaq	.LC2(%rip), %rdi
	xorl	%eax, %eax
	movl	active_conns(%rip), %esi
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	xorl	%eax, %eax
	call	print_memory_usage
	leaq	ring(%rip), %rdi
	call	*io_uring_queue_exit@GOTPCREL(%rip)
	xorl	%edi, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE191:
	.size	sigint_handler, .-sigint_handler
	.p2align 4
	.type	proxy_conn_close.part.0, @function
proxy_conn_close.part.0:
.LFB211:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movl	$1, 28(%rdi)
	movl	(%rdi), %edi
	testl	%edi, %edi
	js	.L12
	call	*close@GOTPCREL(%rip)
	movl	$-1, (%rbx)
.L12:
	movl	4(%rbx), %edi
	testl	%edi, %edi
	js	.L13
	call	*close@GOTPCREL(%rip)
	movl	$-1, 4(%rbx)
.L13:
	movl	8(%rbx), %edi
	testl	%edi, %edi
	js	.L14
	call	*close@GOTPCREL(%rip)
	movl	$-1, 8(%rbx)
.L14:
	movl	12(%rbx), %edi
	testl	%edi, %edi
	js	.L15
	call	*close@GOTPCREL(%rip)
	movl	$-1, 12(%rbx)
.L15:
	movl	16(%rbx), %edi
	testl	%edi, %edi
	js	.L16
	call	*close@GOTPCREL(%rip)
	movl	$-1, 16(%rbx)
.L16:
	movl	20(%rbx), %edi
	testl	%edi, %edi
	js	.L17
	call	*close@GOTPCREL(%rip)
	movl	$-1, 20(%rbx)
.L17:
	movl	$-1, %eax
	lock xaddl	%eax, active_conns(%rip)
	testl	%eax, %eax
	jle	.L21
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	.cfi_restore_state
	xorl	%eax, %eax
	xchgl	active_conns(%rip), %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE211:
	.size	proxy_conn_close.part.0, .-proxy_conn_close.part.0
	.p2align 4
	.type	decr_ref, @function
decr_ref:
.LFB201:
	.cfi_startproc
	decl	24(%rdi)
	jne	.L24
	movl	28(%rdi), %eax
	testl	%eax, %eax
	jne	.L25
.L24:
	ret
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%rdi, %rsi
	movq	pconn_pool(%rip), %rdi
	jmp	*objpool_release@GOTPCREL(%rip)
	.cfi_endproc
.LFE201:
	.size	decr_ref, .-decr_ref
	.section	.text.unlikely
.LCOLDB3:
	.text
.LHOTB3:
	.p2align 4
	.type	submit_accept, @function
submit_accept:
.LFB202:
	.cfi_startproc
	movl	active_conns(%rip), %eax
	cmpl	$2047, %eax
	jle	.L35
	ret
	.p2align 4,,10
	.p2align 3
.L35:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdx, %xmm0
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	.cfi_offset 13, -24
	movl	%edi, %r13d
	pushq	%r12
	.cfi_offset 12, -32
	movq	%rsi, %r12
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset 3, -40
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	jne	.L36
.L29:
	movl	68+ring(%rip), %eax
	movq	req_pool(%rip), %rdi
	vmovq	%xmm0, 8(%rsp)
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpl	92+ring(%rip), %edx
	jnb	.L30
	movl	88+ring(%rip), %ebx
	movl	$10, %ecx
	vpxor	%xmm1, %xmm1, %xmm1
	shrx	%ecx, 192+ring(%rip), %edx
	andl	$1, %edx
	andl	%eax, %ebx
	incl	%eax
	shlx	%edx, %ebx, %ebx
	salq	$6, %rbx
	movl	%eax, 68+ring(%rip)
	xorl	%eax, %eax
	addq	56+ring(%rip), %rbx
	movb	$0, 1(%rbx)
	movw	%ax, 2(%rbx)
	movl	$0, 28(%rbx)
	movq	$0, 40(%rbx)
	vmovdqu	%xmm1, 48(%rbx)
	call	*objpool_get@GOTPCREL(%rip)
	vmovq	8(%rsp), %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	leaq	ring(%rip), %rdi
	movq	$0, 32(%rax)
	vmovdqu	%ymm1, (%rax)
	vpinsrq	$1, %r12, %xmm0, %xmm0
	movl	%r13d, 4(%rbx)
	movb	$13, (%rbx)
	movq	$0, 24(%rbx)
	movq	%rax, 32(%rbx)
	vmovdqu	%xmm0, 8(%rbx)
	vzeroupper
	addq	$24, %rsp
	popq	%rbx
	.cfi_remember_state
	.cfi_restore 3
	popq	%r12
	.cfi_restore 12
	popq	%r13
	.cfi_restore 13
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 8
	jmp	*io_uring_submit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L36:
	.cfi_restore_state
	jmp	.L29
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	submit_accept.cold, @function
submit_accept.cold:
.LFSB202:
.L30:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -40
	.cfi_offset 6, -16
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	call	*objpool_get@GOTPCREL(%rip)
	movl	$10, %ecx
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	%rdx, %rdi
	rep stosl
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE202:
	.text
	.size	submit_accept, .-submit_accept
	.section	.text.unlikely
	.size	submit_accept.cold, .-submit_accept.cold
.LCOLDE3:
	.text
.LHOTE3:
	.section	.text.unlikely
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.type	submit_splice_read, @function
submit_splice_read:
.LFB204:
	.cfi_startproc
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movq	%rdi, %rdx
	movl	(%rax), %esi
	jne	.L41
.L39:
	movq	8(%rdx), %r8
	movl	68+ring(%rip), %ecx
	movl	24(%r8), %eax
	leal	1(%rax), %edi
	movl	%ecx, %eax
	subl	%esi, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L40
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %esi
	andl	$1, %esi
	andl	%ecx, %eax
	incl	%ecx
	shlx	%esi, %eax, %eax
	salq	$6, %rax
	movl	%ecx, 68+ring(%rip)
	xorl	%ecx, %ecx
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movl	$0, 40(%rax)
	movw	%cx, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	vpcmpeqd	%xmm0, %xmm0, %xmm0
	movl	16(%rdx), %ecx
	movl	28(%rdx), %esi
	movl	%edi, 24(%r8)
	leaq	ring(%rip), %rdi
	movb	$30, (%rax)
	movl	%ecx, 44(%rax)
	movq	.LC4(%rip), %rcx
	movl	%esi, 4(%rax)
	movq	%rcx, 24(%rax)
	movq	%rdx, 32(%rax)
	vmovdqu	%xmm0, 8(%rax)
	jmp	*io_uring_submit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L41:
	jmp	.L39
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	submit_splice_read.cold, @function
submit_splice_read.cold:
.LFSB204:
.L40:
	movl	%edi, 24(%r8)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE204:
	.text
	.size	submit_splice_read, .-submit_splice_read
	.section	.text.unlikely
	.size	submit_splice_read.cold, .-submit_splice_read.cold
.LCOLDE7:
	.text
.LHOTE7:
	.section	.text.unlikely
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.type	submit_splice_write, @function
submit_splice_write:
.LFB205:
	.cfi_startproc
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movq	%rdi, %rdx
	movq	%rsi, %rdi
	movl	(%rax), %esi
	jne	.L46
.L44:
	movq	8(%rdx), %r9
	movl	68+ring(%rip), %ecx
	movl	24(%r9), %eax
	leal	1(%rax), %r8d
	movl	%ecx, %eax
	subl	%esi, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L45
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %esi
	andl	$1, %esi
	andl	%ecx, %eax
	incl	%ecx
	shlx	%esi, %eax, %eax
	salq	$6, %rax
	movl	%ecx, 68+ring(%rip)
	xorl	%ecx, %ecx
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movl	$0, 40(%rax)
	movw	%cx, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	vpcmpeqd	%xmm0, %xmm0, %xmm0
	movl	20(%rdx), %esi
	movl	24(%rdx), %ecx
	movl	%r8d, 24(%r9)
	movq	%rdi, 32(%rdx)
	movl	%edi, 24(%rax)
	leaq	ring(%rip), %rdi
	movb	$30, (%rax)
	movl	%esi, 4(%rax)
	movl	%ecx, 44(%rax)
	movl	$3, 28(%rax)
	movq	%rdx, 32(%rax)
	vmovdqu	%xmm0, 8(%rax)
	jmp	*io_uring_submit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L46:
	jmp	.L44
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	submit_splice_write.cold, @function
submit_splice_write.cold:
.LFSB205:
.L45:
	movl	%r8d, 24(%r9)
	movq	%rdi, 32(%rdx)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE205:
	.text
	.size	submit_splice_write, .-submit_splice_write
	.section	.text.unlikely
	.size	submit_splice_write.cold, .-submit_splice_write.cold
.LCOLDE8:
	.text
.LHOTE8:
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC9:
	.string	"zero-copy lb v2 (capped, small pipes)"
	.section	.rodata.str1.1
.LC10:
	.string	"APP_PORT"
.LC11:
	.string	"listening on port %d\n"
.LC12:
	.string	"socket()"
.LC13:
	.string	"setsockopt(SO_REUSEADDR)"
.LC14:
	.string	"bind()"
.LC15:
	.string	"listen()"
.LC16:
	.string	"io_uring_queue_init"
.LC17:
	.string	"io_uring_wait_cqe"
.LC18:
	.string	"socket(AF_UNIX)"
.LC19:
	.string	"unix path too long"
	.section	.rodata.str1.8
	.align 8
.LC20:
	.string	"Failed to connect to backend %s: %s\n"
	.section	.rodata.str1.1
.LC21:
	.string	"pipe(c2b)"
.LC22:
	.string	"pipe(b2c)"
	.section	.text.unlikely
.LCOLDB23:
	.section	.text.startup,"ax",@progbits
.LHOTB23:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB209:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC9(%rip), %rdi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	leaq	.LC10(%rip), %r12
	pushq	%rbx
	.cfi_offset 3, -56
	movl	$9999, %ebx
	subq	$232, %rsp
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	call	*puts@GOTPCREL(%rip)
	movl	$32768, %esi
	movl	$40, %edi
	call	*objpool_create@GOTPCREL(%rip)
	movl	$8192, %esi
	movl	$32, %edi
	movq	%rax, req_pool(%rip)
	call	*objpool_create@GOTPCREL(%rip)
	movq	%r12, %rdi
	movq	%rax, pconn_pool(%rip)
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L48
	movq	%r12, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
	movl	%eax, %ebx
.L48:
	movl	%ebx, %esi
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	*socket@GOTPCREL(%rip)
	movl	%eax, 60(%rsp)
	cmpl	$-1, %eax
	je	.L118
	movl	$1, 72(%rsp)
	leaq	72(%rsp), %r12
	movl	60(%rsp), %edi
	movl	$4, %r8d
	movq	%r12, %rcx
	movl	$2, %edx
	movl	$1, %esi
	call	*setsockopt@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L119
	movl	$2, %r8d
	movq	$0, 100(%rsp)
	leaq	96(%rsp), %rax
	movl	60(%rsp), %edi
	movl	$0, 108(%rsp)
	movl	$16, %edx
	movq	%rax, %rsi
	movw	%r8w, 96(%rsp)
	movbew	%bx, 98(%rsp)
	movq	%rax, (%rsp)
	call	*bind@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L120
	movl	60(%rsp), %edi
	movl	$1024, %esi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L121
	movl	60(%rsp), %ebx
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%ebx, %edi
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L53
	orb	$8, %ah
	movl	$4, %esi
	movl	%ebx, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L53:
	leaq	sigint_handler(%rip), %rsi
	movl	$2, %edi
	call	*signal@GOTPCREL(%rip)
	xorl	%edx, %edx
	leaq	ring(%rip), %rsi
	movl	$1024, %edi
	call	*io_uring_queue_init@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L122
	xorl	%eax, %eax
	leaq	.L67(%rip), %r14
	call	print_memory_usage
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	leaq	80(%rsp), %rax
	movl	60(%rsp), %edi
	leaq	64(%rsp), %rdx
	movq	%rax, %rsi
	movq	%rax, 40(%rsp)
	movl	$16, 64(%rsp)
	movq	%rdx, 48(%rsp)
	call	submit_accept
	leaq	98(%rsp), %rax
	movq	%rax, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L55:
	movl	$11, %eax
	movl	176+ring(%rip), %ecx
	shrx	%eax, 192+ring(%rip), %eax
	andl	$1, %eax
	movl	%eax, %edx
.L61:
	movq	112+ring(%rip), %rax
	movl	(%rax), %esi
	movq	104+ring(%rip), %rax
	movl	(%rax), %eax
	cmpl	%eax, %esi
	je	.L56
	andl	%ecx, %eax
	shlx	%edx, %eax, %eax
	salq	$4, %rax
	addq	152+ring(%rip), %rax
	testb	$1, 201+ring(%rip)
	jne	.L146
	cmpq	$-1, (%rax)
	jne	.L147
	movq	104+ring(%rip), %rsi
	movl	8(%rax), %edi
	movl	(%rsi), %eax
	incl	%eax
	movl	%eax, (%rsi)
	testl	%edi, %edi
	jns	.L61
.L56:
	movq	$0, 72(%rsp)
	.p2align 4,,10
	.p2align 3
.L59:
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	movl	$1, %ecx
	movq	%r12, %rsi
	leaq	ring(%rip), %rdi
	call	*__io_uring_get_cqe@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L148
	call	*__errno_location@GOTPCREL(%rip)
	cmpl	$4, (%rax)
	je	.L55
	jmp	.L123
	.p2align 4,,10
	.p2align 3
.L146:
	movq	%rax, 72(%rsp)
	testq	%rax, %rax
	je	.L59
.L63:
	movq	104+ring(%rip), %rdx
	movq	(%rax), %r15
	movslq	8(%rax), %rbx
	movl	(%rdx), %eax
	movl	(%r15), %ecx
	incl	%eax
	movl	%eax, (%rdx)
	cmpl	$13, %ecx
	ja	.L65
	movl	%ecx, %eax
	movslq	(%r14,%rax,4), %rax
	addq	%r14, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L67:
	.long	.L69-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L65-.L67
	.long	.L68-.L67
	.long	.L66-.L67
	.long	.L68-.L67
	.long	.L66-.L67
	.section	.text.startup
	.p2align 4,,10
	.p2align 3
.L70:
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rsi
	movl	60(%rsp), %edi
	call	submit_accept
	.p2align 4,,10
	.p2align 3
.L65:
	movq	req_pool(%rip), %rdi
	movq	%r15, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L66:
	movq	8(%r15), %r13
	testl	%ebx, %ebx
	js	.L149
	movq	32(%r15), %rsi
	cmpq	%rsi, %rbx
	jb	.L150
	xorl	%eax, %eax
	cmpl	$11, %ecx
	movq	%r15, %rdi
	setne	%al
	leal	10(%rax,%rax), %eax
	movl	%eax, (%r15)
	call	submit_splice_read
	decl	24(%r13)
	jne	.L55
.L136:
	movl	28(%r13), %eax
	testl	%eax, %eax
	je	.L55
	movq	pconn_pool(%rip), %rdi
	movq	%r13, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L68:
	movq	8(%r15), %r13
	testl	%ebx, %ebx
	je	.L95
	js	.L151
	xorl	%eax, %eax
	cmpl	$10, %ecx
	movslq	%ebx, %rsi
	setne	%al
	leal	11(%rax,%rax), %eax
	movl	%eax, (%r15)
.L142:
	movq	%r15, %rdi
	call	submit_splice_write
	decl	24(%r13)
	jne	.L55
	jmp	.L136
	.p2align 4,,10
	.p2align 3
.L69:
	testl	%ebx, %ebx
	js	.L70
	movl	active_conns(%rip), %eax
	cmpl	$2047, %eax
	jg	.L139
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%ebx, %edi
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L73
	orb	$8, %ah
	movl	$4, %esi
	movl	%ebx, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L73:
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rsi
	movl	60(%rsp), %edi
	call	submit_accept
	movl	$1, %eax
	lock xaddl	%eax, rr_counter(%rip)
	leaq	BACKENDS(%rip), %rsi
	xorl	%edx, %edx
	movl	$1, %edi
	andl	$1, %eax
	movq	(%rsi,%rax,8), %rax
	movl	$1, %esi
	movq	%rax, 16(%rsp)
	call	*socket@GOTPCREL(%rip)
	vmovd	%ebx, %xmm3
	vpinsrd	$1, %eax, %xmm3, %xmm2
	movl	%eax, %r13d
	vmovq	%xmm2, 8(%rsp)
	testl	%eax, %eax
	js	.L124
	movq	32(%rsp), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	movl	$1, %edi
	vmovdqu	%ymm0, 64(%rax)
	vmovdqu	%ymm0, (%rax)
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	%xmm0, 92(%rax)
	movw	%di, 96(%rsp)
	movq	16(%rsp), %rdi
	vzeroupper
	call	*strlen@GOTPCREL(%rip)
	cmpq	$107, %rax
	ja	.L125
	movq	16(%rsp), %rsi
	movq	32(%rsp), %rdi
	movl	$107, %edx
	call	*strncpy@GOTPCREL(%rip)
	movq	(%rsp), %rsi
	movl	$110, %edx
	movl	%r13d, %edi
	call	*connect@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L152
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%r13d, %edi
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L77
	orb	$8, %ah
	movl	$4, %esi
	movl	%r13d, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L77:
	movl	$32768, 68(%rsp)
	leaq	68(%rsp), %rax
	movl	%r13d, %edi
	movl	$4, %r8d
	movq	%rax, %rcx
	movl	$8, %edx
	movl	$1, %esi
	movq	%rax, 16(%rsp)
	call	*setsockopt@GOTPCREL(%rip)
	movq	16(%rsp), %rcx
	movl	$4, %r8d
	movl	$7, %edx
	movl	$1, %esi
	movl	%r13d, %edi
	call	*setsockopt@GOTPCREL(%rip)
	lock incl	active_conns(%rip)
	movq	pconn_pool(%rip), %rdi
	call	*objpool_get@GOTPCREL(%rip)
	vpcmpeqd	%xmm4, %xmm4, %xmm4
	movq	%rax, %r13
	movq	8(%rsp), %rax
	movq	$0, 24(%r13)
	leaq	8(%r13), %rdi
	movq	%rax, 0(%r13)
	vmovdqu	%xmm4, 8(%r13)
	call	*pipe@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L126
	leaq	16(%r13), %rdi
	call	*pipe@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L127
	movl	8(%r13), %edi
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%edi, 8(%rsp)
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L80
	orb	$8, %ah
	movl	8(%rsp), %edi
	movl	$4, %esi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L80:
	movl	12(%r13), %edi
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%edi, 8(%rsp)
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L81
	orb	$8, %ah
	movl	8(%rsp), %edi
	movl	$4, %esi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L81:
	movl	16(%r13), %edi
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%edi, 8(%rsp)
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L82
	orb	$8, %ah
	movl	8(%rsp), %edi
	movl	$4, %esi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L82:
	movl	20(%r13), %edi
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%edi, 8(%rsp)
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L83
	orb	$8, %ah
	movl	8(%rsp), %edi
	movl	$4, %esi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L83:
	movl	12(%r13), %eax
	movl	8(%r13), %edi
	movl	$4096, %edx
	movl	$1031, %esi
	movl	%eax, 8(%rsp)
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movl	8(%rsp), %edi
	movl	$4096, %edx
	movl	$1031, %esi
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movl	20(%r13), %eax
	movl	16(%r13), %edi
	movl	$4096, %edx
	movl	$1031, %esi
	movl	%eax, 8(%rsp)
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movl	8(%rsp), %edi
	movl	$4096, %edx
	movl	$1031, %esi
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	xorl	%edx, %edx
	xorl	%eax, %eax
	movl	$3, %esi
	movl	%ebx, %edi
	call	*fcntl@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L84
	orb	$8, %ah
	movl	$4, %esi
	movl	%ebx, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
.L84:
	movl	$32768, 68(%rsp)
	movq	16(%rsp), %rcx
	movl	%ebx, %edi
	movl	$4, %r8d
	movl	$8, %edx
	movl	$1, %esi
	call	*setsockopt@GOTPCREL(%rip)
	movq	16(%rsp), %rcx
	movl	$4, %r8d
	movl	$7, %edx
	movl	$1, %esi
	movl	%ebx, %edi
	call	*setsockopt@GOTPCREL(%rip)
	vmovdqu	0(%r13), %xmm0
	movq	req_pool(%rip), %rdi
	vmovdqa	%xmm0, 16(%rsp)
	call	*objpool_get@GOTPCREL(%rip)
	vmovdqa	16(%rsp), %xmm0
	movq	%r13, 8(%rax)
	movq	%rax, %rdi
	movl	$10, (%rax)
	movq	$0, 32(%rax)
	vmovdqu	%xmm0, 16(%rax)
	call	submit_splice_read
	vmovd	16(%r13), %xmm0
	movq	req_pool(%rip), %rdi
	vpinsrd	$1, 20(%r13), %xmm0, %xmm1
	vmovd	4(%r13), %xmm0
	vpinsrd	$1, 0(%r13), %xmm0, %xmm0
	vpunpcklqdq	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 16(%rsp)
	call	*objpool_get@GOTPCREL(%rip)
	vmovdqa	16(%rsp), %xmm0
	movl	$12, (%rax)
	movq	%rax, %rdi
	movq	%r13, 8(%rax)
	movq	$0, 32(%rax)
	vmovdqu	%xmm0, 16(%rax)
	call	submit_splice_read
	movq	req_pool(%rip), %rdi
	movq	%r15, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L148:
	movq	72(%rsp), %rax
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L149:
	cmpl	$-11, %ebx
	je	.L106
	cmpl	$-4, %ebx
	je	.L106
.L95:
	testq	%r13, %r13
	je	.L97
	movl	28(%r13), %ecx
	testl	%ecx, %ecx
	jne	.L97
	movq	%r13, %rdi
	call	proxy_conn_close.part.0
.L97:
	decl	24(%r13)
	jne	.L131
	movl	28(%r13), %edx
	testl	%edx, %edx
	jne	.L153
.L131:
	movq	req_pool(%rip), %rdi
	movq	%r15, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rsi
	movl	60(%rsp), %edi
	call	submit_accept
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L106:
	movq	32(%r15), %rsi
	jmp	.L142
.L152:
	call	*__errno_location@GOTPCREL(%rip)
	movl	(%rax), %edi
	call	*strerror@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	movq	16(%rsp), %rdx
	leaq	.LC20(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
	movl	%r13d, %edi
	call	*close@GOTPCREL(%rip)
.L139:
	movl	%ebx, %edi
	call	*close@GOTPCREL(%rip)
	movq	req_pool(%rip), %rdi
	movq	%r15, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L147:
	movq	%rax, 72(%rsp)
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L151:
	cmpl	$-11, %ebx
	je	.L105
	cmpl	$-4, %ebx
	je	.L105
	testq	%r13, %r13
	je	.L92
	movl	28(%r13), %esi
	testl	%esi, %esi
	jne	.L92
	movq	%r13, %rdi
	call	proxy_conn_close.part.0
.L92:
	movq	%r13, %rdi
	call	decr_ref
	jmp	.L131
	.p2align 4,,10
	.p2align 3
.L150:
	subq	%rbx, %rsi
	movq	%rsi, 32(%r15)
	jmp	.L142
.L105:
	movq	%r15, %rdi
	call	submit_splice_read
	movq	%r13, %rdi
	call	decr_ref
	jmp	.L55
.L153:
	movq	pconn_pool(%rip), %rdi
	movq	%r13, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L131
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB209:
.L118:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	leaq	.LC12(%rip), %rdi
	call	fatal_error
.L127:
	leaq	.LC22(%rip), %rdi
	call	fatal_error
.L126:
	leaq	.LC21(%rip), %rdi
	call	fatal_error
.L125:
	call	*__errno_location@GOTPCREL(%rip)
	leaq	.LC19(%rip), %rdi
	movl	$36, (%rax)
	call	fatal_error
.L124:
	leaq	.LC18(%rip), %rdi
	call	fatal_error
.L123:
	leaq	.LC17(%rip), %rdi
	call	fatal_error
.L122:
	leaq	.LC16(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L121:
	leaq	.LC15(%rip), %rdi
	call	fatal_error
.L120:
	leaq	.LC14(%rip), %rdi
	call	fatal_error
.L119:
	leaq	.LC13(%rip), %rdi
	call	fatal_error
	.cfi_endproc
.LFE209:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE23:
	.section	.text.startup
.LHOTE23:
	.globl	pconn_pool
	.bss
	.align 8
	.type	pconn_pool, @object
	.size	pconn_pool, 8
pconn_pool:
	.zero	8
	.globl	req_pool
	.align 8
	.type	req_pool, @object
	.size	req_pool, 8
req_pool:
	.zero	8
	.globl	ring
	.align 32
	.type	ring, @object
	.size	ring, 216
ring:
	.zero	216
	.local	active_conns
	.comm	active_conns,4,4
	.local	rr_counter
	.comm	rr_counter,4,4
	.section	.rodata.str1.1
.LC24:
	.string	"sockets/one.sock"
.LC25:
	.string	"sockets/two.sock"
	.section	.data.rel.ro.local,"aw"
	.align 16
	.type	BACKENDS, @object
	.size	BACKENDS, 16
BACKENDS:
	.quad	.LC24
	.quad	.LC25
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	4096
	.long	3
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
