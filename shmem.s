	.file	"shmem.s"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"ERROR: Could not open shared memory"
	.align 8
.LC1:
	.string	"ERROR: Could not set size of shared memory"
	.align 8
.LC2:
	.string	"ERROR: Could not map shared memory"
	.text
	.p2align 4
	.globl	shmem_create
	.type	shmem_create, @function
shmem_create:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%eax, %eax
	movq	%rsi, %rbp
	movl	$384, %edx
	movl	$66, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*open@GOTPCREL(%rip)
	cmpl	$-1, %eax
	je	.L8
	movq	%rbp, %rsi
	movl	%eax, %edi
	movl	%eax, %ebx
	call	*ftruncate@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.L9
	xorl	%r9d, %r9d
	xorl	%edi, %edi
	movl	%ebx, %r8d
	movl	$1, %ecx
	movl	$3, %edx
	movq	%rbp, %rsi
	call	*mmap@GOTPCREL(%rip)
	cmpq	$-1, %rax
	je	.L10
	movq	%rbp, %rdx
	xorl	%esi, %esi
	movq	%rax, %rdi
	call	*memset@GOTPCREL(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdi
	call	*puts@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L10:
	leaq	.LC2(%rip), %rdi
.L6:
	call	*puts@GOTPCREL(%rip)
	movl	%ebx, %edi
	call	*close@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L9:
	leaq	.LC1(%rip), %rdi
	jmp	.L6
	.cfi_endproc
.LFE22:
	.size	shmem_create, .-shmem_create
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
