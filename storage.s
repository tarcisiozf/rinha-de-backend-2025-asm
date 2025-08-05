	.file	"storage.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"Failed to allocate memory for Storage"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"w+b"
.LC2:
	.string	"Failed to open storage file"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB3:
	.text
.LHOTB3:
	.p2align 4
	.globl	storage_create
	.type	storage_create, @function
storage_create:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	movl	$8, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L4
	leaq	.LC1(%rip), %rsi
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	*fopen@GOTPCREL(%rip)
	movq	%rax, (%rbx)
	testq	%rax, %rax
	je	.L5
	addq	$8, %rsp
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
	.type	storage_create.cold, @function
storage_create.cold:
.LFSB22:
.L4:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC0(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L5:
	leaq	.LC2(%rip), %rdi
	call	*perror@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE22:
	.text
	.size	storage_create, .-storage_create
	.section	.text.unlikely
	.size	storage_create.cold, .-storage_create.cold
.LCOLDE3:
	.text
.LHOTE3:
	.p2align 4
	.globl	storage_add_entry
	.type	storage_add_entry, @function
storage_add_entry:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	imulq	$1000, %rsi, %rsi
	movq	%rdi, %rbx
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdx, 8(%rsp)
	movq	(%rdi), %rcx
	movl	$1, %edx
	leaq	16(%rsp), %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsi, 16(%rsp)
	movl	$8, %esi
	call	*fwrite@GOTPCREL(%rip)
	movq	(%rbx), %rcx
	leaq	8(%rsp), %rdi
	movl	$1, %edx
	movl	$8, %esi
	call	*fwrite@GOTPCREL(%rip)
	movq	(%rbx), %rdi
	call	*fflush@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.size	storage_add_entry, .-storage_add_entry
	.section	.rodata.str1.1
.LC4:
	.string	"r+b"
	.text
	.p2align 4
	.globl	storage_query
	.type	storage_query, @function
storage_query:
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	.cfi_offset 15, -24
	movq	%rdx, %r15
	pushq	%r14
	pushq	%r13
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	movq	%rsi, %r13
	leaq	.LC4(%rip), %rsi
	pushq	%r12
	pushq	%rbx
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rcx, %rbx
	subq	$40, %rsp
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	call	*fopen@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L25
	testq	%r15, %r15
	movq	%rax, %r12
	setne	%r14b
	testq	%rbx, %rbx
	setne	%al
	andl	%eax, %r14d
	movq	%rsp, %rax
	cmpq	%rax, %rsp
	je	.L16
.L30:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rax, %rsp
	jne	.L30
.L16:
	subq	$2048, %rsp
	orq	$0, 2040(%rsp)
	movq	%rsp, %rax
	movq	%rax, -72(%rbp)
	addq	$16, %rax
	movq	%rax, -80(%rbp)
	.p2align 4,,10
	.p2align 3
.L23:
	movq	-72(%rbp), %rdi
	movq	%r12, %rcx
	movl	$256, %edx
	movl	$8, %esi
	call	*fread@GOTPCREL(%rip)
	cmpq	$1, %rax
	jbe	.L18
	leaq	-16(,%rax,8), %r10
	movq	-80(%rbp), %rax
	movq	0(%r13), %rdi
	andq	$-16, %r10
	movq	16(%r13), %rsi
	movq	-72(%rbp), %rdx
	addq	%rax, %r10
	.p2align 4,,10
	.p2align 3
.L20:
	movq	8(%rdx), %r11
	movl	$1, %eax
	testb	%r14b, %r14b
	je	.L19
	movq	(%rdx), %rcx
	cmpq	%rcx, %rbx
	setnb	%al
	cmpq	%r15, %rcx
	setnb	%cl
	andl	%ecx, %eax
.L19:
	xorl	%ecx, %ecx
	cmpq	$1, %r11
	sete	%cl
	andq	%rax, %rcx
	addq	%rcx, %rdi
	xorl	%ecx, %ecx
	cmpq	$2, %r11
	sete	%cl
	addq	$16, %rdx
	andq	%rcx, %rax
	addq	%rax, %rsi
	cmpq	%r10, %rdx
	jne	.L20
	movq	%rdi, 0(%r13)
	movq	%rsi, 16(%r13)
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L18:
	testq	%rax, %rax
	jne	.L23
	movq	%r12, %rdi
	call	*fclose@GOTPCREL(%rip)
	movl	$1, %eax
.L13:
	movq	-56(%rbp), %rdx
	subq	%fs:40, %rdx
	jne	.L31
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L31:
	.cfi_restore_state
	call	*__stack_chk_fail@GOTPCREL(%rip)
.L25:
	xorl	%eax, %eax
	jmp	.L13
	.cfi_endproc
.LFE24:
	.size	storage_query, .-storage_query
	.p2align 4
	.globl	storage_destroy
	.type	storage_destroy, @function
storage_destroy:
.LFB25:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	je	.L38
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L34
	call	*fclose@GOTPCREL(%rip)
.L34:
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	jmp	*free@GOTPCREL(%rip)
	.p2align 4,,10
	.p2align 3
.L38:
	ret
	.cfi_endproc
.LFE25:
	.size	storage_destroy, .-storage_destroy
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
