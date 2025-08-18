	.file	"db.s"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Out of memory\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"Memory allocation failed for data array\n"
	.text
	.p2align 4
	.globl	db_create
	.type	db_create, @function
db_create:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	movl	$24, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.L6
	movq	%rbp, 8(%rax)
	leaq	0(,%rbp,8), %rdi
	movq	%rax, %rbx
	movq	$0, 16(%rax)
	call	*malloc@GOTPCREL(%rip)
	movq	%rax, (%rbx)
	testq	%rax, %rax
	je	.L7
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	movq	stderr(%rip), %rcx
	leaq	.LC0(%rip), %rdi
	movl	$14, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
.L7:
	movq	stderr(%rip), %rcx
	leaq	.LC1(%rip), %rdi
	movl	$40, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE22:
	.size	db_create, .-db_create
	.section	.rodata.str1.1
.LC2:
	.string	"Memory reallocation failed\n"
	.text
	.p2align 4
	.globl	db_add
	.type	db_add, @function
db_add:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	16(%rdi), %rdx
	movq	(%rdi), %rdi
	cmpq	8(%rbx), %rdx
	je	.L12
.L9:
	imulq	$1000, %rbp, %rsi
	leaq	1(%rdx), %rax
	movq	%rax, 16(%rbx)
	movq	%rsi, (%rdi,%rdx,8)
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
.L12:
	.cfi_restore_state
	leaq	(%rdx,%rdx), %rax
	salq	$4, %rdx
	movq	%rax, 8(%rbx)
	movq	%rdx, %rsi
	call	*realloc@GOTPCREL(%rip)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	testq	%rax, %rax
	je	.L10
	movq	16(%rbx), %rdx
	jmp	.L9
.L10:
	movq	stderr(%rip), %rcx
	leaq	.LC2(%rip), %rdi
	movl	$27, %edx
	movl	$1, %esi
	call	*fwrite@GOTPCREL(%rip)
	movl	$1, %edi
	call	*exit@GOTPCREL(%rip)
	.cfi_endproc
.LFE23:
	.size	db_add, .-db_add
	.p2align 4
	.globl	db_query
	.type	db_query, @function
db_query:
.LFB24:
	.cfi_startproc
	endbr64
	testq	%rsi, %rsi
	movq	%rdx, %rcx
	setg	%al
	cmpq	%rdx, %rsi
	setl	%dl
	andl	%edx, %eax
	testq	%rcx, %rcx
	setg	%dl
	andl	%edx, %eax
	movq	16(%rdi), %rdx
	testq	%rdx, %rdx
	je	.L13
	testb	%al, %al
	je	.L13
	leaq	-1(%rdx), %rax
	movq	(%rdi), %r8
	cmpq	$6, %rax
	jbe	.L22
	movq	%rdx, %rdi
	movabsq	$-9223372036854775808, %r9
	vmovq	%rsi, %xmm7
	movq	%r8, %rax
	vmovq	%r9, %xmm6
	shrq	$3, %rdi
	vmovq	%rcx, %xmm4
	vpxor	%xmm3, %xmm3, %xmm3
	vpbroadcastq	%xmm6, %ymm5
	salq	$6, %rdi
	vpbroadcastq	%xmm7, %ymm6
	vpbroadcastq	%xmm4, %ymm4
	vpbroadcastq	.LC7(%rip), %ymm7
	addq	%r8, %rdi
	vpsubq	%ymm5, %ymm6, %ymm6
	vmovdqa	%ymm3, %ymm2
	vpsubq	%ymm5, %ymm4, %ymm4
	.p2align 4,,10
	.p2align 3
.L17:
	vmovdqu	32(%rax), %ymm1
	addq	$64, %rax
	vpsubq	%ymm5, %ymm1, %ymm0
	vmovdqu	-64(%rax), %ymm1
	vpcmpgtq	%ymm0, %ymm6, %ymm8
	vpcmpgtq	%ymm4, %ymm0, %ymm0
	vpsubq	%ymm5, %ymm1, %ymm1
	vpcmpeqq	%ymm2, %ymm0, %ymm0
	vpcmpeqq	%ymm2, %ymm8, %ymm8
	vpand	%ymm0, %ymm8, %ymm8
	vpcmpgtq	%ymm1, %ymm6, %ymm0
	vpcmpgtq	%ymm4, %ymm1, %ymm1
	vpand	%ymm7, %ymm8, %ymm8
	vpcmpeqq	%ymm2, %ymm0, %ymm0
	vpcmpeqq	%ymm2, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm0
	vpand	%ymm7, %ymm0, %ymm0
	vperm2i128	$32, %ymm8, %ymm0, %ymm1
	vperm2i128	$49, %ymm8, %ymm0, %ymm0
	vpshufd	$216, %ymm1, %ymm1
	vpshufd	$216, %ymm0, %ymm0
	vpunpcklqdq	%ymm0, %ymm1, %ymm0
	vpmovsxdq	%xmm0, %ymm1
	vextracti128	$0x1, %ymm0, %xmm0
	vpmovsxdq	%xmm0, %ymm0
	vpaddq	%ymm0, %ymm1, %ymm0
	vpaddq	%ymm0, %ymm3, %ymm3
	cmpq	%rax, %rdi
	jne	.L17
	vmovdqa	%xmm3, %xmm2
	vextracti128	$0x1, %ymm3, %xmm3
	movq	%rdx, %rdi
	vpaddq	%xmm3, %xmm2, %xmm2
	andq	$-8, %rdi
	vpsrldq	$8, %xmm2, %xmm0
	vpaddq	%xmm0, %xmm2, %xmm0
	vmovq	%xmm0, %rax
	testb	$7, %dl
	je	.L36
	vzeroupper
