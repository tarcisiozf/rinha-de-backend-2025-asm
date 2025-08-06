	.file	"main.s"
	.text
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.text
.LHOTB0:
	.p2align 4
	.type	send_static_string_content, @function
send_static_string_content:
.LFB194:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movl	%esi, %r13d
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	request_pool(%rip), %rdi
	call	*objpool_get@GOTPCREL(%rip)
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	*strlen@GOTPCREL(%rip)
	movl	$1, 4(%rbx)
	movq	request_payload_pool(%rip), %rdi
	movl	%r13d, 8(%rbx)
	movq	%rax, %r12
	call	*objpool_get@GOTPCREL(%rip)
	movq	%r12, 24(%rbx)
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%rax, 16(%rbx)
	movq	%rax, %rdi
	call	*memcpy@GOTPCREL(%rip)
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	jne	.L7
.L3:
	movl	68+ring(%rip), %edx
	movl	%edx, %eax
	subl	%ecx, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L4
	movl	88+ring(%rip), %eax
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	ring(%rip), %rdi
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	xorl	%edx, %edx
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	$0, 40(%rax)
	movw	%dx, 2(%rax)
	movl	$0, 28(%rax)
	movl	8(%rbx), %ecx
	movl	4(%rbx), %edx
	vmovdqu	%xmm0, 48(%rax)
	movl	$2, (%rbx)
	movl	%ecx, 4(%rax)
	leaq	16(%rbx), %rcx
	movb	$2, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 16(%rax)
	movl	%edx, 24(%rax)
	movq	%rbx, 32(%rax)
	addq	$8, %rsp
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
	jmp	*io_uring_submit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L7:
	.cfi_restore_state
	jmp	.L3
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	send_static_string_content.cold, @function
send_static_string_content.cold:
.LFSB194:
.L4:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movl	$2, (%rbx)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE194:
	.text
	.size	send_static_string_content, .-send_static_string_content
	.section	.text.unlikely
	.size	send_static_string_content.cold, .-send_static_string_content.cold
.LCOLDE0:
	.text
.LHOTE0:
	.section	.text.unlikely
	.globl	fatal_error
	.type	fatal_error, @function
fatal_error:
.LFB189:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	pushq	%rax
	.cfi_def_cfa_offset 16
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE189:
	.size	fatal_error, .-fatal_error
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"socket()"
.LC2:
	.string	"setsockopt(SO_REUSEADDR)"
.LC3:
	.string	"bind()"
.LC4:
	.string	"listen()"
	.section	.text.unlikely
.LCOLDB5:
	.text
.LHOTB5:
	.p2align 4
	.globl	setup_listening_socket
	.type	setup_listening_socket, @function
setup_listening_socket:
.LFB190:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	movl	%edi, %ebp
	movl	$1, %esi
	movl	$2, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$56, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	call	*socket@GOTPCREL(%rip)
	cmpl	$-1, %eax
	je	.L16
	leaq	12(%rsp), %rcx
	movl	$4, %r8d
	movl	$2, %edx
	movl	$1, %esi
	movl	%eax, %edi
	movl	$1, 12(%rsp)
	movl	%eax, %ebx
	call	*setsockopt@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L17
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
	js	.L18
	movl	$10, %esi
	movl	%ebx, %edi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L19
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L21:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	setup_listening_socket.cold, @function
setup_listening_socket.cold:
.LFSB190:
.L19:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC4(%rip), %rdi
	call	fatal_error
.L18:
	leaq	.LC3(%rip), %rdi
	call	fatal_error
.L17:
	leaq	.LC2(%rip), %rdi
	call	fatal_error
.L16:
	leaq	.LC1(%rip), %rdi
	call	fatal_error
	.cfi_endproc
.LFE190:
	.text
	.size	setup_listening_socket, .-setup_listening_socket
	.section	.text.unlikely
	.size	setup_listening_socket.cold, .-setup_listening_socket.cold
.LCOLDE5:
	.text
.LHOTE5:
	.section	.text.unlikely
.LCOLDB6:
	.text
.LHOTB6:
	.p2align 4
	.globl	add_accept_request
	.type	add_accept_request, @function
add_accept_request:
.LFB191:
	.cfi_startproc
	endbr64
	movq	ring(%rip), %rax
	vmovq	%rdx, %xmm2
	testb	$2, 192+ring(%rip)
	vpinsrq	$1, %rsi, %xmm2, %xmm0
	movl	(%rax), %ecx
	jne	.L31
