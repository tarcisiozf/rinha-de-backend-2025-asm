	.file	"main.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to start request for default processor.\n"
	.align 8
.LC1:
	.string	"Failed to start request for fallback processor.\n"
	.align 8
.LC2:
	.string	"Failed to send payment request back to channel.\n"
	.text
	.p2align 4
	.globl	worker
	.type	worker, @function
worker:
.LFB205:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC0(%rip), %r15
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
	subq	$264, %rsp
	.cfi_def_cfa_offset 320
	movq	%fs:40, %rax
	movq	%rax, 248(%rsp)
	xorl	%eax, %eax
	leaq	112(%rsp), %r14
	leaq	16(%rsp), %r12
	movq	%r14, %rsi
	leaq	64(%rsp), %r13
	leaq	15(%rsp), %rbp
	movq	%r12, %rdi
	call	*init_payment_request@GOTPCREL(%rip)
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	*init_payment_request@GOTPCREL(%rip)
	movb	$0, 15(%rsp)
	.p2align 4,,10
	.p2align 3
.L13:
	movq	payment_req_ch(%rip), %rdi
	movq	%rbp, %rsi
	call	*ch_try_recv@GOTPCREL(%rip)
	cmpb	$1, 15(%rsp)
	movq	%rax, %rbx
	jne	.L13
	testq	%rax, %rax
	je	.L13
	vmovsd	amount(%rip), %xmm0
	movq	%r14, %rsi
	movq	%rax, %rdi
	movl	$128, %edx
	call	*build_payment_payload@GOTPCREL(%rip)
	movq	payment_processor_default(%rip), %rdi
	movq	%r12, %rsi
	call	*request_start@GOTPCREL(%rip)
	testb	%al, %al
	je	.L4
	movq	%r12, %rdi
	call	*request_complete@GOTPCREL(%rip)
	testb	%al, %al
	je	.L6
	movl	$1, %edx
.L5:
	movq	40(%rbx), %rsi
	movq	storage(%rip), %rdi
	call	*storage_add_entry@GOTPCREL(%rip)
	movq	payment_req_pool(%rip), %rdi
	movq	%rbx, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L4:
	movq	stderr(%rip), %rcx
	movl	$47, %edx
	movl	$1, %esi
	movq	%r15, %rdi
	call	*fwrite@GOTPCREL(%rip)
.L6:
	movq	payment_processor_fallback(%rip), %rdi
	movq	%r13, %rsi
	call	*request_start@GOTPCREL(%rip)
	testb	%al, %al
	je	.L7
	movq	%r13, %rdi
	call	*request_complete@GOTPCREL(%rip)
	movl	$2, %edx
	testb	%al, %al
	jne	.L5
	.p2align 4,,10
	.p2align 3
.L8:
	movq	payment_req_ch(%rip), %rdi
	movq	%rbx, %rsi
	call	*ch_try_send@GOTPCREL(%rip)
	testb	%al, %al
	jne	.L13
	movq	stderr(%rip), %rcx
	movl	$48, %edx
	movl	$1, %esi
	leaq	.LC2(%rip), %rdi
	call	*fwrite@GOTPCREL(%rip)
	movq	payment_req_pool(%rip), %rdi
	movq	%rbx, %rsi
	call	*objpool_release@GOTPCREL(%rip)
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L7:
	movq	stderr(%rip), %rcx
	movl	$48, %edx
	movl	$1, %esi
	leaq	.LC1(%rip), %rdi
	call	*fwrite@GOTPCREL(%rip)
	jmp	.L8
	.cfi_endproc
.LFE205:
	.size	worker, .-worker
	.section	.text.unlikely,"ax",@progbits
	.globl	fatal_error
	.type	fatal_error, @function
fatal_error:
.LFB188:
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
.LFE188:
	.size	fatal_error, .-fatal_error
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC3:
	.string	"socket()"
.LC4:
	.string	"setsockopt(SO_REUSEADDR)"
.LC5:
	.string	"bind()"
.LC6:
	.string	"listen()"
	.section	.text.unlikely
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.globl	setup_listening_socket
	.type	setup_listening_socket, @function
