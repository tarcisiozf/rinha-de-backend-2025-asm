	.file	"lb.s"
	.text
	.p2align 4
	.globl	sig_handler
	.type	sig_handler, @function
sig_handler:
.LFB199:
	.cfi_startproc
	endbr64
	movl	$0, running(%rip)
	ret
	.cfi_endproc
.LFE199:
	.size	sig_handler, .-sig_handler
	.p2align 4
	.globl	init_connection_pool
	.type	init_connection_pool, @function
init_connection_pool:
.LFB187:
	.cfi_startproc
	endbr64
	movl	$8, %esi
	leaq	connections(%rip), %rdx
	leaq	buffers(%rip), %rax
	vmovd	%esi, %xmm9
	movl	$1, %esi
	vmovq	%rdx, %xmm3
	movq	%rax, 16+connections(%rip)
	vmovd	%esi, %xmm8
	vmovq	%rax, %xmm4
	vpbroadcastq	%xmm3, %ymm7
	movl	$32, %esi
	vmovd	%esi, %xmm6
	movl	$4096, %esi
	leaq	24(%rdx), %rax
	vmovdqa	.LC0(%rip), %ymm3
	vmovd	%esi, %xmm5
	vpbroadcastq	%xmm4, %ymm4
	leaq	65280(%rax), %rcx
	vpbroadcastd	%xmm9, %ymm9
	vpbroadcastd	%xmm8, %ymm8
	vpbroadcastd	%xmm6, %ymm6
	vpbroadcastd	%xmm5, %ymm5
	.p2align 4,,10
	.p2align 3
.L4:
	vmovdqa	%ymm3, %ymm0
	addq	$256, %rax
	vpaddd	%ymm9, %ymm3, %ymm3
	vpaddd	%ymm8, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpshufd	$80, %ymm0, %ymm1
	vpshufd	$250, %ymm0, %ymm0
	vpmuldq	%ymm6, %ymm1, %ymm10
	vpmuldq	%ymm6, %ymm0, %ymm2
	vpmuldq	%ymm5, %ymm1, %ymm1
	vpmuldq	%ymm5, %ymm0, %ymm0
	vpaddq	%ymm7, %ymm10, %ymm10
	vpaddq	%ymm7, %ymm2, %ymm2
	vpaddq	%ymm4, %ymm1, %ymm1
	vpaddq	%ymm4, %ymm0, %ymm0
	vmovq	%xmm10, -256(%rax)
	vpextrq	$1, %xmm10, -224(%rax)
	vmovq	%xmm2, -128(%rax)
	vextracti128	$0x1, %ymm10, %xmm10
	vpextrq	$1, %xmm2, -96(%rax)
	vpextrq	$1, %xmm1, -200(%rax)
	vextracti128	$0x1, %ymm2, %xmm2
	vmovq	%xmm1, -232(%rax)
	vpextrq	$1, %xmm0, -72(%rax)
	vextracti128	$0x1, %ymm1, %xmm1
	vmovq	%xmm0, -104(%rax)
	vextracti128	$0x1, %ymm0, %xmm0
	vpextrq	$1, %xmm10, -160(%rax)
	vpextrq	$1, %xmm2, -32(%rax)
	vmovq	%xmm10, -192(%rax)
	vpextrq	$1, %xmm1, -136(%rax)
	vpextrq	$1, %xmm0, -8(%rax)
	vmovq	%xmm2, -64(%rax)
	vmovq	%xmm1, -168(%rax)
	vmovq	%xmm0, -40(%rax)
	cmpq	%rax, %rcx
	jne	.L4
	leaq	8359936+buffers(%rip), %rdi
	leaq	65312+connections(%rip), %rax
	movq	%rdx, conn_pool(%rip)
	vmovq	%rdi, %xmm0
	movq	%rax, 65304+connections(%rip)
	addq	$32, %rax
	leaq	4096(%rdi), %rsi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	leaq	8192(%rdi), %rcx
	addq	$12288, %rdi
	vmovdqa	%xmm0, 65328+connections(%rip)
	vmovq	%rsi, %xmm0
	addq	$12288, %rsi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	movq	$0, 65528+connections(%rip)
	vmovdqa	%xmm0, 65360+connections(%rip)
	vmovq	%rcx, %xmm0
	addq	$12288, %rcx
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65392+connections(%rip)
	vmovq	%rdi, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65424+connections(%rip)
	vmovq	%rsi, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65456+connections(%rip)
	vmovq	%rcx, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	leaq	4096(%rcx), %rax
	movq	%rax, 65520+connections(%rip)
	vmovdqa	%xmm0, 65488+connections(%rip)
	vzeroupper
	ret
	.cfi_endproc
