	.file	"client.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to allocate memory for Client"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"getaddrinfo"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB5:
	.text
.LHOTB5:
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
	movl	$24, %edi
	pushq	%rbx
	subq	$88, %rsp
	.cfi_offset 3, -40
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	vmovdqa	%xmm0, (%rsp)
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L5
	vmovdqa	(%rsp), %xmm0
	movq	%rax, %rbx
	leaq	16(%rsp), %rdx
	movq	%r13, %rsi
	leaq	16(%rbx), %rcx
	movq	%r12, %rdi
	vmovdqu	%xmm0, (%rax)
	movq	.LC1(%rip), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, 16(%rsp)
	movq	%rax, 20(%rsp)
	vmovdqa	%xmm0, 48(%rsp)
	vzeroupper
	call	*getaddrinfo@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L6
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	addq	$88, %rsp
	movq	%rbx, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L10:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	client_create.cold, @function
client_create.cold:
.LFSB23:
.L6:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -40
	.cfi_offset 6, -16
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	leaq	.LC2(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L5:
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.text
	.size	client_create, .-client_create
	.section	.text.unlikely
	.size	client_create.cold, .-client_create.cold
.LCOLDE5:
	.text
.LHOTE5:
	.section	.rodata.str1.8
	.align 8
.LC6:
	.string	"Failed to create socket for %s:%s\n"
	.section	.rodata.str1.1
.LC7:
	.string	"socket"
.LC8:
	.string	"Failed to connect to %s:%s\n"
.LC9:
	.string	"connect"
	.section	.rodata.str1.8
	.align 8
.LC10:
	.string	"%s %s HTTP/1.1\r\nHost: %s\r\nContent-Type: application/json\r\nContent-Length: %lu\r\nConnection: close\r\n\r\n"
	.text
	.p2align 4
	.globl	request_start
	.type	request_start, @function
request_start:
.LFB24:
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
	subq	$1040, %rsp
	.cfi_def_cfa_offset 1072
	movq	%fs:40, %rax
	movq	%rax, 1032(%rsp)
	movq	16(%rdi), %rax
	movl	12(%rax), %edx
	movl	8(%rax), %esi
	movl	4(%rax), %edi
	call	*socket@GOTPCREL(%rip)
	movl	%eax, 40(%rbx)
	testl	%eax, %eax
	js	.L23
	movl	%eax, %edi
	movq	16(%rbp), %rax
	movl	16(%rax), %edx
	movq	24(%rax), %rsi
	call	*connect@GOTPCREL(%rip)
	testl	%eax, %eax
	js	.L24
	movq	24(%rbx), %rdi
	movq	%rsp, %r12
	call	*strlen@GOTPCREL(%rip)
	subq	$8, %rsp
	.cfi_def_cfa_offset 1080
	movq	8(%rbx), %rcx
	movq	0(%rbp), %r9
	movq	%rax, 32(%rbx)
	movq	16(%rbx), %r8
	leaq	.LC10(%rip), %rdx
	movl	$1024, %esi
	pushq	%rax
	.cfi_def_cfa_offset 1088
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	%r12, %rdi
	call	*strlen@GOTPCREL(%rip)
	movl	40(%rbx), %edi
	xorl	%ecx, %ecx
	movq	%r12, %rsi
	movq	%rax, %rdx
	call	*send@GOTPCREL(%rip)
	movq	32(%rbx), %rdx
	movq	%r12, %rsp
	.cfi_def_cfa_offset 1072
	testq	%rdx, %rdx
	je	.L16
	cmpb	$0, (%rbx)
	movq	24(%rbx), %rsi
	movl	40(%rbx), %edi
	jne	.L25
	xorl	%ecx, %ecx
	call	*send@GOTPCREL(%rip)
.L16:
	movl	$1, %eax
.L11:
	movq	1032(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L26
	addq	$1040, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L25:
	.cfi_restore_state
	decq	%rdx
	xorl	%ecx, %ecx
	call	*send@GOTPCREL(%rip)
	jmp	.L16
.L26:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L24:
	movq	8(%rbp), %rdx
	movq	0(%rbp), %rsi
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC9(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	40(%rbx), %edi
	call	*close@GOTPCREL(%rip)
	xorl	%eax, %eax
	jmp	.L11
.L23:
	movq	8(%rbp), %rdx
	movq	0(%rbp), %rsi
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC7(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	xorl	%eax, %eax
	jmp	.L11
	.cfi_endproc
.LFE24:
	.size	request_start, .-request_start
	.section	.rodata.str1.1
.LC11:
	.string	"@"
	.text
	.p2align 4
	.globl	request_abort
	.type	request_abort, @function
request_abort:
.LFB25:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	cmpb	$0, (%rdi)
	jne	.L30
	movl	40(%rbx), %edi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	*close@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L30:
	.cfi_restore_state
	movl	40(%rdi), %edi
	xorl	%ecx, %ecx
	movl	$1, %edx
	leaq	.LC11(%rip), %rsi
	call	*send@GOTPCREL(%rip)
	movl	40(%rbx), %edi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	*close@GOTPCREL(%rip)
	.cfi_endproc
.LFE25:
	.size	request_abort, .-request_abort
	.section	.rodata.str1.1
.LC12:
	.string	"%s"
	.section	.rodata.str1.8
	.align 8
.LC13:
	.string	"Failed to read response from %d\n"
	.section	.rodata.str1.1
.LC14:
	.string	"read"
.LC15:
	.string	"HTTP/1.1 200 OK"
	.text
	.p2align 4
	.globl	request_complete
	.type	request_complete, @function
request_complete:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	movq	%rdi, %r12
	pushq	%rbx
	subq	$40, %rsp
	.cfi_offset 3, -40
	movq	%fs:40, %rax
	movq	%rax, -40(%rbp)
	xorl	%eax, %eax
	cmpb	$0, (%rdi)
	jne	.L46
.L32:
	movzbl	1(%r12), %ebx
	testb	%bl, %bl
	je	.L33
	movq	%rsp, %rax
	cmpq	%rax, %rsp
	je	.L35
.L47:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rax, %rsp
	jne	.L47
.L35:
	subq	$1024, %rsp
	orq	$0, 1016(%rsp)
	leaq	.LC12(%rip), %r13
	movq	%rsp, %rbx
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L40:
	movb	$0, (%rbx,%rax)
	movq	%rbx, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
.L37:
	movl	40(%r12), %edi
	movl	$1023, %edx
	movq	%rbx, %rsi
	call	*read@GOTPCREL(%rip)
	testq	%rax, %rax
	jg	.L40
	xorl	%ebx, %ebx
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L33:
	leaq	-64(%rbp), %r13
	movl	40(%r12), %edi
	movl	$15, %edx
	movq	%r13, %rsi
	call	*read@GOTPCREL(%rip)
	testq	%rax, %rax
	js	.L48
	movq	%r13, %rsi
	leaq	.LC15(%rip), %rdi
	movb	$0, -64(%rbp,%rax)
	call	*strcmp@GOTPCREL(%rip)
	testl	%eax, %eax
	sete	%bl
.L41:
	movl	40(%r12), %edi
	call	*close@GOTPCREL(%rip)
.L31:
	movq	-40(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L49
	leaq	-24(%rbp), %rsp
	movl	%ebx, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L46:
	.cfi_restore_state
	movq	24(%rdi), %rdx
	movq	32(%rdi), %rax
	xorl	%ecx, %ecx
	movl	40(%rdi), %edi
	leaq	-1(%rdx,%rax), %rsi
	movl	$1, %edx
	call	*send@GOTPCREL(%rip)
	jmp	.L32
.L49:
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L48:
	movl	40(%r12), %esi
	leaq	.LC13(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	leaq	.LC14(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	40(%r12), %edi
	call	*close@GOTPCREL(%rip)
	jmp	.L31
	.cfi_endproc
.LFE26:
	.size	request_complete, .-request_complete
	.section	.rodata.str1.1
.LC16:
	.string	"%Y-%m-%dT%H:%M:%S"
	.section	.rodata.str1.8
	.align 8
.LC17:
	.string	"{\"correlationId\":\"%s\",\"amount\":%.12f,\"requestedAt\":\"%s.000Z\"}"
	.text
	.p2align 4
	.globl	build_payment_payload
	.type	build_payment_payload, @function
build_payment_payload:
.LFB27:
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
	leaq	.LC16(%rip), %rdx
	movl	$20, %esi
	movq	%r13, %rdi
	movq	%rax, %rcx
	call	*strftime@GOTPCREL(%rip)
	vmovsd	8(%rsp), %xmm0
	movq	%r13, %r8
	movq	%rbx, %rcx
	leaq	.LC17(%rip), %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movl	$1, %eax
	call	*snprintf@GOTPCREL(%rip)
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L54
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
.L54:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE27:
	.size	build_payment_payload, .-build_payment_payload
	.section	.rodata.str1.1
.LC18:
	.string	"POST"
.LC19:
	.string	"/payments"
	.text
	.p2align 4
	.globl	init_payment_request
	.type	init_payment_request, @function
init_payment_request:
.LFB28:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	leaq	.LC18(%rip), %rdx
	movq	%rsi, 24(%rdi)
	movw	%ax, (%rdi)
	vmovq	%rdx, %xmm0
	leaq	.LC19(%rip), %rax
	vpinsrq	$1, %rax, %xmm0, %xmm0
	vmovdqu	%xmm0, 8(%rdi)
	ret
	.cfi_endproc
.LFE28:
	.size	init_payment_request, .-init_payment_request
	.p2align 4
	.globl	client_destroy
	.type	client_destroy, @function
client_destroy:
.LFB29:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	16(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L57
	call	*freeaddrinfo@GOTPCREL(%rip)
.L57:
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.cfi_endproc
.LFE29:
	.size	client_destroy, .-client_destroy
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	2
	.long	1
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
