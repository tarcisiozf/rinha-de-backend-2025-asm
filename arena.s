	.file	"arena.s"
	.text
	.p2align 4
	.globl	arena_create
	.type	arena_create, @function
arena_create:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	movl	$32, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*malloc@GOTPCREL(%rip)
	movq	%rbp, %rdi
	movq	%rbp, 8(%rax)
	movq	%rax, %rbx
	movq	$0, 16(%rax)
	call	*malloc@GOTPCREL(%rip)
	movq	%rax, (%rbx)
	xorl	%eax, %eax
	call	*stack_create@GOTPCREL(%rip)
	movq	%rax, 24(%rbx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE22:
	.size	arena_create, .-arena_create
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Warning: arena out of memory, resetting. Requested: %zu, Used: %zu, Size: %zu\n"
	.text
	.p2align 4
	.globl	arena_alloc
	.type	arena_alloc, @function
arena_alloc:
.LFB23:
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
	movq	24(%rdi), %rdi
	cmpq	$0, 16(%rdi)
	jne	.L9
	movq	16(%rbx), %rdx
	movq	8(%rbx), %rax
	movq	%rsi, %rbp
	leaq	(%rdx,%rsi), %rcx
	cmpq	%rcx, %rax
	jb	.L6
	movq	%rcx, 16(%rbx)
	movq	(%rbx), %rax
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	addq	%rdx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	.cfi_restore_state
	movq	%rax, %rcx
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	*printf@GOTPCREL(%rip)
	movq	stdout(%rip), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	8(%rbx), %rdi
	call	*malloc@GOTPCREL(%rip)
	movq	%rbp, %rcx
	movq	%rax, (%rbx)
	movq	%rcx, 16(%rbx)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*stack_pop@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.size	arena_alloc, .-arena_alloc
	.p2align 4
	.globl	arena_release
	.type	arena_release, @function
arena_release:
.LFB24:
	.cfi_startproc
	endbr64
	movq	24(%rdi), %rdi
	jmp	*stack_push@GOTPCREL(%rip)
	.cfi_endproc
.LFE24:
	.size	arena_release, .-arena_release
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
