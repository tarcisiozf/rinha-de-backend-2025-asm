	.file	"objpool.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to allocate memory for ObjPoolPage"
	.align 8
.LC1:
	.string	"Failed to allocate memory for ObjPoolPage data"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB2:
	.text
.LHOTB2:
	.p2align 4
	.globl	objpool_create_page
	.type	objpool_create_page, @function
objpool_create_page:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	movl	$40, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L6
	movq	24(%rbp), %rdi
	movq	$0, (%rax)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rax, %rbx
	vmovdqu	%xmm0, 16(%rax)
	movq	%rdi, 32(%rax)
	imulq	16(%rbp), %rdi
	call	*malloc@GOTPCREL(%rip)
	movq	%rax, 8(%rbx)
	testq	%rax, %rax
	je	.L7
	cmpq	$0, 0(%rbp)
	je	.L10
	movq	8(%rbp), %rax
	movq	%rbx, (%rax)
	movq	%rbx, 8(%rbp)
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
.L10:
	.cfi_restore_state
	movq	%rbx, 0(%rbp)
	movq	%rbx, 8(%rbp)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	objpool_create_page.cold, @function
objpool_create_page.cold:
.LFSB22:
.L7:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC1(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L6:
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE22:
	.text
	.size	objpool_create_page, .-objpool_create_page
	.section	.text.unlikely
	.size	objpool_create_page.cold, .-objpool_create_page.cold
.LCOLDE2:
	.text
.LHOTE2:
	.section	.rodata.str1.8
	.align 8
.LC3:
	.string	"Failed to allocate memory for ObjPool"
	.align 8
.LC4:
	.string	"Failed to allocate memory for reuse pool"
	.section	.text.unlikely
.LCOLDB5:
	.text
.LHOTB5:
	.p2align 4
	.globl	objpool_create
	.type	objpool_create, @function
objpool_create:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm2
	movl	$48, %edi
	movq	%rsi, %rbp
	vpinsrq	$1, %rsi, %xmm2, %xmm0
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$24, %rsp
	.cfi_def_cfa_offset 48
	vmovdqa	%xmm0, (%rsp)
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L14
	vmovdqa	(%rsp), %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	leaq	0(,%rbp,8), %rdi
	movq	%rax, %rbx
	vmovdqu	%xmm1, (%rax)
	vmovdqu	%xmm0, 16(%rax)
	call	*malloc@GOTPCREL(%rip)
	movq	%rax, 32(%rbx)
	testq	%rax, %rax
	je	.L15
	movq	$-1, 40(%rbx)
	movq	%rbx, %rdi
	call	objpool_create_page
	addq	$24, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	objpool_create.cold, @function
objpool_create.cold:
.LFSB23:
.L14:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC3(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L15:
	leaq	.LC4(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.text
	.size	objpool_create, .-objpool_create
	.section	.text.unlikely
	.size	objpool_create.cold, .-objpool_create.cold
.LCOLDE5:
	.text
.LHOTE5:
	.p2align 4
	.globl	objpool_get
	.type	objpool_get, @function
objpool_get:
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	40(%rdi), %rdx
	testq	%rdx, %rdx
	jns	.L24
	cmpq	$0, (%rdi)
	je	.L21
	movq	8(%rdi), %rcx
	movq	16(%rcx), %rdx
	cmpq	32(%rcx), %rdx
	je	.L21
.L22:
	movq	16(%rbx), %rax
	imulq	%rdx, %rax
	incq	%rdx
	movq	%rdx, 16(%rcx)
	addq	8(%rcx), %rax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	objpool_create_page
	movq	8(%rbx), %rcx
	movq	16(%rcx), %rdx
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L24:
	movq	32(%rdi), %rax
	movq	(%rax,%rdx,8), %rax
	decq	%rdx
	movq	%rdx, 40(%rdi)
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE24:
	.size	objpool_get, .-objpool_get
	.section	.rodata.str1.8
	.align 8
.LC6:
	.string	"Error: Attempted to release an object not managed by the pool.\n"
	.text
	.p2align 4
	.globl	objpool_release
	.type	objpool_release, @function
objpool_release:
.LFB25:
	.cfi_startproc
	endbr64
	movq	24(%rdi), %rax
	movq	40(%rdi), %rcx
	movq	%rdi, %rdx
	decq	%rax
	cmpq	%rax, %rcx
	jb	.L46
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	(%rdi), %rax
	testq	%rax, %rax
	je	.L28
	movq	%rax, %rbx
.L31:
	movq	8(%rbx), %rdi
	cmpq	%rdi, %rsi
	jb	.L29
	movq	32(%rbx), %r8
	movq	16(%rdx), %rcx
	imulq	%r8, %rcx
	addq	%rdi, %rcx
	cmpq	%rcx, %rsi
	jnb	.L29
	movq	24(%rbx), %rsi
	leaq	1(%rsi), %rcx
	movq	%rcx, 24(%rbx)
	cmpq	%r8, %rcx
	jb	.L42
	movq	8(%rdx), %rsi
	movq	(%rbx), %r8
	cmpq	%rax, %rbx
	je	.L47
	.p2align 4,,10
	.p2align 3
.L32:
	movq	%rax, %rcx
	movq	(%rax), %rax
	cmpq	%rax, %rbx
	jne	.L32
	movq	%r8, (%rcx)
	cmpq	%rsi, %rbx
	je	.L48
.L34:
	call	*free@GOTPCREL(%rip)
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_remember_state
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L29:
	.cfi_restore_state
	movq	(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.L31
.L28:
	movq	stderr(%rip), %rcx
	leaq	.LC6(%rip), %rdi
	movl	$63, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L42:
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L46:
	.cfi_restore 3
	movq	32(%rdi), %rax
	incq	%rcx
	movq	%rcx, 40(%rdi)
	movq	%rsi, (%rax,%rcx,8)
	ret
	.p2align 4,,10
	.p2align 3
.L47:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%r8, (%rdx)
	cmpq	%rsi, %rbx
	jne	.L34
	movq	$0, 8(%rdx)
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L48:
	movq	%rcx, 8(%rdx)
	jmp	.L34
	.cfi_endproc
.LFE25:
	.size	objpool_release, .-objpool_release
	.p2align 4
	.globl	objpool_destroy
	.type	objpool_destroy, @function
objpool_destroy:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	(%rdi), %rbx
	testq	%rbx, %rbx
	je	.L50
	.p2align 4,,10
	.p2align 3
.L51:
	movq	%rbx, %rbp
	movq	(%rbx), %rbx
	movq	8(%rbp), %rdi
	call	*free@GOTPCREL(%rip)
	movq	%rbp, %rdi
	call	*free@GOTPCREL(%rip)
	testq	%rbx, %rbx
	jne	.L51
.L50:
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%r12, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.cfi_endproc
.LFE26:
	.size	objpool_destroy, .-objpool_destroy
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
