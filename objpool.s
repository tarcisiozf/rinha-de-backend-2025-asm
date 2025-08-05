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
.LFB23:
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
.LFSB23:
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
.LFE23:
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
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovq	%rdi, %xmm2
	movl	$88, %edi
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
	vpxor	%xmm1, %xmm1, %xmm1
	movq	%rbx, %rdi
	movq	$0, 48(%rbx)
	movq	$0, 56(%rbx)
	movq	$0, 64(%rbx)
	vmovdqu	%xmm1, 72(%rbx)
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
.LFSB24:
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
.LFE24:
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
.LFB25:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	48(%rdi), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%r12, %rdi
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	movq	40(%rbx), %rax
	testq	%rax, %rax
	jns	.L25
	cmpq	$0, (%rbx)
	je	.L22
	movq	8(%rbx), %rdx
	movq	16(%rdx), %rax
	cmpq	32(%rdx), %rax
	je	.L22
.L23:
	movq	16(%rbx), %rbp
	movq	%r12, %rdi
	imulq	%rax, %rbp
	incq	%rax
	movq	%rax, 16(%rdx)
	addq	8(%rdx), %rbp
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	objpool_create_page
	movq	8(%rbx), %rdx
	movq	16(%rdx), %rax
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L25:
	movq	32(%rbx), %rdx
	movq	%r12, %rdi
	movq	(%rdx,%rax,8), %rbp
	decq	%rax
	movq	%rax, 40(%rbx)
	call	*pthread_mutex_unlock@GOTPCREL(%rip)
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%rbp, %rax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE25:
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
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	48(%rdi), %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	movq	%r13, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	*pthread_mutex_lock@GOTPCREL(%rip)
	movq	24(%rbp), %rax
	movq	40(%rbp), %rdx
	decq	%rax
	cmpq	%rax, %rdx
	jb	.L45
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L28
	movq	%rax, %rbx
.L31:
	movq	8(%rbx), %rdi
	cmpq	%rdi, %r12
	jb	.L29
	movq	32(%rbx), %rcx
	movq	16(%rbp), %rdx
	imulq	%rcx, %rdx
	addq	%rdi, %rdx
	cmpq	%rdx, %r12
	jnb	.L29
	movq	24(%rbx), %rsi
	leaq	1(%rsi), %rdx
	movq	%rdx, 24(%rbx)
	cmpq	%rcx, %rdx
	jb	.L44
	movq	8(%rbp), %rcx
	movq	(%rbx), %rsi
	cmpq	%rax, %rbx
	je	.L46
	.p2align 4,,10
	.p2align 3
.L33:
	movq	%rax, %rdx
	movq	(%rax), %rax
	cmpq	%rax, %rbx
	jne	.L33
	movq	%rsi, (%rdx)
	cmpq	%rcx, %rbx
	je	.L47
.L35:
	call	*free@GOTPCREL(%rip)
	movq	%rbx, %rdi
	call	*free@GOTPCREL(%rip)
.L44:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%r13, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	*pthread_mutex_unlock@GOTPCREL(%rip)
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
.L45:
	movq	32(%rbp), %rax
	incq	%rdx
	movq	%rdx, 40(%rbp)
	movq	%r12, (%rax,%rdx,8)
	jmp	.L44
	.p2align 4,,10
	.p2align 3
.L46:
	movq	%rsi, 0(%rbp)
	cmpq	%rcx, %rbx
	jne	.L35
	movq	$0, 8(%rbp)
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L47:
	movq	%rdx, 8(%rbp)
	jmp	.L35
	.cfi_endproc
.LFE26:
	.size	objpool_release, .-objpool_release
	.p2align 4
	.globl	objpool_destroy
	.type	objpool_destroy, @function
objpool_destroy:
.LFB27:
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
	je	.L49
	.p2align 4,,10
	.p2align 3
.L50:
	movq	%rbx, %rbp
	movq	(%rbx), %rbx
	movq	8(%rbp), %rdi
	call	*free@GOTPCREL(%rip)
	movq	%rbp, %rdi
	call	*free@GOTPCREL(%rip)
	testq	%rbx, %rbx
	jne	.L50
.L49:
	leaq	48(%r12), %rdi
	call	*pthread_mutex_destroy@GOTPCREL(%rip)
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%r12, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.cfi_endproc
.LFE27:
	.size	objpool_destroy, .-objpool_destroy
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
