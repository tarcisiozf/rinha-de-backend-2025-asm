	.file	"client.s"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"socket"
.LC1:
	.string	"connect"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB2:
	.text
.LHOTB2:
	.p2align 4
	.type	client_connect.part.0, @function
client_connect.part.0:
.LFB31:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	movq	16(%rdi), %rax
	movl	12(%rax), %edx
	movl	8(%rax), %esi
	movl	4(%rax), %edi
	call	*socket@GOTPCREL(%rip)
	movl	%eax, 28(%rbx)
	testl	%eax, %eax
	js	.L5
	leaq	4(%rsp), %rbp
	movl	%eax, %edi
	movl	$30, %edx
	movl	$6, %esi
	movl	$4, %r8d
	movq	%rbp, %rcx
	movl	$1, 4(%rsp)
	call	*setsockopt@GOTPCREL(%rip)
	movq	16(%rbx), %rax
	movl	28(%rbx), %edi
	movl	16(%rax), %edx
	movq	24(%rax), %rsi
	call	*connect@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L6
	movl	28(%rbx), %edi
	movl	$4, %r8d
	movq	%rbp, %rcx
	movl	$1, %edx
	movl	$6, %esi
	call	*setsockopt@GOTPCREL(%rip)
	movb	$1, 24(%rbx)
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	client_connect.part.0.cold, @function
client_connect.part.0.cold:
.LFSB31:
.L6:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC1(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	28(%rbx), %edi
	call	*close@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L5:
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE31:
	.text
	.size	client_connect.part.0, .-client_connect.part.0
	.section	.text.unlikely
	.size	client_connect.part.0.cold, .-client_connect.part.0.cold
.LCOLDE2:
	.text
.LHOTE2:
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC3:
	.string	"Failed to allocate memory for Client"
	.section	.rodata.str1.1
.LC5:
	.string	"getaddrinfo"
	.section	.text.unlikely
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.globl	client_create
	.type	client_create, @function
client_create:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm1
	vpinsrq	$1, %rsi, %xmm1, %xmm0
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	.cfi_offset 13, -24
	movq	%rsi, %r13
	pushq	%r12
	.cfi_offset 12, -32
	movq	%rdi, %r12
	movl	$32, %edi
	pushq	%rbx
	subq	$88, %rsp
	.cfi_offset 3, -40
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	vmovdqa	%xmm0, (%rsp)
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L15
	vmovdqa	(%rsp), %xmm0
	movq	%rax, %rbx
	movb	$0, 24(%rax)
	leaq	16(%rsp), %rdx
	movl	$-1, 28(%rax)
	leaq	16(%rbx), %rcx
	movq	%r13, %rsi
	movq	%r12, %rdi
	vmovdqu	%xmm0, (%rax)
	movq	.LC4(%rip), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, 16(%rsp)
	movq	%rax, 20(%rsp)
	vmovdqa	%xmm0, 48(%rsp)
	vzeroupper
	call	*getaddrinfo@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L16
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	addq	$88, %rsp
	movq	%rbx, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L19:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	client_create.cold, @function
client_create.cold:
.LFSB23:
.L16:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -40
	.cfi_offset 6, -16
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	leaq	.LC5(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L15:
	leaq	.LC3(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.text
	.size	client_create, .-client_create
	.section	.text.unlikely
	.size	client_create.cold, .-client_create.cold
.LCOLDE8:
	.text
.LHOTE8:
	.p2align 4
	.globl	client_connect
	.type	client_connect, @function
client_connect:
.LFB24:
	.cfi_startproc
	endbr64
	cmpb	$0, 24(%rdi)
	je	.L23
	ret
	.p2align 4,,10
	.p2align 3
.L23:
	jmp	client_connect.part.0
	.cfi_endproc
.LFE24:
	.size	client_connect, .-client_connect
	.p2align 4
	.globl	client_disconnect
	.type	client_disconnect, @function
client_disconnect:
.LFB25:
	.cfi_startproc
	endbr64
	cmpb	$0, 24(%rdi)
	je	.L29
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movl	28(%rdi), %edi
	testl	%edi, %edi
	jns	.L32
	movb	$0, 24(%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L29:
	.cfi_restore 3
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	call	*close@GOTPCREL(%rip)
	movb	$0, 24(%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE25:
	.size	client_disconnect, .-client_disconnect
	.section	.rodata.str1.8
	.align 8
.LC9:
	.string	"%s %s HTTP/1.1\r\nHost: %s\r\nContent-Type: application/json\r\nContent-Length: %lu\r\nConnection: keep-alive\r\n\r\n"
	.align 8
.LC10:
	.string	"Failed to send request to %s:%s\n"
	.section	.rodata.str1.1
.LC11:
	.string	"writev"
	.text
	.p2align 4
	.globl	request_start
	.type	request_start, @function
request_start:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	subq	$288, %rsp
	.cfi_def_cfa_offset 320
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	cmpb	$0, 24(%rdi)
	jne	.L34
	call	client_connect.part.0
.L34:
	movq	16(%rbx), %rdi
	leaq	32(%rsp), %r12
	call	*strlen@GOTPCREL(%rip)
	subq	$8, %rsp
	.cfi_def_cfa_offset 328
	movq	(%rbx), %rcx
	movq	0(%rbp), %r9
	movq	%rax, 24(%rbx)
	movq	8(%rbx), %r8
	leaq	.LC9(%rip), %rdx
	movl	$246, %esi
	pushq	%rax
	.cfi_def_cfa_offset 336
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%r12, %rdi
	movq	%r12, 16(%rsp)
	call	*strlen@GOTPCREL(%rip)
	movl	28(%rbp), %edi
	leaq	16(%rsp), %rsi
	movl	$2, %edx
	movq	%rax, 24(%rsp)
	movq	16(%rbx), %rax
	movq	%rax, 32(%rsp)
	movq	24(%rbx), %rax
	movq	%rax, 40(%rsp)
	call	*writev@GOTPCREL(%rip)
	popq	%rdx
	.cfi_def_cfa_offset 328
	popq	%rcx
	.cfi_def_cfa_offset 320
	testq	%rax, %rax
	js	.L41
	movl	$1, %eax
.L33:
	movq	280(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L42
	addq	$288, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L41:
	.cfi_restore_state
	movq	8(%rbp), %rdx
	movq	0(%rbp), %rsi
	leaq	.LC10(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC11(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	cmpb	$0, 24(%rbp)
	je	.L36
	movl	28(%rbp), %edi
	testl	%edi, %edi
	js	.L37
	call	*close@GOTPCREL(%rip)
.L37:
	movb	$0, 24(%rbp)
.L36:
	xorl	%eax, %eax
	jmp	.L33
.L42:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE26:
	.size	request_start, .-request_start
	.section	.rodata.str1.8
	.align 8
.LC12:
	.string	"Failed to read response from %d\n"
	.section	.rodata.str1.1
.LC13:
	.string	"read"
	.text
	.p2align 4
	.globl	request_complete
	.type	request_complete, @function
request_complete:
.LFB27:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$24, %rsp
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	movq	%rsp, %rax
	cmpq	%rax, %rsp
	je	.L45
.L53:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rax, %rsp
	jne	.L53
.L45:
	subq	$512, %rsp
	orq	$0, 504(%rsp)
	movl	$512, %edx
	movl	28(%rbx), %edi
	movq	%rsp, %rsi
	call	*read@GOTPCREL(%rip)
	testq	%rax, %rax
	js	.L54
	movslq	header_ok_len(%rip), %rcx
	movq	header_ok(%rip), %rdx
	movl	$512, %esi
	movq	%rsp, %rdi
	call	*memmem@GOTPCREL(%rip)
	testq	%rax, %rax
	setne	%al
.L43:
	movq	-24(%rbp), %rdx
	subq	%fs:40, %rdx
	jne	.L55
	movq	-8(%rbp), %rbx
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L54:
	.cfi_restore_state
	movl	28(%rbx), %esi
	leaq	.LC12(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC13(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	cmpb	$0, 24(%rbx)
	je	.L48
	movl	28(%rbx), %edi
	testl	%edi, %edi
	js	.L49
	call	*close@GOTPCREL(%rip)
.L49:
	movb	$0, 24(%rbx)
.L48:
	xorl	%eax, %eax
	jmp	.L43
.L55:
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE27:
	.size	request_complete, .-request_complete
	.section	.rodata.str1.1
.LC14:
	.string	"%Y-%m-%dT%H:%M:%S"
	.section	.rodata.str1.8
	.align 8
.LC15:
	.string	"{\"correlationId\":\"%s\",\"amount\":%.12f,\"requestedAt\":\"%s.000Z\"}"
	.text
	.p2align 4
	.globl	build_payment_payload
	.type	build_payment_payload, @function
build_payment_payload:
.LFB28:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	addq	$40, %rdi
	subq	$56, %rsp
	.cfi_def_cfa_offset 96
	vmovsd	%xmm0, 8(%rsp)
	leaq	16(%rsp), %r13
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	call	*gmtime@GOTPCREL(%rip)
	leaq	.LC14(%rip), %rdx
	movl	$20, %esi
	movq	%r13, %rdi
	movq	%rax, %rcx
	call	*strftime@GOTPCREL(%rip)
	vmovsd	8(%rsp), %xmm0
	movq	%r13, %r8
	movq	%rbx, %rcx
	leaq	.LC15(%rip), %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movl	$1, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L60
	addq	$56, %rsp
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
.L60:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE28:
	.size	build_payment_payload, .-build_payment_payload
	.section	.rodata.str1.1
.LC16:
	.string	"POST"
.LC17:
	.string	"/payments"
	.text
	.p2align 4
	.globl	init_payment_request
	.type	init_payment_request, @function
init_payment_request:
.LFB29:
	.cfi_startproc
	endbr64
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rax
	movq	%rsi, 16(%rdi)
	vmovq	%rdx, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rdi)
	ret
	.cfi_endproc
.LFE29:
	.size	init_payment_request, .-init_payment_request
	.p2align 4
	.globl	client_destroy
	.type	client_destroy, @function
client_destroy:
.LFB30:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	16(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L63
	call	*freeaddrinfo@GOTPCREL(%rip)
.L63:
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.cfi_endproc
.LFE30:
	.size	client_destroy, .-client_destroy
	.globl	header_ok_len
	.data
	.align 4
	.type	header_ok_len, @object
	.size	header_ok_len, 4
header_ok_len:
	.long	15
	.globl	header_ok
	.section	.rodata.str1.1
.LC18:
	.string	"HTTP/1.1 200 OK"
	.section	.data.rel.local,"aw"
	.align 8
	.type	header_ok, @object
	.size	header_ok, 8
header_ok:
	.quad	.LC18
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	2
	.long	1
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