.L24:
	movl	68+ring(%rip), %eax
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpl	92+ring(%rip), %edx
	jnb	.L25
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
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
	addq	56+ring(%rip), %rbx
	movl	$13, (%rbx)
	movl	%edi, 4(%rbx)
	movq	$0, 40(%rbx)
	movq	$0, 24(%rbx)
	movq	request_pool(%rip), %rdi
	vmovdqu	%xmm1, 48(%rbx)
	vmovdqu	%xmm0, 8(%rbx)
	call	*objpool_get@GOTPCREL(%rip)
	leaq	ring(%rip), %rdi
	movq	$0, 16(%rax)
	movl	$0, (%rax)
	movq	%rax, 32(%rbx)
	call	*io_uring_submit@GOTPCREL(%rip)
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	.cfi_restore 3
	jmp	.L24
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_accept_request.cold, @function
add_accept_request.cold:
.LFSB191:
.L25:
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE191:
	.text
	.size	add_accept_request, .-add_accept_request
	.section	.text.unlikely
	.size	add_accept_request.cold, .-add_accept_request.cold
.LCOLDE6:
	.text
.LHOTE6:
	.section	.text.unlikely
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.globl	add_read_request
	.type	add_read_request, @function
add_read_request:
.LFB192:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	.cfi_offset 13, -24
	movl	%edi, %r13d
	pushq	%r12
	pushq	%rbx
	subq	$8, %rsp
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	jne	.L39
.L34:
	movl	68+ring(%rip), %eax
	movq	request_pool(%rip), %rdi
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpl	92+ring(%rip), %edx
	jnb	.L35
	movl	88+ring(%rip), %ebx
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	shrx	%esi, 192+ring(%rip), %edx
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
	vmovdqu	%xmm0, 48(%rbx)
	call	*objpool_get@GOTPCREL(%rip)
	movq	request_payload_pool(%rip), %rdi
	movq	%rax, %r12
	call	*objpool_get@GOTPCREL(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	movl	%r13d, 8(%r12)
	leaq	ring(%rip), %rdi
	movq	%rax, 16(%r12)
	movq	$512, 24(%r12)
	movl	$1, (%r12)
	vmovdqu	%ymm0, (%rax)
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	%ymm0, 64(%rax)
	vmovdqu	%ymm0, 96(%rax)
	vmovdqu	%ymm0, 128(%rax)
	vmovdqu	%ymm0, 160(%rax)
	vmovdqu	%ymm0, 192(%rax)
	vmovdqu	%ymm0, 224(%rax)
	vmovdqu	%ymm0, 256(%rax)
	vmovdqu	%ymm0, 288(%rax)
	vmovdqu	%ymm0, 320(%rax)
	vmovdqu	%ymm0, 352(%rax)
	vmovdqu	%ymm0, 384(%rax)
	vmovdqu	%ymm0, 416(%rax)
	vmovdqu	%ymm0, 448(%rax)
	vmovdqu	%ymm0, 480(%rax)
	leaq	16(%r12), %rax
	movl	%r13d, 4(%rbx)
	movq	%rax, 16(%rbx)
	movq	%r12, 32(%rbx)
	movb	$1, (%rbx)
	movq	$0, 8(%rbx)
	movl	$1, 24(%rbx)
	vzeroupper
	call	*io_uring_submit@GOTPCREL(%rip)
	addq	$8, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L39:
	.cfi_restore_state
	jmp	.L34
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_read_request.cold, @function
add_read_request.cold:
.LFSB192:
.L35:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -40
	.cfi_offset 6, -16
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	call	*objpool_get@GOTPCREL(%rip)
	movq	request_payload_pool(%rip), %rdi
	movq	%rax, %rbx
	call	*objpool_get@GOTPCREL(%rip)
	movq	$512, 24(%rbx)
	movl	$512, %edx
	xorl	%esi, %esi
	movq	%rax, 16(%rbx)
	movq	%rax, %rdi
	movl	$1, (%rbx)
	movl	%r13d, 8(%rbx)
	call	*memset@GOTPCREL(%rip)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE192:
	.text
	.size	add_read_request, .-add_read_request
	.section	.text.unlikely
	.size	add_read_request.cold, .-add_read_request.cold
.LCOLDE7:
	.text
.LHOTE7:
	.section	.text.unlikely
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.globl	add_write_request
	.type	add_write_request, @function
add_write_request:
.LFB193:
	.cfi_startproc
	endbr64
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	jne	.L49
.L42:
	movl	68+ring(%rip), %edx
	movl	%edx, %eax
	subl	%ecx, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L43
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$10, %esi
	vpxor	%xmm0, %xmm0, %xmm0
	movl	88+ring(%rip), %eax
	shrx	%esi, 192+ring(%rip), %ecx
	andl	$1, %ecx
	andl	%edx, %eax
	incl	%edx
	shlx	%ecx, %eax, %eax
	salq	$6, %rax
	movl	%edx, 68+ring(%rip)
	xorl	%edx, %edx
	addq	56+ring(%rip), %rax
	movb	$0, 1(%rax)
	movq	$0, 40(%rax)
	movw	%dx, 2(%rax)
	movl	$0, 28(%rax)
	movl	8(%rdi), %ecx
	movl	4(%rdi), %edx
	vmovdqu	%xmm0, 48(%rax)
	movl	$2, (%rdi)
	movl	%ecx, 4(%rax)
	leaq	16(%rdi), %rcx
	movq	%rdi, 32(%rax)
	leaq	ring(%rip), %rdi
	movb	$2, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 16(%rax)
	movl	%edx, 24(%rax)
	call	*io_uring_submit@GOTPCREL(%rip)
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L49:
	jmp	.L42
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_write_request.cold, @function
add_write_request.cold:
.LFSB193:
.L43:
	movl	$2, (%rdi)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE193:
	.text
	.size	add_write_request, .-add_write_request
	.section	.text.unlikely
	.size	add_write_request.cold, .-add_write_request.cold
.LCOLDE8:
	.text
.LHOTE8:
	.section	.rodata.str1.1
.LC9:
	.string	"%4d-%2d-%2dT%2d:%2d:%2d.%3dZ"
	.text
	.p2align 4
	.globl	parse_iso8601_utc
	.type	parse_iso8601_utc, @function
parse_iso8601_utc:
.LFB197:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	.LC9(%rip), %rsi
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
	vmovq	.LC10(%rip), %xmm1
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
	jne	.L53
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r10
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L53:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE197:
	.size	parse_iso8601_utc, .-parse_iso8601_utc
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC13:
	.string	"Failed to query storage for summary."
	.align 8
.LC14:
	.string	"Failed to query AUX storage for summary: %s.\n"
	.align 8
.LC15:
	.string	"Failed to open storage file for reading"
	.section	.rodata.str1.1
.LC16:
	.string	"in queue: %lu\n"
	.text
	.p2align 4
	.globl	handle_get_summary
	.type	handle_get_summary, @function
handle_get_summary:
.LFB198:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdx, %rcx
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	movq	%rsi, %rdx
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movl	%edi, %ebp
	leaq	storage_file(%rip), %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	subq	$824, %rsp
	.cfi_def_cfa_offset 864
	movq	%fs:40, %rax
	movq	%rax, 808(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r13
	movq	$0, (%rsp)
	movq	%r13, %rsi
	movq	$0x000000000, 8(%rsp)
	movq	$0, 16(%rsp)
	movq	$0x000000000, 24(%rsp)
	call	*storage_query@GOTPCREL(%rip)
	testb	%al, %al
	je	.L60
.L55:
	movq	%rbx, %rdx
	leaq	aux_file(%rip), %rbx
	movq	%r12, %rcx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	*storage_query@GOTPCREL(%rip)
	testb	%al, %al
	je	.L61
	vxorps	%xmm0, %xmm0, %xmm0
	vmovsd	amount(%rip), %xmm2
	movq	pending(%rip), %rax
	leaq	.LC16(%rip), %rdi
	vcvtsi2sdq	(%rsp), %xmm0, %xmm1
	leaq	32(%rsp), %rbx
	vcvtsi2sdq	16(%rsp), %xmm0, %xmm0
	movq	16(%rax), %rsi
	xorl	%eax, %eax
	leaq	288(%rsp), %r12
	vmulsd	%xmm2, %xmm1, %xmm1
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm1, 8(%rsp)
	vmovsd	%xmm0, 24(%rsp)
	call	*printf@GOTPCREL(%rip)
	vmovsd	24(%rsp), %xmm1
	movq	16(%rsp), %r8
	movl	$256, %esi
	vmovsd	8(%rsp), %xmm0
	movq	(%rsp), %rcx
	movq	%rbx, %rdi
	movl	$2, %eax
	movq	summary_json(%rip), %rdx
	call	*snprintf@GOTPCREL(%rip)
	movq	%rbx, %rdi
	call	*strlen@GOTPCREL(%rip)
	movq	http_200_json_content(%rip), %rdx
	movl	$512, %esi
	movq	%r12, %rdi
	movq	%rax, %rcx
	movq	%rbx, %r8
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movl	%ebp, %esi
	movq	%r12, %rdi
	call	send_static_string_content
	movq	808(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L62
	addq	$824, %rsp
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
.L60:
	.cfi_restore_state
	leaq	.LC13(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	jmp	.L55
.L62:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L61:
	movq	%rbx, %rsi
	leaq	.LC14(%rip), %rdi
	call	*printf@GOTPCREL(%rip)
	leaq	.LC15(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE198:
	.size	handle_get_summary, .-handle_get_summary
	.section	.rodata.str1.8
	.align 8
.LC17:
	.string	"Failed to start request for default processor.\n"
	.align 8
.LC18:
	.string	"Failed to start request for fallback processor.\n"
	.text
	.p2align 4
	.globl	foo
	.type	foo, @function
foo:
.LFB199:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	payload(%rip), %rsi
	movl	$128, %edx
	leaq	default_req(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	vmovsd	amount(%rip), %xmm0
	call	*build_payment_payload@GOTPCREL(%rip)
	movq	payment_processor_default(%rip), %rdi
	movq	%rbp, %rsi
	call	*request_start@GOTPCREL(%rip)
	testb	%al, %al
	je	.L64
	movq	payment_processor_default(%rip), %rdi
	movq	%rbp, %rsi
	call	*request_complete@GOTPCREL(%rip)
	testb	%al, %al
	je	.L66
	movl	$1, %edx
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L64:
	movq	stderr(%rip), %rcx
	movl	$47, %edx
	movl	$1, %esi
	leaq	.LC17(%rip), %rdi
	call	*fwrite@GOTPCREL(%rip)
.L66:
	leaq	fallback_req(%rip), %rbp
	movq	payment_processor_fallback(%rip), %rdi
	movq	%rbp, %rsi
	call	*request_start@GOTPCREL(%rip)
	testb	%al, %al
	je	.L67
	movq	payment_processor_fallback(%rip), %rdi
	movq	%rbp, %rsi
	call	*request_complete@GOTPCREL(%rip)
	movl	$2, %edx
	testb	%al, %al
	je	.L68
.L65:
	movq	40(%rbx), %rsi
	movq	storage(%rip), %rdi
	call	*storage_add_entry@GOTPCREL(%rip)
	movq	payment_req_pool(%rip), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*objpool_release@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L67:
	.cfi_restore_state
	movq	stderr(%rip), %rcx
	movl	$48, %edx
	movl	$1, %esi
	leaq	.LC18(%rip), %rdi
	call	*fwrite@GOTPCREL(%rip)
.L68:
	movq	pending(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*stack_push@GOTPCREL(%rip)
	.cfi_endproc
.LFE199:
	.size	foo, .-foo
	.p2align 4
	.globl	handle_payment
	.type	handle_payment, @function
handle_payment:
.LFB200:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	payment_req_pool(%rip), %rdi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r12
	.cfi_offset 12, -24
	movq	%rsi, %r12
	pushq	%rbx
	.cfi_offset 3, -32
	call	*objpool_get@GOTPCREL(%rip)
	vmovdqu	16(%r12), %ymm1
	xorl	%edi, %edi
	movq	%rax, %rbx
	vmovdqu	%ymm1, (%rax)
	movl	48(%r12), %eax
	movb	$0, 36(%rbx)
	movl	%eax, 32(%rbx)
	vzeroupper
	call	*time@GOTPCREL(%rip)
	vxorpd	%xmm0, %xmm0, %xmm0
	vcomisd	amount(%rip), %xmm0
	movq	%rax, 40(%rbx)
	je	.L77
.L73:
	movq	%rbx, %rsi
	popq	%rbx
	movq	pending(%rip), %rdi
	popq	%r12
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	jmp	*stack_push@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L77:
	.cfi_restore_state
	leaq	63(%r12), %rdi
	xorl	%esi, %esi
	call	*strtod@GOTPCREL(%rip)
	vmovsd	%xmm0, amount(%rip)
	jmp	.L73
	.cfi_endproc
.LFE200:
	.size	handle_payment, .-handle_payment
	.section	.rodata.str1.1
.LC19:
	.string	"GET"
.LC20:
	.string	"from="
.LC21:
	.string	"to="
.LC22:
	.string	"correlationId"
	.text
	.p2align 4
	.globl	handle_http_method
	.type	handle_http_method, @function
handle_http_method:
.LFB201:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movl	%edx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	cmpw	$17735, (%rdi)
	je	.L94
.L79:
	cmpl	$1414745936, (%rbx)
	jne	.L84
	movq	http_empty_200_content(%rip), %rdi
	movl	%ebp, %esi
	call	send_static_string_content
	movq	%r13, %rsi
	movl	$13, %ecx
	leaq	.LC22(%rip), %rdx
	movq	%rbx, %rdi
	call	*memmem@GOTPCREL(%rip)
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L92
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	%ebp, %edi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	handle_payment
	.p2align 4,,10
	.p2align 3
.L84:
	.cfi_restore_state
	movq	unimplemented_content(%rip), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	%ebp, %esi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	send_static_string_content
	.p2align 4,,10
	.p2align 3
.L94:
	.cfi_restore_state
	cmpb	$84, 2(%rdi)
	jne	.L79
	movl	$5, %ecx
	leaq	.LC20(%rip), %rdx
	xorl	%r12d, %r12d
	call	*memmem@GOTPCREL(%rip)
	movq	%rax, %rdi
	testq	%rax, %rax
	je	.L82
	addq	$5, %rdi
	call	parse_iso8601_utc
	movq	%rax, %r12
.L82:
	leaq	.LC21(%rip), %rdx
	movl	$3, %ecx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	*memmem@GOTPCREL(%rip)
	xorl	%edx, %edx
	testq	%rax, %rax
	je	.L83
	leaq	3(%rax), %rdi
	call	parse_iso8601_utc
	movq	%rax, %rdx
.L83:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	%ebp, %edi
	movq	%r12, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	handle_get_summary
	.p2align 4,,10
	.p2align 3
.L92:
	.cfi_restore_state
	addq	$8, %rsp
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
	.cfi_endproc
.LFE201:
	.size	handle_http_method, .-handle_http_method
	.p2align 4
	.globl	release_request
	.type	release_request, @function
release_request:
.LFB202:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	je	.L101
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	16(%rdi), %rsi
	testq	%rsi, %rsi
	je	.L97
	movq	request_payload_pool(%rip), %rdi
	call	*objpool_release@GOTPCREL(%rip)
.L97:
	movq	request_pool(%rip), %rdi
	movq	%rbx, %rsi
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	jmp	*objpool_release@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L101:
	ret
	.cfi_endproc
.LFE202:
	.size	release_request, .-release_request
	.section	.rodata.str1.8
	.align 8
.LC24:
	.string	"Async request failed: %s for event: %d\n"
	.section	.rodata.str1.1
.LC25:
	.string	"Unknown event type: %d\n"
	.text
	.p2align 4
	.globl	server_loop
	.type	server_loop, @function
server_loop:
.LFB203:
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
	leaq	ring(%rip), %rbx
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movl	%edi, 12(%rsp)
	leaq	20(%rsp), %r15
	leaq	48(%rsp), %r14
	movq	%r15, %rdx
	leaq	32(%rsp), %r12
	leaq	24(%rsp), %rbp
	movq	%r14, %rsi
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movl	$16, 20(%rsp)
	call	add_accept_request
	vmovdqa	.LC23(%rip), %xmm0
	vmovdqa	%xmm0, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L106:
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	*io_uring_wait_cqe_timeout@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L139
	movq	24(%rsp), %rax
	movq	(%rax), %r13
	movl	8(%rax), %edi
	movl	0(%r13), %edx
	testl	%edi, %edi
	js	.L140
	cmpl	$1, %edx
	je	.L141
	cmpl	$2, %edx
	je	.L114
	testl	%edx, %edx
	jne	.L115
	movl	12(%rsp), %edi
	movq	%r14, %rsi
	movq	%r15, %rdx
	call	add_accept_request
	movq	24(%rsp), %rax
	movl	8(%rax), %edi
	call	add_read_request
	movq	16(%r13), %rsi
	testq	%rsi, %rsi
	je	.L119
.L138:
	movq	request_payload_pool(%rip), %rdi
	call	*objpool_release@GOTPCREL(%rip)
.L119:
	movq	request_pool(%rip), %rdi
	movq	%r13, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	movq	24(%rsp), %rax
.L117:
	testq	%rax, %rax
	je	.L106
.L112:
	movq	104+ring(%rip), %rdx
	movl	(%rdx), %eax
	incl	%eax
	movl	%eax, (%rdx)
	jmp	.L106
	.p2align 4,,10
	.p2align 3
.L139:
	movq	pending(%rip), %rdi
	cmpq	$0, 16(%rdi)
	je	.L106
	call	*stack_pop@GOTPCREL(%rip)
	jmp	.L106
	.p2align 4,,10
	.p2align 3
.L115:
	movq	stderr(%rip), %rdi
	leaq	.LC25(%rip), %rsi
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
	movq	16(%r13), %rsi
	testq	%rsi, %rsi
	jne	.L138
	jmp	.L119
	.p2align 4,,10
	.p2align 3
.L114:
	movl	8(%r13), %edi
	call	*close@GOTPCREL(%rip)
	movq	16(%r13), %rsi
	testq	%rsi, %rsi
	jne	.L138
	jmp	.L119
	.p2align 4,,10
	.p2align 3
.L141:
	testl	%edi, %edi
	je	.L112
	movl	8(%r13), %edx
	movq	24(%r13), %rsi
	movq	16(%r13), %rdi
	call	handle_http_method
	movq	%r13, %rdi
	call	release_request
	movq	24(%rsp), %rax
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L140:
	negl	%edi
	movl	%edx, 12(%rsp)
	call	*strerror@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	movl	12(%rsp), %ecx
	leaq	.LC24(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE203:
	.size	server_loop, .-server_loop
	.section	.rodata.str1.1
.LC26:
	.string	"Memory usage: %ld KB\n"
	.text
	.p2align 4
	.globl	print_memory_usage
	.type	print_memory_usage, @function
print_memory_usage:
.LFB204:
	.cfi_startproc
	endbr64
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
	leaq	.LC26(%rip), %rdi
	call	*printf@GOTPCREL(%rip)
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L146
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L146:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE204:
	.size	print_memory_usage, .-print_memory_usage
	.section	.rodata.str1.1
.LC27:
	.string	"^C pressed. Shutting down."
	.text
	.p2align 4
	.globl	sigint_handler
	.type	sigint_handler, @function
sigint_handler:
.LFB205:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	leaq	.LC27(%rip), %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	*puts@GOTPCREL(%rip)
	xorl	%eax, %eax
	call	print_memory_usage
	leaq	ring(%rip), %rdi
	call	*io_uring_queue_exit@GOTPCREL(%rip)
	xorl	%edi, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE205:
	.size	sigint_handler, .-sigint_handler
	.section	.rodata.str1.1
.LC28:
	.string	"APP_2"
.LC29:
	.string	"APP_1"
.LC30:
	.string	"8002"
.LC31:
	.string	"localhost"
.LC32:
	.string	"8001"
.LC33:
	.string	"sockets/one.sock"
.LC34:
	.string	"sockets/two.sock"
.LC35:
	.string	"v3"
.LC36:
	.string	"APP_ID"
	.section	.rodata.str1.8
	.align 8
.LC37:
	.string	"APP_ID environment variable is not set.\n"
	.section	.rodata.str1.1
.LC38:
	.string	"sched_setaffinity"
.LC39:
	.string	"data/%s.bin"
.LC40:
	.string	"HOST_DEFAULT"
.LC41:
	.string	"PORT_DEFAULT"
.LC42:
	.string	"HOST_FALLBACK"
.LC43:
	.string	"PORT_FALLBACK"
	.section	.rodata.str1.8
	.align 8
.LC44:
	.string	"Using default processor: %s:%s\n"
	.align 8
.LC45:
	.string	"Using fallback processor: %s:%s\n"
	.section	.rodata.str1.1
.LC46:
	.string	"APP_PORT"
.LC47:
	.string	"socket"
.LC48:
	.string	"bind"
.LC49:
	.string	"listen"
.LC50:
	.string	"chmod"
.LC51:
	.string	"io_uring_queue_init"
	.section	.text.unlikely
.LCOLDB52:
	.section	.text.startup,"ax",@progbits
.LHOTB52:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB207:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC35(%rip), %rdi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$264, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, 248(%rsp)
	xorl	%eax, %eax
	call	*puts@GOTPCREL(%rip)
	leaq	.LC36(%rip), %rdi
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L175
	leaq	.LC29(%rip), %r13
	movq	%rax, %rdi
	movq	%rax, %rbx
	movq	%r13, %rsi
	call	*strcmp@GOTPCREL(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	112(%rsp), %rdx
	movl	$128, %esi
	testl	%eax, %eax
	movl	%eax, %r12d
	leaq	.LC28(%rip), %rax
	vmovdqu	%ymm0, 184(%rsp)
	cmove	%rax, %r13
	setne	%cl
	movl	$1, %eax
	xorl	%edi, %edi
	shlx	%rcx, %rax, %rax
	movq	%rax, 112(%rsp)
	vmovdqu	%ymm0, 120(%rsp)
	vmovdqu	%ymm0, 152(%rsp)
	vmovdqu	%ymm0, 208(%rsp)
	vzeroupper
	call	*sched_setaffinity@GOTPCREL(%rip)
	cmpl	$-1, %eax
	je	.L168
	movq	%rbx, %rcx
	leaq	.LC39(%rip), %r14
	leaq	storage_file(%rip), %rbx
	movl	$128, %esi
	movq	%r14, %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%r13, %rcx
	movq	%r14, %rdx
	movl	$128, %esi
	leaq	aux_file(%rip), %rdi
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%rbx, %rdi
	leaq	payload(%rip), %rbx
	call	*storage_create@GOTPCREL(%rip)
	movl	$40960, %esi
	movl	$48, %edi
	movq	%rax, storage(%rip)
	call	*objpool_create@GOTPCREL(%rip)
	movl	$40960, %esi
	movl	$32, %edi
	movq	%rax, payment_req_pool(%rip)
	call	*objpool_create@GOTPCREL(%rip)
	movl	$40960, %esi
	movl	$512, %edi
	movq	%rax, request_pool(%rip)
	call	*objpool_create@GOTPCREL(%rip)
	movq	%rax, request_payload_pool(%rip)
	xorl	%eax, %eax
	call	*stack_create@GOTPCREL(%rip)
	movq	%rbx, %rsi
	leaq	default_req(%rip), %rdi
	movq	%rax, pending(%rip)
	call	*init_payment_request@GOTPCREL(%rip)
	movq	%rbx, %rsi
	leaq	fallback_req(%rip), %rdi
	call	*init_payment_request@GOTPCREL(%rip)
	leaq	.LC40(%rip), %rdi
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC41(%rip), %rdi
	movq	%rax, %r13
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC42(%rip), %rdi
	movq	%rax, %r15
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC43(%rip), %rdi
	movq	%rax, %rbx
	call	*getenv@GOTPCREL(%rip)
	movq	%rax, %r14
	testq	%r13, %r13
	je	.L163
	testq	%rbx, %rbx
	je	.L163
.L153:
	movq	%r15, %rdx
	movq	%r13, %rsi
	leaq	.LC44(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	%r14, %rdx
	movq	%rbx, %rsi
	leaq	.LC45(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	%r15, %rsi
	movq	%r13, %rdi
	call	*client_create@GOTPCREL(%rip)
	movq	%rbx, %rdi
	movq	%r14, %rsi
	leaq	.LC46(%rip), %rbx
	movq	%rax, payment_processor_default(%rip)
	call	*client_create@GOTPCREL(%rip)
	movq	%rbx, %rdi
	movq	%rax, payment_processor_fallback(%rip)
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L154
	movq	%rbx, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*__isoc23_strtol@GOTPCREL(%rip)
.L154:
	testl	%r12d, %r12d
	leaq	.LC33(%rip), %rax
	leaq	.LC34(%rip), %r12
	movl	$1, %esi
	cmove	%rax, %r12
	movl	$1, %edi
	xorl	%edx, %edx
	call	*socket@GOTPCREL(%rip)
	movl	%eax, %ebx
	testl	%eax, %eax
	js	.L169
	movl	$107, %edx
	movq	%r12, %rsi
	movl	$1, %eax
	movq	%rsp, %r13
	leaq	2(%rsp), %rdi
	movw	%ax, (%rsp)
	call	*strncpy@GOTPCREL(%rip)
	movq	%r12, %rdi
	call	*unlink@GOTPCREL(%rip)
	movl	$110, %edx
	movq	%r13, %rsi
	movl	%ebx, %edi
	call	*bind@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L170
	movl	$1024, %esi
	movl	%ebx, %edi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L171
	movl	$438, %esi
	movq	%r12, %rdi
	call	*chmod@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L172
	leaq	sigint_handler(%rip), %rsi
	movl	$2, %edi
	call	*signal@GOTPCREL(%rip)
	xorl	%edx, %edx
	leaq	ring(%rip), %rsi
	movl	$1024, %edi
	call	*io_uring_queue_init@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L173
	xorl	%eax, %eax
	call	print_memory_usage
	movl	%ebx, %edi
	call	server_loop
.L163:
	leaq	.LC31(%rip), %rbx
	leaq	.LC30(%rip), %r14
	leaq	.LC32(%rip), %r15
	movq	%rbx, %r13
	jmp	.L153
.L175:
	movq	stderr(%rip), %rcx
	leaq	.LC37(%rip), %rdi
	movl	$40, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB207:
.L169:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	leaq	.LC47(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L168:
	leaq	.LC38(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L173:
	leaq	.LC51(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L172:
	leaq	.LC50(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L171:
	leaq	.LC49(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L170:
	leaq	.LC48(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE207:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE52:
	.section	.text.startup
.LHOTE52:
	.globl	aux_file
	.bss
	.align 32
	.type	aux_file, @object
	.size	aux_file, 128
aux_file:
	.zero	128
	.globl	storage_file
	.align 32
	.type	storage_file, @object
	.size	storage_file, 128
storage_file:
	.zero	128
	.globl	amount
	.align 8
	.type	amount, @object
	.size	amount, 8
amount:
	.zero	8
	.globl	summary_json
	.section	.rodata.str1.8
	.align 8
.LC53:
	.string	"{\"default\":{\"totalRequests\":%lu,\"totalAmount\":%.8f},\"fallback\":{\"totalRequests\":%lu,\"totalAmount\":%.8f}}"
	.section	.data.rel.local,"aw"
	.align 8
	.type	summary_json, @object
	.size	summary_json, 8
summary_json:
	.quad	.LC53
	.globl	http_200_json_content
	.section	.rodata.str1.8
	.align 8
.LC54:
	.string	"HTTP/1.0 200 OK\r\nContent-Type: application/json\r\nContent-Length: %lu\r\n\r\n%s"
	.section	.data.rel.local
	.align 8
	.type	http_200_json_content, @object
	.size	http_200_json_content, 8
http_200_json_content:
	.quad	.LC54
	.globl	http_empty_200_content
	.section	.rodata.str1.1
.LC55:
	.string	"HTTP/1.0 200 OK\r\n\r\n"
	.section	.data.rel.local
	.align 8
	.type	http_empty_200_content, @object
	.size	http_empty_200_content, 8
http_empty_200_content:
	.quad	.LC55
	.globl	unimplemented_content
	.section	.rodata.str1.8
	.align 8
.LC56:
	.string	"HTTP/1.0 400 Bad Request\r\nContent-type: text/html\r\n\r\n"
	.section	.data.rel.local
	.align 8
	.type	unimplemented_content, @object
	.size	unimplemented_content, 8
unimplemented_content:
	.quad	.LC56
	.globl	ring
	.bss
	.align 32
	.type	ring, @object
	.size	ring, 216
ring:
	.zero	216
	.globl	payload
	.align 32
	.type	payload, @object
	.size	payload, 128
payload:
	.zero	128
	.globl	fallback_req
	.align 32
	.type	fallback_req, @object
	.size	fallback_req, 32
fallback_req:
	.zero	32
	.globl	default_req
	.align 32
	.type	default_req, @object
	.size	default_req, 32
default_req:
	.zero	32
	.globl	pending
	.align 8
	.type	pending, @object
	.size	pending, 8
pending:
	.zero	8
	.globl	storage
	.align 8
	.type	storage, @object
	.size	storage, 8
storage:
	.zero	8
	.globl	payment_processor_fallback
	.align 8
	.type	payment_processor_fallback, @object
	.size	payment_processor_fallback, 8
payment_processor_fallback:
	.zero	8
	.globl	payment_processor_default
	.align 8
	.type	payment_processor_default, @object
	.size	payment_processor_default, 8
payment_processor_default:
	.zero	8
	.globl	request_payload_pool
	.align 8
	.type	request_payload_pool, @object
	.size	request_payload_pool, 8
request_payload_pool:
	.zero	8
	.globl	request_pool
	.align 8
	.type	request_pool, @object
	.size	request_pool, 8
request_pool:
	.zero	8
	.globl	payment_req_pool
	.align 8
	.type	payment_req_pool, @object
	.size	payment_req_pool, 8
payment_req_pool:
	.zero	8
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC10:
	.long	-1
	.long	-1900
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC23:
	.quad	0
	.quad	1000000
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
