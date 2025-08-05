	.file	"channel.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to allocate memory for Channel"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB1:
	.text
.LHOTB1:
	.p2align 4
	.globl	ch_init
	.type	ch_init, @function
ch_init:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$56, %edi
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L3
	movq	%rax, %rbx
	xorl	%eax, %eax
	call	*stack_create@GOTPCREL(%rip)
	movq	$0, 16(%rbx)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rax, 8(%rbx)
	movq	%rbx, %rax
	movq	$0, 24(%rbx)
	movq	$0, 32(%rbx)
	movb	$0, (%rbx)
	vmovdqu	%xmm0, 40(%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	ch_init.cold, @function
ch_init.cold:
.LFSB23:
.L3:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.text
	.size	ch_init, .-ch_init
	.section	.text.unlikely
	.size	ch_init.cold, .-ch_init.cold
.LCOLDE1:
	.text
.LHOTE1:
	.p2align 4
	.globl	ch_try_send
	.type	ch_try_send, @function
ch_try_send:
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	16(%rdi), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%r12, %rdi
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	cmpb	$0, (%rbx)
	jne	.L10
	movq	8(%rbx), %rdi
	movq	%rbp, %rsi
	call	*stack_push@GOTPCREL(%rip)
	movq	%r12, %rdi
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	$1, %eax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	.cfi_restore_state
	movq	%r12, %rdi
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	popq	%rbx
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE24:
	.size	ch_try_send, .-ch_try_send
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"Error: Channel is closed.\n"
	.text
	.p2align 4
	.globl	ch_send
	.type	ch_send, @function
ch_send:
.LFB25:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	16(%rdi), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%rbp, %rdi
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	cmpb	$0, (%rbx)
	jne	.L16
	movq	8(%rbx), %rdi
	movq	%r12, %rsi
	call	*stack_push@GOTPCREL(%rip)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	*pthread_mutex_unlock@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L16:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	cmpb	$0, (%rbx)
	je	.L14
	movq	stderr(%rip), %rcx
	leaq	.LC2(%rip), %rdi
	movl	$26, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE25:
	.size	ch_send, .-ch_send
	.p2align 4
	.globl	ch_try_recv
	.type	ch_try_recv, @function
ch_try_recv:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	8(%rdi), %rax
	cmpq	$0, 16(%rax)
	je	.L18
	leaq	16(%rdi), %r12
	movq	%rdi, %rbx
	movq	%r12, %rdi
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	movq	8(%rbx), %rdi
	cmpq	$0, 16(%rdi)
	je	.L22
	call	*stack_pop@GOTPCREL(%rip)
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	movl	$1, %eax
	movb	%al, 0(%rbp)
	movq	%rbx, %rax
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
.L22:
	.cfi_restore_state
	movq	%r12, %rdi
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
.L18:
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	movb	%al, 0(%rbp)
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE26:
	.size	ch_try_recv, .-ch_try_recv
	.p2align 4
	.globl	ch_recv
	.type	ch_recv, @function
ch_recv:
.LFB27:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	16(%rdi), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	.p2align 4,,10
	.p2align 3
.L27:
	movq	8(%rbx), %rax
	cmpq	$0, 16(%rax)
	je	.L24
	movq	%r12, %rdi
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	movq	8(%rbx), %rdi
	cmpq	$0, 16(%rdi)
	je	.L30
	call	*stack_pop@GOTPCREL(%rip)
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	movb	$1, 0(%rbp)
	movq	%rbx, %rax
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
.L30:
	.cfi_restore_state
	movq	%r12, %rdi
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
.L24:
	movb	$0, 0(%rbp)
	cmpb	$0, (%rbx)
	je	.L27
	xorl	%ebx, %ebx
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE27:
	.size	ch_recv, .-ch_recv
	.section	.rodata.str1.8
	.align 8
.LC3:
	.string	"Error: Channel already closed.\n"
	.text
	.p2align 4
	.globl	ch_close
	.type	ch_close, @function
ch_close:
.LFB28:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	16(%rdi), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movq	%rbp, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	cmpb	$0, (%rbx)
	jne	.L34
	movb	$1, (%rbx)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*pthread_mutex_unlock@GOTPCREL(%rip)
.L34:
	.cfi_restore_state
	movq	stderr(%rip), %rcx
	leaq	.LC3(%rip), %rdi
	movl	$31, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE28:
	.size	ch_close, .-ch_close
	.section	.rodata.str1.8
	.align 8
.LC4:
	.string	"Error: Channel must be closed before destroying.\n"
	.text
	.p2align 4
	.globl	ch_destroy
	.type	ch_destroy, @function
ch_destroy:
.LFB29:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	16(%rdi), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movq	%rbp, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	cmpb	$0, (%rbx)
	je	.L38
	movq	8(%rbx), %rdi
	call	*stack_destroy@GOTPCREL(%rip)
	movq	%rbp, %rdi
	call	*pthread_mutex_destroy@GOTPCREL(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
.L38:
	.cfi_restore_state
	movq	stderr(%rip), %rcx
	leaq	.LC4(%rip), %rdi
	movl	$49, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE29:
	.size	ch_destroy, .-ch_destroy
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