setup_listening_socket:
.LFB189:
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
	je	.L24
	leaq	12(%rsp), %rcx
	movl	$4, %r8d
	movl	$2, %edx
	movl	$1, %esi
	movl	%eax, %edi
	movl	$1, 12(%rsp)
	movl	%eax, %ebx
	call	*setsockopt@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L25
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
	js	.L26
	movl	$10, %esi
	movl	%ebx, %edi
	call	*listen@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L27
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L29
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L29:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	setup_listening_socket.cold, @function
setup_listening_socket.cold:
.LFSB189:
.L27:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC6(%rip), %rdi
	call	fatal_error
.L26:
	leaq	.LC5(%rip), %rdi
	call	fatal_error
.L25:
	leaq	.LC4(%rip), %rdi
	call	fatal_error
.L24:
	leaq	.LC3(%rip), %rdi
	call	fatal_error
	.cfi_endproc
.LFE189:
	.text
	.size	setup_listening_socket, .-setup_listening_socket
	.section	.text.unlikely
	.size	setup_listening_socket.cold, .-setup_listening_socket.cold
.LCOLDE7:
	.text
.LHOTE7:
	.section	.text.unlikely
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.globl	add_accept_request
	.type	add_accept_request, @function
add_accept_request:
.LFB190:
	.cfi_startproc
	endbr64
	movq	ring(%rip), %rax
	vmovq	%rdx, %xmm2
	testb	$2, 192+ring(%rip)
	vpinsrq	$1, %rsi, %xmm2, %xmm0
	movl	(%rax), %ecx
	jne	.L39
.L32:
	movl	68+ring(%rip), %eax
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpl	92+ring(%rip), %edx
	jnb	.L33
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
.L39:
	.cfi_restore 3
	jmp	.L32
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_accept_request.cold, @function
add_accept_request.cold:
.LFSB190:
.L33:
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE190:
	.text
	.size	add_accept_request, .-add_accept_request
	.section	.text.unlikely
	.size	add_accept_request.cold, .-add_accept_request.cold
.LCOLDE8:
	.text
.LHOTE8:
	.section	.text.unlikely
.LCOLDB9:
	.text
.LHOTB9:
	.p2align 4
	.globl	add_read_request
	.type	add_read_request, @function
add_read_request:
.LFB191:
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
	jne	.L47
.L42:
	movl	68+ring(%rip), %eax
	movq	request_pool(%rip), %rdi
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpl	92+ring(%rip), %edx
	jnb	.L43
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
.L47:
	.cfi_restore_state
	jmp	.L42
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_read_request.cold, @function
add_read_request.cold:
.LFSB191:
.L43:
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
.LFE191:
	.text
	.size	add_read_request, .-add_read_request
	.section	.text.unlikely
	.size	add_read_request.cold, .-add_read_request.cold
.LCOLDE9:
	.text
.LHOTE9:
	.section	.text.unlikely
.LCOLDB10:
	.text
.LHOTB10:
	.p2align 4
	.globl	add_write_request
	.type	add_write_request, @function
add_write_request:
.LFB192:
	.cfi_startproc
	endbr64
	movq	ring(%rip), %rax
	testb	$2, 192+ring(%rip)
	movl	(%rax), %ecx
	jne	.L57
.L50:
	movl	68+ring(%rip), %edx
	movl	%edx, %eax
	subl	%ecx, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L51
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
.L57:
	jmp	.L50
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	add_write_request.cold, @function
add_write_request.cold:
.LFSB192:
.L51:
	movl	$2, (%rdi)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE192:
	.text
	.size	add_write_request, .-add_write_request
	.section	.text.unlikely
	.size	add_write_request.cold, .-add_write_request.cold
.LCOLDE10:
	.text
.LHOTE10:
	.section	.text.unlikely
.LCOLDB11:
	.text
.LHOTB11:
	.p2align 4
	.globl	send_static_string_content
	.type	send_static_string_content, @function
send_static_string_content:
.LFB193:
	.cfi_startproc
	endbr64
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
	jne	.L63
