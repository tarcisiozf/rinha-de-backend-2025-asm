	.file	"stack.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to allocate memory for Stack"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB1:
	.text
.LHOTB1:
	.p2align 4
	.globl	stack_create
	.type	stack_create, @function
stack_create:
.LFB22:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$24, %edi
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L3
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 16(%rax)
	vmovdqu	%xmm0, (%rax)
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	stack_create.cold, @function
stack_create.cold:
.LFSB22:
.L3:
	.cfi_def_cfa_offset 16
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE22:
	.text
	.size	stack_create, .-stack_create
	.section	.text.unlikely
	.size	stack_create.cold, .-stack_create.cold
.LCOLDE1:
	.text
.LHOTE1:
	.section	.rodata.str1.8
	.align 8
.LC2:
	.string	"Failed to allocate memory for StackPage"
	.section	.text.unlikely
.LCOLDB3:
	.text
.LHOTB3:
	.p2align 4
	.globl	stack_create_page
	.type	stack_create_page, @function
stack_create_page:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movl	$4112, %edi
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L10
	cmpq	$0, (%rbx)
	movl	$-1, (%rax)
	movq	$0, 8(%rax)
	je	.L12
	movq	8(%rbx), %rdx
	movq	%rax, 8(%rdx)
	movq	%rax, 8(%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	.cfi_restore_state
	movq	%rax, (%rbx)
	movq	%rax, 8(%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	stack_create_page.cold, @function
stack_create_page.cold:
.LFSB23:
.L10:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	.LC2(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.text
	.size	stack_create_page, .-stack_create_page
	.section	.text.unlikely
	.size	stack_create_page.cold, .-stack_create_page.cold
.LCOLDE3:
	.text
.LHOTE3:
	.section	.text.unlikely
.LCOLDB4:
	.text
.LHOTB4:
	.p2align 4
	.globl	stack_push
	.type	stack_push, @function
stack_push:
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	cmpq	$0, (%rdi)
	je	.L25
	movq	8(%rdi), %rbp
	movl	0(%rbp), %eax
	cmpl	$510, %eax
	jle	.L17
	movl	$4112, %edi
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L15
	movl	$-1, (%rax)
	movq	$0, 8(%rax)
	movq	%rax, 8(%rbp)
	movq	%rax, %rbp
	movq	%rax, 8(%rbx)
	xorl	%eax, %eax
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L17:
	incl	%eax
.L16:
	movl	%eax, 0(%rbp)
	cltq
	movq	%r12, 16(%rbp,%rax,8)
	incq	16(%rbx)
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
.L25:
	.cfi_restore_state
	movl	$4112, %edi
	call	*malloc@GOTPCREL(%rip)
	vmovq	%rax, %xmm1
	movq	%rax, %rbp
	vpunpcklqdq	%xmm1, %xmm1, %xmm0
	testq	%rax, %rax
	je	.L15
	movl	$-1, (%rax)
	movq	$0, 8(%rax)
	xorl	%eax, %eax
	vmovdqu	%xmm0, (%rbx)
	jmp	.L16
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	stack_push.cold, @function
stack_push.cold:
.LFSB24:
.L15:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	leaq	.LC2(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE24:
	.text
	.size	stack_push, .-stack_push
	.section	.text.unlikely
	.size	stack_push.cold, .-stack_push.cold
.LCOLDE4:
	.text
.LHOTE4:
	.p2align 4
	.globl	stack_pop
	.type	stack_pop, @function
stack_pop:
.LFB25:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	8(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L33
	movslq	(%rdi), %rax
	cmpl	$-1, %eax
	je	.L33
	leal	-1(%rax), %edx
	movq	16(%rdi,%rax,8), %rbp
	movl	%edx, (%rdi)
	decq	16(%rbx)
	cmpl	$-1, %edx
	je	.L36
.L26:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L36:
	.cfi_restore_state
	movq	(%rbx), %rdx
	cmpq	%rdx, %rdi
	je	.L37
	movq	8(%rdx), %rax
	movq	%rdx, 8(%rbx)
	cmpq	%rax, %rdi
	je	.L30
	.p2align 4,,10
	.p2align 3
.L31:
	movq	%rax, %rdx
	movq	8(%rax), %rax
	cmpq	%rax, %rdi
	jne	.L31
	movq	%rdx, 8(%rbx)
.L30:
	movq	$0, 8(%rdx)
	call	*free@GOTPCREL(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xorl	%ebp, %ebp
	popq	%rbx
	.cfi_def_cfa_offset 16
	movq	%rbp, %rax
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L37:
	.cfi_restore_state
	call	*free@GOTPCREL(%rip)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rbx)
	jmp	.L26
	.cfi_endproc
.LFE25:
	.size	stack_pop, .-stack_pop
	.p2align 4
	.globl	stack_destroy
	.type	stack_destroy, @function
stack_destroy:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	(%rdi), %rbx
	testq	%rbx, %rbx
	je	.L39
	.p2align 4,,10
	.p2align 3
.L40:
	movq	%rbx, %rdi
	movq	8(%rbx), %rbx
	call	*free@GOTPCREL(%rip)
	testq	%rbx, %rbx
	jne	.L40
.L39:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbp, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.cfi_endproc
.LFE26:
	.size	stack_destroy, .-stack_destroy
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