.L16:
	movq	%rdx, %r9
	subq	%rdi, %r9
	leaq	-1(%r9), %r10
	cmpq	$2, %r10
	jbe	.L20
	leaq	(%r8,%rdi,8), %rax
	vmovq	%rsi, %xmm4
	vmovq	%rcx, %xmm5
	movq	%r9, %r10
	vmovdqu	(%rax), %xmm1
	vmovdqu	16(%rax), %xmm3
	movabsq	$-9223372036854775808, %rax
	vpunpcklqdq	%xmm4, %xmm4, %xmm0
	vmovq	%rax, %xmm7
	vpunpcklqdq	%xmm5, %xmm5, %xmm5
	vpxor	%xmm6, %xmm6, %xmm6
	movl	$1, %eax
	vpunpcklqdq	%xmm7, %xmm7, %xmm7
	andq	$-4, %r10
	vpsubq	%xmm7, %xmm0, %xmm0
	vpsubq	%xmm7, %xmm3, %xmm3
	addq	%r10, %rdi
	andl	$3, %r9d
	vpsubq	%xmm7, %xmm5, %xmm5
	vpsubq	%xmm7, %xmm1, %xmm1
	vpcmpgtq	%xmm3, %xmm0, %xmm4
	vpcmpgtq	%xmm1, %xmm0, %xmm0
	vpcmpgtq	%xmm5, %xmm1, %xmm1
	vpcmpgtq	%xmm5, %xmm3, %xmm3
	vpcmpeqq	%xmm6, %xmm4, %xmm4
	vpcmpeqq	%xmm6, %xmm1, %xmm1
	vpcmpeqq	%xmm6, %xmm0, %xmm0
	vpcmpeqq	%xmm6, %xmm3, %xmm3
	vpand	%xmm1, %xmm0, %xmm0
	vmovq	%rax, %xmm1
	vpunpcklqdq	%xmm1, %xmm1, %xmm1
	vpand	%xmm3, %xmm4, %xmm3
	vpand	%xmm1, %xmm0, %xmm0
	vpand	%xmm1, %xmm3, %xmm1
	vshufps	$136, %xmm1, %xmm0, %xmm0
	vpmovsxdq	%xmm0, %xmm1
	vpsrldq	$8, %xmm0, %xmm0
	vpmovsxdq	%xmm0, %xmm0
	vpaddq	%xmm0, %xmm1, %xmm0
	vpaddq	%xmm2, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	je	.L25
.L20:
	movq	(%r8,%rdi,8), %r9
	leaq	0(,%rdi,8), %r10
	cmpq	%rsi, %r9
	setnb	%r11b
	cmpq	%r9, %rcx
	setnb	%r9b
	movzbl	%r9b, %r9d
	andq	%r11, %r9
	addq	%r9, %rax
	leaq	1(%rdi), %r9
	cmpq	%rdx, %r9
	jnb	.L25
	movq	8(%r8,%r10), %r9
	cmpq	%rsi, %r9
	setnb	%r11b
	cmpq	%r9, %rcx
	setnb	%r9b
	addq	$2, %rdi
	movzbl	%r9b, %r9d
	andq	%r11, %r9
	addq	%rax, %r9
	cmpq	%rdx, %rdi
	jnb	.L26
	movq	16(%r8,%r10), %rax
	cmpq	%rsi, %rax
	setnb	%sil
	xorl	%edx, %edx
	cmpq	%rax, %rcx
	setnb	%dl
	andq	%rsi, %rdx
	addq	%r9, %rdx
.L13:
	movq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%rax, %rdx
	movq	%rdx, %rax
	ret
.L36:
	movq	%rax, %rdx
	vzeroupper
	jmp	.L13
.L22:
	vpxor	%xmm2, %xmm2, %xmm2
	xorl	%edi, %edi
	xorl	%eax, %eax
	jmp	.L16
.L26:
	movq	%r9, %rdx
	jmp	.L13
	.cfi_endproc
.LFE24:
	.size	db_query, .-db_query
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.quad	1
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