.L60:
	movl	68+ring(%rip), %edx
	movl	%edx, %eax
	subl	%ecx, %eax
	cmpl	92+ring(%rip), %eax
	jnb	.L61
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
.L63:
	.cfi_restore_state
	jmp	.L60
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	send_static_string_content.cold, @function
send_static_string_content.cold:
.LFSB193:
.L61:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movl	$2, (%rbx)
	movb	$0, 0
	ud2
	.cfi_endproc
.LFE193:
	.text
	.size	send_static_string_content, .-send_static_string_content
	.section	.text.unlikely
	.size	send_static_string_content.cold, .-send_static_string_content.cold
.LCOLDE11:
	.text
.LHOTE11:
	.p2align 4
	.globl	handle_unimplemented_method
	.type	handle_unimplemented_method, @function
handle_unimplemented_method:
.LFB194:
	.cfi_startproc
	endbr64
	movl	%edi, %esi
	movq	unimplemented_content(%rip), %rdi
	jmp	send_static_string_content
	.cfi_endproc
.LFE194:
	.size	handle_unimplemented_method, .-handle_unimplemented_method
	.p2align 4
	.globl	handle_http_empty_200
	.type	handle_http_empty_200, @function
handle_http_empty_200:
.LFB195:
	.cfi_startproc
	endbr64
	movl	%edi, %esi
	movq	http_empty_200_content(%rip), %rdi
	jmp	send_static_string_content
	.cfi_endproc
.LFE195:
	.size	handle_http_empty_200, .-handle_http_empty_200
	.section	.rodata.str1.1
.LC12:
	.string	"%4d-%2d-%2dT%2d:%2d:%2d.%3dZ"
	.text
	.p2align 4
	.globl	parse_iso8601_utc
	.type	parse_iso8601_utc, @function
parse_iso8601_utc:
.LFB196:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	.LC12(%rip), %rsi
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
	call	*__isoc99_sscanf@GOTPCREL(%rip)
	vmovq	-64(%rbp), %xmm0
	vmovq	.LC13(%rip), %xmm1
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
.LFE196:
	.size	parse_iso8601_utc, .-parse_iso8601_utc
	.section	.rodata.str1.8
	.align 8
.LC16:
	.string	"Failed to query storage for summary."
	.align 8
.LC17:
	.string	"Failed to query AUX storage for summary: %s.\n"
	.align 8
.LC18:
	.string	"Failed to open storage file for reading"
	.section	.rodata.str1.1
.LC19:
	.string	"in queue: %lu\n"
	.text
	.p2align 4
	.globl	handle_get_summary
	.type	handle_get_summary, @function
handle_get_summary:
.LFB197:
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
	je	.L76