.LFE187:
	.size	init_connection_pool, .-init_connection_pool
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	"socket"
.LC6:
	.string	"bind"
.LC7:
	.string	"listen"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.globl	setup_server_socket
	.type	setup_server_socket, @function
setup_server_socket:
.LFB191:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%edx, %edx
	movl	$2049, %esi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	%edi, %ebp
	movl	$2, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	call	*socket@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L15
	leaq	8(%rsp), %r12
	movl	%eax, %ebx
	movl	$4, %r8d
	movl	$2, %edx
	movq	%r12, %rcx
	movl	$1, %esi
	movl	%eax, %edi
	movl	$1, 8(%rsp)
	call	*setsockopt@GOTPCREL(%rip)
	movq	%r12, %rcx
	movl	$4, %r8d
	movl	$1, %edx
	movl	$6, %esi
	movl	%ebx, %edi
	leaq	12(%rsp), %r12
	call	*setsockopt@GOTPCREL(%rip)
	movl	$4, %r8d
	movq	%r12, %rcx
	movl	$8, %edx
	movl	$1, %esi
	movl	%ebx, %edi
	movl	$65536, 12(%rsp)
	call	*setsockopt@GOTPCREL(%rip)
	movl	$7, %edx
	movl	$1, %esi
	movl	%ebx, %edi
	movl	$4, %r8d
	movq	%r12, %rcx
	call	*setsockopt@GOTPCREL(%rip)
	movl	$2, %eax
	leaq	16(%rsp), %rsi
	movl	$16, %edx
	movl	%ebx, %edi
	movq	$0, 20(%rsp)
	movl	$0, 28(%rsp)
	movw	%ax, 16(%rsp)
	movbew	%bp, 18(%rsp)
	call	*bind@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L16
	movl	$2048, %esi
	movl	%ebx, %edi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L17
	xorl	%edx, %edx
	movl	$3, %esi
	movl	%ebx, %edi
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movl	$4, %esi
	movl	%ebx, %edi
	orb	$8, %ah
	movl	%eax, %edx
	xorl	%eax, %eax
	call	*fcntl@GOTPCREL(%rip)
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L19:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	setup_server_socket.cold, @function
setup_server_socket.cold:
.LFSB191:
.L17:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	leaq	.LC7(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L16:
	leaq	.LC6(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L15:
	leaq	.LC5(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE191:
	.text
	.size	setup_server_socket, .-setup_server_socket
	.section	.text.unlikely
	.size	setup_server_socket.cold, .-setup_server_socket.cold
.LCOLDE8:
	.text
.LHOTE8:
	.section	.rodata.str1.1
.LC9:
	.string	"Memory lock limit: %ld KB\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC10:
	.string	"Warning: Low memory lock limit. Consider increasing with:"
	.align 8
.LC11:
	.string	"  docker run --ulimit memlock=67108864:67108864 ...\n"
	.section	.rodata.str1.1
.LC12:
	.string	"io_uring_queue_init"
	.section	.rodata.str1.8
	.align 8
.LC13:
	.string	"Retrying with smaller queue depth..."
	.section	.rodata.str1.1
.LC14:
	.string	"io_uring_queue_init (retry)"
	.section	.rodata.str1.8
	.align 8
.LC15:
	.string	"Successfully initialized with queue depth 512"
	.align 8
.LC16:
	.string	"Load Balancer listening on port %d\n"
	.section	.rodata.str1.1
.LC17:
	.string	"Forwarding to Unix sockets:"
.LC18:
	.string	"  - sockets/one.sock"
.LC19:
	.string	"  - sockets/two.sock"
	.section	.rodata.str1.8
	.align 8
.LC20:
	.string	"Container-optimized: queue=%d, connections=%d\n\n"
	.section	.rodata.str1.1
.LC23:
	.string	"io_uring_wait_cqe: %s\n"
.LC28:
	.string	"\nLoad balancer stopped"
	.section	.rodata.str1.8
	.align 8
.LC29:
	.string	"Backend 1 active connections: %d\n"
	.align 8
.LC30:
	.string	"Backend 2 active connections: %d\n"
	.section	.text.unlikely
.LCOLDB34:
	.section	.text.startup,"ax",@progbits
.LHOTB34:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB200:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$2, %edi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	leaq	sig_handler(%rip), %rbx
	movq	%rbx, %rsi
	andq	$-32, %rsp
	subq	$288, %rsp
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	call	*signal@GOTPCREL(%rip)
	movq	%rbx, %rsi
	movl	$15, %edi
	call	*signal@GOTPCREL(%rip)
	leaq	32(%rsp), %rsi
	movl	$8, %edi
	call	*getrlimit@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.L283
.L22:
	movl	$8, %ecx
	leaq	connections(%rip), %rbx
	leaq	buffers(%rip), %r12
	vmovd	%ecx, %xmm9
	movl	$1, %ecx
	vmovq	%rbx, %xmm3
	movq	%r12, 16+connections(%rip)
	vmovd	%ecx, %xmm8
	vmovq	%r12, %xmm4
	vpbroadcastq	%xmm3, %ymm7
	movl	$32, %ecx
	vmovd	%ecx, %xmm5
	movl	$4096, %ecx
	vpbroadcastq	%xmm4, %ymm6
	vmovdqa	.LC0(%rip), %ymm3
	leaq	48(%rbx), %rax
	vmovd	%ecx, %xmm4
	vpbroadcastd	%xmm9, %ymm9
	leaq	65280(%rax), %rdx
	vpbroadcastd	%xmm8, %ymm8
	vpbroadcastd	%xmm5, %ymm5
	vpbroadcastd	%xmm4, %ymm4
	.p2align 4,,10
	.p2align 3
.L24:
	vmovdqa	%ymm3, %ymm0
	addq	$256, %rax
	vpaddd	%ymm9, %ymm3, %ymm3
	vpaddd	%ymm8, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpshufd	$80, %ymm0, %ymm1
	vpshufd	$250, %ymm0, %ymm0
	vpmuldq	%ymm5, %ymm1, %ymm10
	vpmuldq	%ymm5, %ymm0, %ymm2
	vpmuldq	%ymm4, %ymm1, %ymm1
	vpmuldq	%ymm4, %ymm0, %ymm0
	vpaddq	%ymm7, %ymm10, %ymm10
	vpaddq	%ymm7, %ymm2, %ymm2
	vpaddq	%ymm6, %ymm1, %ymm1
	vpaddq	%ymm6, %ymm0, %ymm0
	vmovq	%xmm10, -280(%rax)
	vpextrq	$1, %xmm10, -248(%rax)
	vmovq	%xmm2, -152(%rax)
	vextracti128	$0x1, %ymm10, %xmm10
	vpextrq	$1, %xmm2, -120(%rax)
	vpextrq	$1, %xmm1, -224(%rax)
	vextracti128	$0x1, %ymm2, %xmm2
	vmovq	%xmm1, -256(%rax)
	vpextrq	$1, %xmm0, -96(%rax)
	vextracti128	$0x1, %ymm1, %xmm1
	vmovq	%xmm0, -128(%rax)
	vextracti128	$0x1, %ymm0, %xmm0
	vpextrq	$1, %xmm10, -184(%rax)
	vpextrq	$1, %xmm2, -56(%rax)
	vmovq	%xmm10, -216(%rax)
	vpextrq	$1, %xmm1, -160(%rax)
	vpextrq	$1, %xmm0, -32(%rax)
	vmovq	%xmm2, -88(%rax)
	vmovq	%xmm1, -192(%rax)
	vmovq	%xmm0, -64(%rax)
	cmpq	%rdx, %rax
	jne	.L24
	leaq	8359936+buffers(%rip), %rsi
	leaq	65312+connections(%rip), %rax
	movq	%rbx, conn_pool(%rip)
	vmovq	%rsi, %xmm0
	movq	%rax, 65304+connections(%rip)
	addq	$32, %rax
	leaq	4096(%rsi), %rdi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	addq	$8192, %rsi
	movq	$0, 65528+connections(%rip)
	vmovdqa	%xmm0, 65328+connections(%rip)
	vmovq	%rdi, %xmm0
	addq	$8192, %rdi
	leaq	ring(%rip), %r13
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	leaq	160(%rsp), %rdx
	vmovdqa	%xmm0, 65360+connections(%rip)
	vmovq	%rsi, %xmm0
	addq	$8192, %rsi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65392+connections(%rip)
	vmovq	%rdi, %xmm0
	addq	$8192, %rdi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65424+connections(%rip)
	vmovq	%rsi, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	addq	$32, %rax
	vmovdqa	%xmm0, 65456+connections(%rip)
	vmovq	%rdi, %xmm0
	movl	$4096, %edi
	vpinsrq	$1, %rax, %xmm0, %xmm0
	leaq	8192(%rsi), %rax
	movq	%r13, %rsi
	vmovdqa	%xmm0, 65488+connections(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqa	%ymm0, 224(%rsp)
	vmovdqa	%ymm0, 160(%rsp)
	vmovdqa	%ymm0, 192(%rsp)
	vmovdqu	%ymm0, 248(%rsp)
	movq	%rax, 65520+connections(%rip)
	vzeroupper
	call	*io_uring_queue_init_params@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L284
.L26:
	movl	$9999, %edi
	call	setup_server_socket
	movl	$9999, %esi
	leaq	.LC16(%rip), %rdi
	movl	%eax, server_fd(%rip)
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC17(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	leaq	.LC18(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	leaq	.LC19(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	movl	$4096, %esi
	leaq	.LC20(%rip), %rdi
	movl	$2048, %edx
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	.LC21(%rip), %r8
	movq	.LC22(%rip), %rdi
	movl	$32, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L30:
	movl	68+ring(%rip), %edx
	movl	%edx, %eax
	subl	%ecx, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L32
	movl	88+ring(%rip), %eax
	movl	$10, %ecx
	shrx	%ecx, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	xorl	%edx, %edx
	addq	56+ring(%rip), %rax
	movw	%dx, 2(%rax)
	movq	conn_pool(%rip), %rdx
	movb	$0, 1(%rax)
	movl	$0, 28(%rax)
	movq	$0, 40(%rax)
	vmovdqu	%xmm0, 48(%rax)
	testq	%rdx, %rdx
	je	.L32
	movq	24(%rdx), %rcx
	vmovdqu	%xmm1, 8(%rdx)
	movq	%r8, (%rdx)
	movq	%rcx, conn_pool(%rip)
	movq	%rdx, %rcx
	subq	%rbx, %rcx
	sarq	$5, %rcx
	salq	$12, %rcx
	addq	%r12, %rcx
	movq	%rcx, 16(%rdx)
	movl	server_fd(%rip), %ecx
	movb	$13, (%rax)
	movl	%ecx, 4(%rax)
	movq	%rdi, 24(%rax)
	movq	%rdx, 32(%rax)
	vmovdqu	%xmm0, 8(%rax)
.L32:
	decl	%esi
	je	.L285
.L34:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	je	.L30
	jmp	.L30
.L285:
	movq	%r13, %rdi
	call	*io_uring_submit@GOTPCREL(%rip)
	leaq	24(%rsp), %rax
	movq	%rax, 8(%rsp)
.L209:
	movl	running(%rip), %eax
	testl	%eax, %eax
	je	.L36
	movl	$11, %eax
	movl	176+ring(%rip), %esi
	shrx	%eax, 192+ring(%rip), %edx
	andl	$1, %edx
.L42:
	movq	112+ring(%rip), %rax
	movl	(%rax), %ecx
	movq	104+ring(%rip), %rax
	movl	(%rax), %eax
	cmpl	%eax, %ecx
	je	.L37
	andl	%esi, %eax
	shlx	%edx, %eax, %eax
	salq	$4, %rax
	addq	152+ring(%rip), %rax
	testb	$1, 201+ring(%rip)
	jne	.L286
	cmpq	$-1, (%rax)
	jne	.L287
	movq	104+ring(%rip), %rcx
	movl	8(%rax), %edi
	movl	(%rcx), %eax
	incl	%eax
	movl	%eax, (%rcx)
	testl	%edi, %edi
	jns	.L42
.L37:
	movq	$0, 24(%rsp)
.L40:
	movq	8(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	movl	$1, %ecx
	movq	%r13, %rdi
	call	*__io_uring_get_cqe@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L288
	cmpl	$-4, %eax
	je	.L209
	negl	%eax
	movl	%eax, %edi
	call	*strerror@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	leaq	.LC23(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
.L36:
	movl	server_fd(%rip), %edi
	call	*close@GOTPCREL(%rip)
	movq	%r13, %rdi
	call	*io_uring_queue_exit@GOTPCREL(%rip)
	leaq	.LC28(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	leaq	.LC29(%rip), %rdi
	xorl	%eax, %eax
	movl	8+backends(%rip), %esi
	call	*printf@GOTPCREL(%rip)
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	movl	24+backends(%rip), %esi
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L289
	leaq	-40(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L286:
	.cfi_restore_state
	movq	%rax, 24(%rsp)
	testq	%rax, %rax
	je	.L40
.L44:
	movq	(%rax), %r14
	testq	%r14, %r14
	je	.L184
	cmpb	$5, 8(%r14)
	movl	8(%rax), %r15d
	ja	.L48
	movzbl	8(%r14), %eax
	leaq	.L50(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L50:
	.long	.L55-.L50
	.long	.L54-.L50
	.long	.L53-.L50
	.long	.L52-.L50
	.long	.L51-.L50
	.long	.L49-.L50
	.section	.text.startup
.L51:
	testl	%r15d, %r15d
	jg	.L290
	cmpl	$-11, %r15d
	je	.L280
.L174:
	movl	(%r14), %edi
.L255:
	testl	%edi, %edi
	jle	.L181
	call	*close@GOTPCREL(%rip)
	movl	$-1, (%r14)
.L181:
	movl	4(%r14), %edi
	testl	%edi, %edi
	jle	.L182
	call	*close@GOTPCREL(%rip)
	movl	$-1, 4(%r14)
.L182:
	movzbl	9(%r14), %eax
	cmpb	$1, %al
	jbe	.L291
.L183:
	movq	conn_pool(%rip), %rax
	movq	%r14, conn_pool(%rip)
	movq	%rax, 24(%r14)
.L48:
	cmpq	$0, 24(%rsp)
	jne	.L184
.L47:
	movq	%r13, %rdi
	call	*io_uring_submit@GOTPCREL(%rip)
	jmp	.L209
.L184:
	movq	104+ring(%rip), %rdx
	movl	(%rdx), %eax
	incl	%eax
	movl	%eax, (%rdx)
	jmp	.L47
.L283:
	movl	$10, %eax
	leaq	.LC9(%rip), %rdi
	shrx	%rax, 32(%rsp), %rsi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	cmpq	$67108863, 32(%rsp)
	ja	.L22
	leaq	.LC10(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	leaq	.LC11(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	jmp	.L22
.L288:
	movq	24(%rsp), %rax
	jmp	.L44
.L49:
	testl	%r15d, %r15d
	jle	.L163
	addw	14(%r14), %r15w
	movw	%r15w, 14(%r14)
	cmpw	12(%r14), %r15w
	jnb	.L174
.L282:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L276
.L176:
	movl	68+ring(%rip), %edx
	movl	(%r14), %edi
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L255
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	xorl	%ecx, %ecx
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%rcx, 40(%rax)
	movw	$0, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	movb	$5, 8(%r14)
	movzwl	14(%r14), %esi
	movzwl	12(%r14), %ecx
	movq	%rsi, %rdx
	addq	16(%r14), %rsi
	jmp	.L211
.L55:
	testl	%r15d, %r15d
	js	.L174
	movl	%r15d, (%r14)
	leaq	20(%rsp), %rcx
	movl	$4, %r8d
	movl	$1, %edx
	movl	$6, %esi
	movl	%r15d, %edi
	movl	$1, 20(%rsp)
	call	*setsockopt@GOTPCREL(%rip)
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L292
.L58:
	movl	68+ring(%rip), %edx
	movl	(%r14), %edi
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L59
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	xorl	%r11d, %r11d
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	xorl	%r15d, %r15d
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%r11, 40(%rax)
	movw	$0, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	movq	16(%r14), %rdx
	movb	$1, 8(%r14)
	movb	$27, (%rax)
	movl	%edi, 4(%rax)
	movq	%r15, 8(%rax)
	movq	%rdx, 16(%rax)
	movq	$4096, 24(%rax)
	movq	%r14, 32(%rax)
.L60:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L293
.L65:
	movl	68+ring(%rip), %edx
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L48
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	vpxor	%xmm0, %xmm0, %xmm0
	andl	%edx, %eax
	incl	%edx
	movl	%edx, 68+ring(%rip)
	shlx	%ecx, %eax, %eax
	movq	conn_pool(%rip), %rdx
	salq	$6, %rax
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movw	$0, 2(%rax)
	movl	%r9d, 28(%rax)
	movq	%r10, 40(%rax)
	vmovdqu	%xmm0, 48(%rax)
	testq	%rdx, %rdx
	je	.L48
	movq	24(%rdx), %rcx
	xorl	%r8d, %r8d
	movq	$-1, (%rdx)
	movq	%r8, 9(%rdx)
	movq	%rcx, conn_pool(%rip)
	movq	%rdx, %rcx
	subq	%rbx, %rcx
	movb	$0, 8(%rdx)
	sarq	$5, %rcx
	salq	$12, %rcx
	addq	%r12, %rcx
	movq	%rcx, 16(%rdx)
	movl	server_fd(%rip), %ecx
	movb	$13, (%rax)
	movl	%ecx, 4(%rax)
	movq	.LC22(%rip), %rcx
	movq	%rdx, 32(%rax)
	movq	%rcx, 24(%rax)
	vmovdqu	%xmm0, 8(%rax)
	jmp	.L48
.L53:
	movl	%r15d, %eax
	notl	%eax
	shrl	$31, %eax
	cmpl	$-115, %r15d
	sete	%dl
	orb	%al, %dl
	jne	.L187
	cmpl	$-11, %r15d
	jne	.L174
.L187:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movw	$0, 14(%r14)
	movl	(%rax), %eax
	jne	.L274
.L138:
	movl	68+ring(%rip), %edx
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L174
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	xorl	%r8d, %r8d
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%r8, 40(%rax)
	movw	$0, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	movb	$3, 8(%r14)
	movl	4(%r14), %edi
	movzwl	14(%r14), %esi
	movzwl	10(%r14), %ecx
	movq	%rsi, %rdx
	addq	16(%r14), %rsi
.L211:
	subl	%edx, %ecx
	xorl	%edx, %edx
	movb	$26, (%rax)
	movl	%edi, 4(%rax)
	movq	%rdx, 8(%rax)
	movq	%rsi, 16(%rax)
	movl	%ecx, 24(%rax)
	movl	$16384, 28(%rax)
	movq	%r14, 32(%rax)
	jmp	.L48
.L52:
	testl	%r15d, %r15d
	jle	.L119
	addw	14(%r14), %r15w
	movw	%r15w, 14(%r14)
	cmpw	10(%r14), %r15w
	jb	.L278
	cmpl	$0, (%r14)
	js	.L181
.L280:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L294
.L155:
	movl	68+ring(%rip), %edx
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L174
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%edi, %edi
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	xorl	%esi, %esi
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%rsi, 40(%rax)
	movw	$0, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	movq	16(%r14), %rdx
	movl	4(%r14), %ecx
	movb	$4, 8(%r14)
	movb	$27, (%rax)
	movl	%ecx, 4(%rax)
	movq	%rdi, 8(%rax)
	movq	%rdx, 16(%rax)
	movq	$4096, 24(%rax)
	movq	%r14, 32(%rax)
	jmp	.L48
.L54:
	testl	%r15d, %r15d
	jle	.L174
	movw	%r15w, 10(%r14)
	movw	$0, 14(%r14)
	cmpl	$3, %r15d
	jle	.L73
	movq	16(%r14), %rax
	cmpb	$80, (%rax)
	jne	.L73
	cmpb	$79, 1(%rax)
	jne	.L73
	movq	conn_pool(%rip), %r8
	testq	%r8, %r8
	je	.L74
	movq	%r8, %rdi
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$-1, (%r8)
	movq	24(%r8), %rax
	subq	%rbx, %rdi
	vmovdqu	%xmm0, 8(%r8)
	movslq	%r15d, %rdx
	sarq	$5, %rdi
	movq	%r8, (%rsp)
	salq	$12, %rdi
	movq	%rax, conn_pool(%rip)
	addq	%r12, %rdi
	movq	%rdi, 16(%r8)
	movq	16(%r14), %rsi
	call	*memcpy@GOTPCREL(%rip)
	movq	(%rsp), %r8
	movw	%r15w, 10(%r8)
	leaq	8+backends(%rip), %r15
	movw	$0, 14(%r8)
	movl	$-1, (%r8)
	movl	8+backends(%rip), %edx
	movl	24+backends(%rip), %eax
	movq	%r8, (%rsp)
	cmpl	%eax, %edx
	setg	%al
	movb	%al, 9(%r8)
	movzbl	%al, %eax
	salq	$4, %rax
	lock incl	(%r15,%rax)
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$1, %edi
	call	*socket@GOTPCREL(%rip)
	movq	(%rsp), %r8
	movl	%eax, 4(%r8)
	testl	%eax, %eax
	js	.L295
	xorl	%eax, %eax
	leaq	50(%rsp), %rdi
	movl	$27, %ecx
	movl	$107, %edx
	rep stosl
	movw	$1, 48(%rsp)
	leaq	backends(%rip), %rcx
	leaq	50(%rsp), %rdi
	movq	%r8, (%rsp)
	movzbl	9(%r8), %eax
	salq	$4, %rax
	movq	(%rcx,%rax), %rsi
	call	*strncpy@GOTPCREL(%rip)
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movq	(%rsp), %r8
	movl	(%rax), %eax
	jne	.L296
.L82:
	movl	68+ring(%rip), %edx
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L83
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%edi, %edi
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	xorl	%esi, %esi
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	xorl	%ecx, %ecx
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%rsi, 40(%rax)
	movw	$0, 2(%rax)
	movl	%ecx, 28(%rax)
	movl	4(%r8), %edx
	vmovdqu	%xmm0, 48(%rax)
	movb	$2, 8(%r8)
	movb	$16, (%rax)
	movl	%edx, 4(%rax)
	leaq	48(%rsp), %rdx
	movq	$110, 8(%rax)
	movq	%rdx, 16(%rax)
	movl	%edi, 24(%rax)
	movq	%r8, 32(%rax)
	movq	16(%r14), %rax
.L74:
	vmovdqa	.LC25(%rip), %ymm5
	vmovdqa	.LC26(%rip), %ymm6
	vmovdqu	%ymm5, (%rax)
	vmovdqu	%ymm6, 30(%rax)
	movq	0(%r13), %rax
	movl	$62, 12(%r14)
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L297
.L88:
	movl	68+ring(%rip), %edx
	movl	(%r14), %edi
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L89
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	xorl	%r15d, %r15d
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%r15, 40(%rax)
	movw	$0, 2(%rax)
	vmovdqu	%xmm0, 48(%rax)
	movzwl	14(%r14), %esi
	movzwl	12(%r14), %ecx
	movb	$5, 8(%r14)
	movq	%rsi, %rdx
	addq	16(%r14), %rsi
	movb	$26, (%rax)
	subl	%edx, %ecx
	xorl	%edx, %edx
	movl	%edi, 4(%rax)
	movq	%rdx, 8(%rax)
	movq	%rsi, 16(%rax)
	movl	%ecx, 24(%rax)
	movl	$16384, 28(%rax)
	movq	%r14, 32(%rax)
	vzeroupper
	jmp	.L48
.L73:
	leaq	8+backends(%rip), %r15
	movl	8+backends(%rip), %edx
	movl	24+backends(%rip), %eax
	cmpl	%eax, %edx
	setg	%al
	movb	%al, 9(%r14)
	movzbl	%al, %eax
	salq	$4, %rax
	lock incl	(%r15,%rax)
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$1, %edi
	call	*socket@GOTPCREL(%rip)
	movl	%eax, 4(%r14)
	testl	%eax, %eax
	js	.L298
	xorl	%eax, %eax
	leaq	50(%rsp), %rdi
	movl	$27, %ecx
	movl	$107, %edx
	rep stosl
	movw	$1, 48(%rsp)
	leaq	backends(%rip), %rcx
	leaq	50(%rsp), %rdi
	movzbl	9(%r14), %eax
	salq	$4, %rax
	movq	(%rcx,%rax), %rsi
	call	*strncpy@GOTPCREL(%rip)
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	jne	.L299
.L100:
	movl	68+ring(%rip), %edx
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	92+ring(%rip), %ecx
	jnb	.L101
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r11d, %r11d
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	%r10, 40(%rax)
	movw	$0, 2(%rax)
	movl	%r9d, 28(%rax)
	movl	4(%r14), %edx
	vmovdqu	%xmm0, 48(%rax)
	movb	$2, 8(%r14)
	movl	%edx, 4(%rax)
	leaq	48(%rsp), %rdx
	movb	$16, (%rax)
	movq	$110, 8(%rax)
	movq	%rdx, 16(%rax)
	movl	%r11d, 24(%rax)
	movq	%r14, 32(%rax)
	jmp	.L48
.L287:
	movq	%rax, 24(%rsp)
	jmp	.L44
.L119:
	cmpl	$-11, %r15d
	jne	.L174
.L278:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %eax
	je	.L138
.L274:
	jmp	.L138
.L298:
	movl	(%r14), %edi
	testl	%edi, %edi
	jg	.L300
.L95:
	movzbl	9(%r14), %eax
	cmpb	$1, %al
	ja	.L183
	salq	$4, %rax
	addq	%r15, %rax
	lock decl	(%rax)
	jmp	.L183
.L59:
	testl	%edi, %edi
	jg	.L301
.L61:
	movl	4(%r14), %edi
	testl	%edi, %edi
	jle	.L62
	call	*close@GOTPCREL(%rip)
	movl	$-1, 4(%r14)
.L62:
	movzbl	9(%r14), %eax
	cmpb	$1, %al
	jbe	.L302
.L63:
	movq	conn_pool(%rip), %rax
	movq	%r14, conn_pool(%rip)
	movq	%rax, 24(%r14)
	jmp	.L60
.L292:
	jmp	.L58
.L291:
	salq	$4, %rax
	leaq	8+backends(%rip), %rdx
	addq	%rdx, %rax
	lock decl	(%rax)
	jmp	.L183
.L163:
	cmpl	$-11, %r15d
	jne	.L174
	jmp	.L282
.L290:
	movq	0(%r13), %rax
	testb	$2, 192+ring(%rip)
	movw	%r15w, 12(%r14)
	movw	$0, 14(%r14)
	movl	(%rax), %eax
	je	.L176
.L276:
	jmp	.L176
.L101:
	movl	(%r14), %edi
	testl	%edi, %edi
	jg	.L303
.L102:
	movl	4(%r14), %edi
	testl	%edi, %edi
	jle	.L103
	call	*close@GOTPCREL(%rip)
	movl	$-1, 4(%r14)
.L103:
	movzbl	9(%r14), %eax
	cmpb	$1, %al
	ja	.L183
	salq	$4, %rax
	addq	%rax, %r15
	lock decl	(%r15)
	jmp	.L183
.L299:
	jmp	.L100
.L294:
	jmp	.L155
.L300:
	call	*close@GOTPCREL(%rip)
	movl	4(%r14), %edi
	movl	$-1, (%r14)
	testl	%edi, %edi
	jle	.L95
	call	*close@GOTPCREL(%rip)
	movl	$-1, 4(%r14)
	jmp	.L95
.L293:
	jmp	.L65
.L303:
	call	*close@GOTPCREL(%rip)
	movl	$-1, (%r14)
	jmp	.L102
.L302:
	salq	$4, %rax
	leaq	8+backends(%rip), %rdx
	addq	%rdx, %rax
	lock decl	(%rax)
	jmp	.L63
.L289:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L89:
	testl	%edi, %edi
	jg	.L304
	vzeroupper
	jmp	.L181
.L297:
	jmp	.L88
.L304:
	vzeroupper
	call	*close@GOTPCREL(%rip)
	movl	$-1, (%r14)
	jmp	.L181
.L301:
	call	*close@GOTPCREL(%rip)
	movl	$-1, (%r14)
	jmp	.L61
.L83:
	movl	(%r8), %edi
	testl	%edi, %edi
	jg	.L305
.L84:
	movl	4(%r8), %edi
	testl	%edi, %edi
	jg	.L306
.L85:
	movzbl	9(%r8), %eax
	cmpb	$1, %al
	jbe	.L307
.L86:
	movq	conn_pool(%rip), %rax
	movq	%r8, conn_pool(%rip)
	movq	%rax, 24(%r8)
	movq	16(%r14), %rax
	jmp	.L74
.L296:
	jmp	.L82
.L295:
	movl	(%r8), %edi
	testl	%edi, %edi
	jle	.L85
	call	*close@GOTPCREL(%rip)
	movq	(%rsp), %r8
	movl	4(%r8), %edi
	movl	$-1, (%r8)
	testl	%edi, %edi
	jle	.L85
.L235:
	call	*close@GOTPCREL(%rip)
	movq	(%rsp), %r8
	movl	$-1, 4(%r8)
	jmp	.L85
.L307:
	salq	$4, %rax
	addq	%r15, %rax
	lock decl	(%rax)
	jmp	.L86
.L306:
	movq	%r8, (%rsp)
	jmp	.L235
.L305:
	movq	%r8, (%rsp)
	call	*close@GOTPCREL(%rip)
	movq	(%rsp), %r8
	movl	$-1, (%r8)
	jmp	.L84
.L284:
	jmp	.L25
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB200:
.L25:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	leaq	.LC12(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	leaq	.LC13(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	$512, %edi
	call	*io_uring_queue_init@GOTPCREL(%rip)
	testl	%eax, %eax
	jns	.L28
	leaq	.LC14(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L28:
	leaq	.LC15(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	jmp	.L26
	.cfi_endproc
.LFE200:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE34:
	.section	.text.startup
.LHOTE34:
	.local	buffers
	.comm	buffers,8388608,32
	.local	connections
	.comm	connections,65536,32
	.local	conn_pool
	.comm	conn_pool,8,8
	.section	.rodata.str1.1
.LC35:
	.string	"sockets/one.sock"
.LC36:
	.string	"sockets/two.sock"
	.section	.data.rel.local,"aw"
	.align 32
	.type	backends, @object
	.size	backends, 32
backends:
	.quad	.LC35
	.long	0
	.zero	4
	.quad	.LC36
	.long	0
	.zero	4
	.data
	.align 4
	.type	running, @object
	.size	running, 4
running:
	.long	1
	.local	server_fd
	.comm	server_fd,4,4
	.local	ring
	.comm	ring,216,32
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC21:
	.long	-1
	.long	-1
	.align 8
.LC22:
	.long	0
	.long	2048
	.section	.rodata.cst32
	.align 32
.LC25:
	.quad	3543824036068086856
	.quad	957946345412375072
	.quad	8389754706581209866
	.quad	4208741839360314413
	.align 32
.LC26:
	.quad	8017262813407885928
	.quad	7957695015191670382
	.quad	7002376576426516538
	.quad	724246167729629548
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