.L71:
	movq	%rbx, %rdx
	leaq	aux_file(%rip), %rbx
	movq	%r12, %rcx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	*storage_query@GOTPCREL(%rip)
	testb	%al, %al
	je	.L77
	vxorps	%xmm0, %xmm0, %xmm0
	vmovsd	amount(%rip), %xmm2
	movq	payment_req_ch(%rip), %rax
	leaq	.LC19(%rip), %rdi
	vcvtsi2sdq	(%rsp), %xmm0, %xmm1
	leaq	32(%rsp), %rbx
	vcvtsi2sdq	16(%rsp), %xmm0, %xmm0
	movq	8(%rax), %rax
	leaq	288(%rsp), %r12
	movq	16(%rax), %rsi
	xorl	%eax, %eax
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
	jne	.L78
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
.L76:
	.cfi_restore_state
	leaq	.LC16(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	jmp	.L71
.L78:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L77:
	movq	%rbx, %rsi
	leaq	.LC17(%rip), %rdi
	call	*printf@GOTPCREL(%rip)
	leaq	.LC18(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE197:
	.size	handle_get_summary, .-handle_get_summary
	.p2align 4
	.globl	handle_payment
	.type	handle_payment, @function
handle_payment:
.LFB198:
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
	.cfi_offset 12, -32
	movq	%rsi, %r12
	pushq	%rbx
	subq	$8, %rsp
	.cfi_offset 3, -40
	movq	payment_req_pool(%rip), %rdi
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
	je	.L84
.L80:
	movq	http_empty_200_content(%rip), %rdi
	movl	%r13d, %esi
	call	send_static_string_content
	movq	payment_req_ch(%rip), %rdi
	addq	$8, %rsp
	movq	%rbx, %rsi
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	jmp	*ch_send@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L84:
	.cfi_restore_state
	leaq	63(%r12), %rdi
	xorl	%esi, %esi
	call	*strtod@GOTPCREL(%rip)
	vmovsd	%xmm0, amount(%rip)
	jmp	.L80
	.cfi_endproc
.LFE198:
	.size	handle_payment, .-handle_payment
	.section	.rodata.str1.1
.LC20:
	.string	"GET"
.LC21:
	.string	"from="
.LC22:
	.string	"to="
.LC23:
	.string	"correlationId"
	.text
	.p2align 4
	.globl	handle_http_method
	.type	handle_http_method, @function
handle_http_method:
.LFB199:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	%edx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	cmpw	$17735, (%rdi)
	je	.L101
.L86:
	cmpl	$1414745936, (%rbx)
	jne	.L102
	movl	$13, %ecx
	leaq	.LC23(%rip), %rdx
	movq	%rbx, %rdi
	call	*memmem@GOTPCREL(%rip)
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L103
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%ebp, %edi
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	handle_payment
	.p2align 4,,10
	.p2align 3
.L101:
	.cfi_restore_state
	cmpb	$84, 2(%rdi)
	jne	.L86
	movl	$5, %ecx
	leaq	.LC21(%rip), %rdx
	movq	%rsi, 8(%rsp)
	xorl	%r12d, %r12d
	call	*memmem@GOTPCREL(%rip)
	movq	8(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %rdi
	je	.L89
	addq	$5, %rdi
	movq	%rsi, 8(%rsp)
	call	parse_iso8601_utc
	movq	8(%rsp), %rsi
	movq	%rax, %r12
.L89:
	leaq	.LC22(%rip), %rdx
	movl	$3, %ecx
	movq	%rbx, %rdi
	call	*memmem@GOTPCREL(%rip)
	xorl	%edx, %edx
	testq	%rax, %rax
	je	.L90
	leaq	3(%rax), %rdi
	call	parse_iso8601_utc
	movq	%rax, %rdx
.L90:
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%ebp, %edi
	movq	%r12, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	handle_get_summary
	.p2align 4,,10
	.p2align 3
.L103:
	.cfi_restore_state
	movq	http_empty_200_content(%rip), %rdi
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%ebp, %esi
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	send_static_string_content
	.p2align 4,,10
	.p2align 3
.L102:
	.cfi_restore_state
	movq	unimplemented_content(%rip), %rdi
	addq	$16, %rsp
	.cfi_def_cfa_offset 32
	movl	%ebp, %esi
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	send_static_string_content
	.cfi_endproc
.LFE199:
	.size	handle_http_method, .-handle_http_method
	.p2align 4
	.globl	handle_client_request
	.type	handle_client_request, @function
handle_client_request:
.LFB200:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	8(%rdi), %edx
	movq	24(%rdi), %rsi
	movq	16(%rdi), %rdi
	call	handle_http_method
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE200:
	.size	handle_client_request, .-handle_client_request
	.p2align 4
	.globl	release_request
	.type	release_request, @function
release_request:
.LFB201:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	je	.L112
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	16(%rdi), %rsi
	testq	%rsi, %rsi
	je	.L108
	movq	request_payload_pool(%rip), %rdi
	call	*objpool_release@GOTPCREL(%rip)
.L108:
	movq	request_pool(%rip), %rdi
	movq	%rbx, %rsi
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	jmp	*objpool_release@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L112:
	ret
	.cfi_endproc
.LFE201:
	.size	release_request, .-release_request
	.section	.rodata.str1.1
.LC24:
	.string	"io_uring_wait_cqe"
	.section	.rodata.str1.8
	.align 8
.LC25:
	.string	"Async request failed: %s for event: %d\n"
	.section	.rodata.str1.1
.LC26:
	.string	"Unknown event type: %d\n"
	.section	.text.unlikely
.LCOLDB27:
	.text
.LHOTB27:
	.p2align 4
	.globl	server_loop
	.type	server_loop, @function
server_loop:
.LFB202:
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
	movl	%edi, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	ring(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	20(%rsp), %r14
	leaq	32(%rsp), %r13
	movl	$16, 20(%rsp)
	movq	%r14, %rdx
	movq	%r13, %rsi
	leaq	24(%rsp), %rbx
	call	add_accept_request
	.p2align 4,,10
	.p2align 3
.L134:
	movl	$11, %eax
	movl	176+ring(%rip), %ecx
	shrx	%eax, 192+ring(%rip), %edx
	andl	$1, %edx
.L122:
	movq	112+ring(%rip), %rax
	movl	(%rax), %esi
	movq	104+ring(%rip), %rax
	movl	(%rax), %eax
	cmpl	%eax, %esi
	je	.L117
	andl	%ecx, %eax
	shlx	%edx, %eax, %eax
	salq	$4, %rax
	addq	152+ring(%rip), %rax
	testb	$1, 201+ring(%rip)
	jne	.L163
	cmpq	$-1, (%rax)
	jne	.L164
	movq	104+ring(%rip), %rsi
	movl	8(%rax), %edi
	movl	(%rsi), %eax
	incl	%eax
	movl	%eax, (%rsi)
	testl	%edi, %edi
	jns	.L122
.L117:
	movq	$0, 24(%rsp)
	.p2align 4,,10
	.p2align 3
.L120:
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	movl	$1, %ecx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	*__io_uring_get_cqe@GOTPCREL(%rip)
	movl	%eax, %edx
	movq	24(%rsp), %rax
	movq	(%rax), %r15
	testl	%edx, %edx
	js	.L157
	movl	8(%rax), %edi
	movl	(%r15), %edx
	testl	%edi, %edi
	js	.L165
.L124:
	cmpl	$1, %edx
	je	.L125
	cmpl	$2, %edx
	je	.L126
	testl	%edx, %edx
	jne	.L127
	movl	%r12d, %edi
	movq	%r14, %rdx
	movq	%r13, %rsi
	call	add_accept_request
	movq	24(%rsp), %rax
	movl	8(%rax), %edi
	call	add_read_request
	testq	%r15, %r15
	je	.L129
.L161:
	movq	16(%r15), %rsi
	testq	%rsi, %rsi
	je	.L133
	movq	request_payload_pool(%rip), %rdi
	call	*objpool_release@GOTPCREL(%rip)
.L133:
	movq	request_pool(%rip), %rdi
	movq	%r15, %rsi
	call	*objpool_release@GOTPCREL(%rip)
.L129:
	cmpq	$0, 24(%rsp)
	je	.L134
	movq	104+ring(%rip), %rdx
	movl	(%rdx), %eax
	incl	%eax
	movl	%eax, (%rdx)
	jmp	.L134
	.p2align 4,,10
	.p2align 3
.L163:
	movq	%rax, 24(%rsp)
	testq	%rax, %rax
	je	.L120
	movq	(%rax), %r15
.L166:
	movl	8(%rax), %edi
	movl	(%r15), %edx
	testl	%edi, %edi
	jns	.L124
.L165:
	negl	%edi
	movl	%edx, 12(%rsp)
	call	*strerror@GOTPCREL(%rip)
	movq	stderr(%rip), %rdi
	movl	12(%rsp), %ecx
	leaq	.LC25(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	*fprintf@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L127:
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC26(%rip), %rsi
	call	*fprintf@GOTPCREL(%rip)
	testq	%r15, %r15
	jne	.L161
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L126:
	movl	8(%r15), %edi
	call	*close@GOTPCREL(%rip)
	testq	%r15, %r15
	jne	.L161
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L125:
	testl	%edi, %edi
	je	.L129
	movq	%r15, %rdi
	call	handle_client_request
	movq	%r15, %rdi
	call	release_request
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L164:
	movq	%rax, 24(%rsp)
	movq	(%rax), %r15
	jmp	.L166
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	server_loop.cold, @function
server_loop.cold:
.LFSB202:
.L157:
	.cfi_def_cfa_offset 128
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	leaq	.LC24(%rip), %rdi
	call	fatal_error
	.cfi_endproc
.LFE202:
	.text
	.size	server_loop, .-server_loop
	.section	.text.unlikely
	.size	server_loop.cold, .-server_loop.cold
.LCOLDE27:
	.text
.LHOTE27:
	.section	.rodata.str1.1
.LC28:
	.string	"Memory usage: %ld KB\n"
	.text
	.p2align 4
	.globl	print_memory_usage
	.type	print_memory_usage, @function
print_memory_usage:
.LFB203:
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
	leaq	.LC28(%rip), %rdi
	call	*printf@GOTPCREL(%rip)
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L171
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L171:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE203:
	.size	print_memory_usage, .-print_memory_usage
	.section	.rodata.str1.1
.LC29:
	.string	"^C pressed. Shutting down."
	.text
	.p2align 4
	.globl	sigint_handler
	.type	sigint_handler, @function
sigint_handler:
.LFB204:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	leaq	.LC29(%rip), %rdi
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
.LFE204:
	.size	sigint_handler, .-sigint_handler
	.section	.rodata.str1.1
.LC30:
	.string	"APP_2"
.LC31:
	.string	"APP_1"
.LC32:
	.string	"8002"
.LC33:
	.string	"localhost"
.LC34:
	.string	"8001"
.LC35:
	.string	"APP_ID"
	.section	.rodata.str1.8
	.align 8
.LC36:
	.string	"APP_ID environment variable is not set.\n"
	.section	.rodata.str1.1
.LC37:
	.string	"data/%s.bin"
.LC38:
	.string	"HOST_DEFAULT"
.LC39:
	.string	"PORT_DEFAULT"
.LC40:
	.string	"HOST_FALLBACK"
.LC41:
	.string	"PORT_FALLBACK"
	.section	.rodata.str1.8
	.align 8
.LC42:
	.string	"Using default processor: %s:%s\n"
	.align 8
.LC43:
	.string	"Using fallback processor: %s:%s\n"
	.section	.rodata.str1.1
.LC44:
	.string	"main.c"
.LC45:
	.string	"res == 0"
.LC46:
	.string	"APP_PORT"
.LC47:
	.string	"io_uring_queue_init"
	.section	.text.unlikely
.LCOLDB48:
	.section	.text.startup,"ax",@progbits
.LHOTB48:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB206:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	.LC35(%rip), %rdi
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$24, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	call	*getenv@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L188
	leaq	.LC31(%rip), %rbp
	movq	%rax, %rdi
	leaq	.LC37(%rip), %r12
	movq	%rax, %rbx
	movq	%rbp, %rsi
	call	*strcmp@GOTPCREL(%rip)
	movq	%rbx, %rcx
	leaq	storage_file(%rip), %rbx
	movq	%r12, %rdx
	testl	%eax, %eax
	leaq	.LC30(%rip), %rax
	movq	%rbx, %rdi
	movl	$128, %esi
	cmove	%rax, %rbp
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%r12, %rdx
	movl	$128, %esi
	xorl	%eax, %eax
	movq	%rbp, %rcx
	leaq	aux_file(%rip), %rdi
	call	*snprintf@GOTPCREL(%rip)
	movq	%rbx, %rdi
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
	call	*ch_init@GOTPCREL(%rip)
	leaq	.LC38(%rip), %rdi
	movq	%rax, payment_req_ch(%rip)
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC39(%rip), %rdi
	movq	%rax, %rbp
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC40(%rip), %rdi
	movq	%rax, %r13
	call	*getenv@GOTPCREL(%rip)
	leaq	.LC41(%rip), %rdi
	movq	%rax, %rbx
	call	*getenv@GOTPCREL(%rip)
	movq	%rax, %r12
	testq	%rbp, %rbp
	je	.L183
	testq	%rbx, %rbx
	je	.L183
.L177:
	movq	%r13, %rdx
	movq	%rbp, %rsi
	leaq	.LC42(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	%r12, %rdx
	movq	%rbx, %rsi
	leaq	.LC43(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	*client_create@GOTPCREL(%rip)
	movq	%r12, %rsi
	movq	%rbx, %rdi
	movq	%rax, payment_processor_default(%rip)
	call	*client_create@GOTPCREL(%rip)
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movq	%rsp, %rdi
	leaq	worker(%rip), %rdx
	movq	%rax, payment_processor_fallback(%rip)
	call	*pthread_create@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L189
	leaq	.LC46(%rip), %rbx
	movq	%rbx, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$9999, %edi
	testq	%rax, %rax
	je	.L179
	movq	%rbx, %rdi
	call	*getenv@GOTPCREL(%rip)
	movl	$10, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*strtol@GOTPCREL(%rip)
	movl	%eax, %edi
.L179:
	call	setup_listening_socket
	leaq	sigint_handler(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	call	*signal@GOTPCREL(%rip)
	xorl	%edx, %edx
	leaq	ring(%rip), %rsi
	movl	$1024, %edi
	call	*io_uring_queue_init@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L186
	xorl	%eax, %eax
	call	print_memory_usage
	movl	%ebx, %edi
	call	server_loop
.L189:
	leaq	__PRETTY_FUNCTION__.0(%rip), %rcx
	movl	$439, %edx
	leaq	.LC44(%rip), %rsi
	leaq	.LC45(%rip), %rdi
	call	*__assert_fail@GOTPCREL(%rip)
.L183:
	leaq	.LC33(%rip), %rbx
	leaq	.LC32(%rip), %r12
	leaq	.LC34(%rip), %r13
	movq	%rbx, %rbp
	jmp	.L177
.L188:
	movq	stderr(%rip), %rcx
	leaq	.LC36(%rip), %rdi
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
.LFSB206:
.L186:
	.cfi_def_cfa_offset 64
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	leaq	.LC47(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE206:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE48:
	.section	.text.startup
.LHOTE48:
	.section	.rodata
	.type	__PRETTY_FUNCTION__.0, @object
	.size	__PRETTY_FUNCTION__.0, 5
__PRETTY_FUNCTION__.0:
	.string	"main"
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
.LC49:
	.string	"{\"default\":{\"totalRequests\":%lu,\"totalAmount\":%.8f},\"fallback\":{\"totalRequests\":%lu,\"totalAmount\":%.8f}}"
	.section	.data.rel.local,"aw"
	.align 8
	.type	summary_json, @object
	.size	summary_json, 8
summary_json:
	.quad	.LC49
	.globl	http_200_json_content
	.section	.rodata.str1.8
	.align 8
.LC50:
	.string	"HTTP/1.0 200 OK\r\nContent-Type: application/json\r\nContent-Length: %lu\r\n\r\n%s"
	.section	.data.rel.local
	.align 8
	.type	http_200_json_content, @object
	.size	http_200_json_content, 8
http_200_json_content:
	.quad	.LC50
	.globl	http_empty_200_content
	.section	.rodata.str1.1
.LC51:
	.string	"HTTP/1.0 200 OK\r\n\r\n"
	.section	.data.rel.local
	.align 8
	.type	http_empty_200_content, @object
	.size	http_empty_200_content, 8
http_empty_200_content:
	.quad	.LC51
	.globl	unimplemented_content
	.section	.rodata.str1.8
	.align 8
.LC52:
	.string	"HTTP/1.0 400 Bad Request\r\nContent-type: text/html\r\n\r\n"
	.section	.data.rel.local
	.align 8
	.type	unimplemented_content, @object
	.size	unimplemented_content, 8
unimplemented_content:
	.quad	.LC52
	.globl	ring
	.bss
	.align 32
	.type	ring, @object
	.size	ring, 216
ring:
	.zero	216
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
	.globl	payment_req_ch
	.align 8
	.type	payment_req_ch, @object
	.size	payment_req_ch, 8
payment_req_ch:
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
.LC13:
	.long	-1
	.long	-1900
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0"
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
