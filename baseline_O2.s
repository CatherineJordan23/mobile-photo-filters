	.file	"baseline.c"
	.text
	.p2align 4
	.def	fscanf;	.scl	3;	.type	32;	.endef
	.seh_proc	fscanf
fscanf:
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%r8, 80(%rsp)
	leaq	80(%rsp), %r8
	movq	%r9, 88(%rsp)
	movq	%r8, 40(%rsp)
	call	__mingw_vfscanf
	addq	$56, %rsp
	ret
	.seh_endproc
	.p2align 4
	.def	printf;	.scl	3;	.type	32;	.endef
	.seh_proc	printf
printf:
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	leaq	88(%rsp), %rbx
	movq	%rdx, 88(%rsp)
	movq	%rcx, %r12
	movl	$1, %ecx
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	movq	%rbx, 40(%rsp)
	call	*__imp___acrt_iob_func(%rip)
	movq	%rbx, %r8
	movq	%r12, %rdx
	movq	%rax, %rcx
	call	__mingw_vfprintf
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	ret
	.seh_endproc
	.p2align 4
	.def	fprintf;	.scl	3;	.type	32;	.endef
	.seh_proc	fprintf
fprintf:
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%r8, 80(%rsp)
	leaq	80(%rsp), %r8
	movq	%r9, 88(%rsp)
	movq	%r8, 40(%rsp)
	call	__mingw_vfprintf
	addq	$56, %rsp
	ret
	.seh_endproc
	.p2align 4
	.def	freeImage.part.0;	.scl	3;	.type	32;	.endef
	.seh_proc	freeImage.part.0
freeImage.part.0:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	4(%rcx), %eax
	movq	%rcx, %rsi
	testl	%eax, %eax
	jle	.L6
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L7:
	movq	8(%rsi), %rax
	movq	(%rax,%rbx,8), %rcx
	addq	$1, %rbx
	call	free
	cmpl	%ebx, 4(%rsi)
	jg	.L7
.L6:
	movq	8(%rsi), %rcx
	call	free
	movq	$0, 8(%rsi)
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.p2align 4
	.globl	clamp
	.def	clamp;	.scl	2;	.type	32;	.endef
	.seh_proc	clamp
clamp:
	.seh_endprologue
	movl	$255, %eax
	movl	$0, %edx
	cmpl	$255, %ecx
	cmovle	%ecx, %eax
	testl	%eax, %eax
	cmovs	%edx, %eax
	ret
	.seh_endproc
	.p2align 4
	.globl	allocateImage
	.def	allocateImage;	.scl	2;	.type	32;	.endef
	.seh_proc	allocateImage
allocateImage:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movslq	%edx, %rbx
	movq	%rcx, %r12
	movl	%r8d, %esi
	testl	%ebx, %ebx
	jle	.L26
	testl	%r8d, %r8d
	jle	.L26
	movl	%ebx, (%rcx)
	movslq	%r8d, %rcx
	movl	%r8d, 4(%r12)
	salq	$3, %rcx
	call	malloc
	movq	%rax, 8(%r12)
	movq	%rax, %rdi
	testq	%rax, %rax
	je	.L26
	leaq	(%rbx,%rbx,2), %rbp
	xorl	%ebx, %ebx
	salq	$2, %rbp
	.p2align 4,,10
	.p2align 3
.L18:
	movq	%rbp, %rcx
	call	malloc
	movq	%rax, (%rdi,%rbx,8)
	testq	%rax, %rax
	je	.L27
	addq	$1, %rbx
	cmpl	%ebx, %esi
	jg	.L18
	movl	$1, %eax
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L27:
	testl	%ebx, %ebx
	je	.L16
	leal	-1(%rbx), %esi
	xorl	%ebx, %ebx
	salq	$3, %rsi
	jmp	.L17
.L28:
	movq	8(%r12), %rdi
	addq	$8, %rbx
.L17:
	movq	(%rdi,%rbx), %rcx
	call	free
	cmpq	%rbx, %rsi
	jne	.L28
.L16:
	movq	8(%r12), %rcx
	call	free
	movq	$0, 8(%r12)
.L26:
	xorl	%eax, %eax
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "r\0"
	.align 8
.LC1:
	.ascii "Error: Could not open input image.\12\0"
.LC2:
	.ascii "%2s\0"
	.align 8
.LC3:
	.ascii "Error: Only P3 PPM images are supported.\12\0"
.LC4:
	.ascii "%d %d %d\0"
	.align 8
.LC5:
	.ascii "Error: Invalid image dimensions or color range.\12\0"
	.align 8
.LC6:
	.ascii "Error: Memory allocation failed.\12\0"
.LC7:
	.ascii "Error: Invalid pixel data.\12\0"
	.text
	.p2align 4
	.globl	readImage
	.def	readImage;	.scl	2;	.type	32;	.endef
	.seh_proc	readImage
readImage:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	%rdx, %rsi
	leaq	.LC0(%rip), %rdx
	call	fopen
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L53
	leaq	49(%rsp), %rbx
	leaq	.LC2(%rip), %rdx
	movq	%rax, %rcx
	movq	%rbx, %r8
	call	fscanf
	cmpl	$1, %eax
	jne	.L32
	cmpb	$80, 49(%rsp)
	je	.L54
.L32:
	leaq	.LC3(%rip), %rcx
	xorl	%r13d, %r13d
	call	printf
	movq	%r12, %rcx
	call	fclose
.L29:
	movl	%r13d, %eax
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	cmpb	$51, 50(%rsp)
	jne	.L32
	movzbl	51(%rsp), %r13d
	testl	%r13d, %r13d
	jne	.L32
	leaq	60(%rsp), %rax
	leaq	56(%rsp), %r9
	movq	%r12, %rcx
	movq	%rax, 32(%rsp)
	leaq	52(%rsp), %r8
	leaq	.LC4(%rip), %rdx
	call	fscanf
	cmpl	$3, %eax
	jne	.L35
	movl	52(%rsp), %edx
	testl	%edx, %edx
	jle	.L35
	movl	56(%rsp), %r8d
	testl	%r8d, %r8d
	jle	.L35
	cmpl	$255, 60(%rsp)
	je	.L36
.L35:
	leaq	.LC5(%rip), %rcx
	call	printf
	movq	%r12, %rcx
	call	fclose
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L53:
	leaq	.LC1(%rip), %rcx
	xorl	%r13d, %r13d
	call	printf
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L36:
	movq	%rsi, %rcx
	call	allocateImage
	testl	%eax, %eax
	je	.L37
	movl	56(%rsp), %ecx
	testl	%ecx, %ecx
	jle	.L39
	xorl	%r15d, %r15d
	leaq	.LC4(%rip), %r14
.L38:
	movl	52(%rsp), %eax
	testl	%eax, %eax
	jle	.L47
	leaq	0(,%r15,8), %rbp
	xorl	%edi, %edi
	jmp	.L45
	.p2align 4,,10
	.p2align 3
.L55:
	cmpl	$255, 4(%rbx)
	ja	.L40
	cmpl	$255, 8(%rbx)
	ja	.L40
	addq	$1, %rdi
	cmpl	%edi, 52(%rsp)
	jle	.L47
.L45:
	movq	8(%rsi), %rdx
	leaq	(%rdi,%rdi,2), %rax
	movq	%r12, %rcx
	movq	(%rdx,%rbp), %rdx
	leaq	(%rdx,%rax,4), %rbx
	movq	%r14, %rdx
	leaq	8(%rbx), %rax
	leaq	4(%rbx), %r9
	movq	%rbx, %r8
	movq	%rax, 32(%rsp)
	call	fscanf
	cmpl	$3, %eax
	jne	.L40
	cmpl	$255, (%rbx)
	jbe	.L55
.L40:
	leaq	.LC7(%rip), %rcx
	call	printf
	movq	%r12, %rcx
	call	fclose
	movq	8(%rsi), %rcx
	testq	%rcx, %rcx
	je	.L29
	movl	4(%rsi), %edx
	testl	%edx, %edx
	jle	.L42
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L44:
	movq	(%rcx,%rbx,8), %rcx
	addq	$1, %rbx
	call	free
	cmpl	%ebx, 4(%rsi)
	movq	8(%rsi), %rcx
	jg	.L44
.L42:
	call	free
	movq	$0, 8(%rsi)
	jmp	.L29
.L37:
	leaq	.LC6(%rip), %rcx
	xorl	%r13d, %r13d
	call	printf
	movq	%r12, %rcx
	call	fclose
	jmp	.L29
.L47:
	addq	$1, %r15
	cmpl	%r15d, 56(%rsp)
	jg	.L38
.L39:
	movq	%r12, %rcx
	movl	$1, %r13d
	call	fclose
	jmp	.L29
	.seh_endproc
	.p2align 4
	.globl	copyImage
	.def	copyImage;	.scl	2;	.type	32;	.endef
	.seh_proc	copyImage
copyImage:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movslq	4(%rcx), %rax
	movq	%rcx, %rbx
	movq	%rdx, %rsi
	testl	%eax, %eax
	jle	.L56
	movl	(%rcx), %edi
	leaq	0(,%rax,8), %r11
	xorl	%r10d, %r10d
	leal	-1(%rdi), %eax
	leaq	3(%rax,%rax,2), %r9
	salq	$2, %r9
	.p2align 4,,10
	.p2align 3
.L58:
	testl	%edi, %edi
	jle	.L61
	movq	8(%rbx), %rax
	movq	(%rax,%r10), %rcx
	movq	8(%rsi), %rax
	movq	(%rax,%r10), %rdx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L59:
	movq	(%rcx,%rax), %r8
	movq	%r8, (%rdx,%rax)
	movl	8(%rcx,%rax), %r8d
	movl	%r8d, 8(%rdx,%rax)
	addq	$12, %rax
	cmpq	%r9, %rax
	jne	.L59
.L61:
	addq	$8, %r10
	cmpq	%r10, %r11
	jne	.L58
.L56:
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC8:
	.ascii "blur\0"
	.text
	.p2align 4
	.globl	applyFilter
	.def	applyFilter;	.scl	2;	.type	32;	.endef
	.seh_proc	applyFilter
applyFilter:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	%rcx, 144(%rsp)
	movq	%rdx, 152(%rsp)
	movq	%r8, 160(%rsp)
	call	copyImage
	movq	144(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 40(%rsp)
	subl	$1, %eax
	movl	%eax, 60(%rsp)
	cmpl	$1, %eax
	jle	.L63
	movq	144(%rsp), %rax
	movl	$1, 56(%rsp)
	movq	$8, 48(%rsp)
	movl	(%rax), %eax
	movl	%eax, 40(%rsp)
	subl	$1, %eax
	movl	%eax, 44(%rsp)
	.p2align 4,,10
	.p2align 3
.L65:
	cmpl	$1, 44(%rsp)
	jle	.L72
	movq	152(%rsp), %rax
	movq	48(%rsp), %rsi
	movl	$12, %ebp
	movl	$1, 40(%rsp)
	movq	8(%rax), %rax
	movq	(%rax,%rsi), %r13
	movq	144(%rsp), %rax
	addq	8(%rax), %rsi
	movq	%rsi, %r12
	.p2align 4,,10
	.p2align 3
.L74:
	movq	160(%rsp), %rsi
	leaq	.LC8(%rip), %rdi
	movl	$5, %ecx
	repz cmpsb
	movq	$-1, %rdi
	seta	%r14b
	sbbb	$0, %r14b
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movsbl	%r14b, %r14d
.L73:
	movq	(%r12,%rdi,8), %rax
	movl	%edi, %ebx
	movl	$-1, %ecx
	addq	%rbp, %rax
.L69:
	movl	-12(%rax), %r15d
	movl	-8(%rax), %r11d
	movl	-4(%rax), %esi
	testl	%r14d, %r14d
	jne	.L66
	addl	%r15d, %r8d
	addl	%r11d, %r9d
	addl	%esi, %r10d
.L67:
	addl	$1, %ecx
	addq	$12, %rax
	cmpl	$2, %ecx
	jne	.L69
	addq	$1, %rdi
	cmpq	$2, %rdi
	jne	.L73
	testl	%r14d, %r14d
	jne	.L71
	movslq	%r8d, %rax
	movl	%r8d, %edx
	imulq	$954437177, %rax, %rax
	sarl	$31, %edx
	sarq	$33, %rax
	subl	%edx, %eax
	movl	%r9d, %edx
	movl	%eax, %r8d
	movslq	%r9d, %rax
	sarl	$31, %edx
	imulq	$954437177, %rax, %rax
	sarq	$33, %rax
	subl	%edx, %eax
	movl	%r10d, %edx
	movl	%eax, %r9d
	movslq	%r10d, %rax
	sarl	$31, %edx
	imulq	$954437177, %rax, %rax
	sarq	$33, %rax
	subl	%edx, %eax
	movl	%eax, %r10d
.L71:
	movl	$255, %eax
	cmpl	$255, %r8d
	movl	$0, %ebx
	cmovg	%eax, %r8d
	testl	%r8d, %r8d
	cmovs	%ebx, %r8d
	cmpl	$255, %r9d
	cmovg	%eax, %r9d
	movl	%r8d, 0(%r13,%rbp)
	testl	%r9d, %r9d
	cmovs	%ebx, %r9d
	cmpl	$255, %r10d
	cmovg	%eax, %r10d
	movl	%r9d, 4(%r13,%rbp)
	testl	%r10d, %r10d
	cmovs	%ebx, %r10d
	addl	$1, 40(%rsp)
	movl	40(%rsp), %eax
	movl	%r10d, 8(%r13,%rbp)
	addq	$12, %rbp
	cmpl	%eax, 44(%rsp)
	jne	.L74
.L72:
	addl	$1, 56(%rsp)
	movl	56(%rsp), %eax
	addq	$8, 48(%rsp)
	cmpl	60(%rsp), %eax
	jne	.L65
.L63:
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L66:
	movl	%ebx, %edx
	orl	%ecx, %edx
	cmpl	$1, %edx
	sbbl	%edx, %edx
	andl	$10, %edx
	subl	$1, %edx
	imull	%edx, %r15d
	imull	%edx, %r11d
	imull	%esi, %edx
	addl	%r15d, %r8d
	addl	%r11d, %r9d
	addl	%edx, %r10d
	jmp	.L67
	.seh_endproc
	.section .rdata,"dr"
.LC9:
	.ascii "w\0"
	.align 8
.LC10:
	.ascii "Error: Could not create output image.\12\0"
.LC11:
	.ascii "P3\12%d %d\12"
	.ascii "255\12\0"
.LC12:
	.ascii "%d %d %d\12\0"
	.text
	.p2align 4
	.globl	writeImage
	.def	writeImage;	.scl	2;	.type	32;	.endef
	.seh_proc	writeImage
writeImage:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rdx, %rsi
	leaq	.LC9(%rip), %rdx
	call	fopen
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L89
	movl	4(%rsi), %r9d
	movl	(%rsi), %r8d
	movq	%rax, %rcx
	xorl	%r12d, %r12d
	leaq	.LC11(%rip), %rdx
	leaq	.LC12(%rip), %rbp
	call	fprintf
	movl	4(%rsi), %edx
	testl	%edx, %edx
	jle	.L81
	.p2align 4,,10
	.p2align 3
.L80:
	movl	(%rsi), %eax
	leaq	0(,%r12,8), %rdi
	xorl	%ebx, %ebx
	testl	%eax, %eax
	jle	.L84
	.p2align 4,,10
	.p2align 3
.L82:
	movq	8(%rsi), %rax
	leaq	(%rbx,%rbx,2), %rdx
	movq	%r13, %rcx
	addq	$1, %rbx
	movq	(%rax,%rdi), %rax
	leaq	(%rax,%rdx,4), %rax
	movl	8(%rax), %edx
	movl	4(%rax), %r9d
	movl	%edx, 32(%rsp)
	movl	(%rax), %r8d
	movq	%rbp, %rdx
	call	fprintf
	cmpl	%ebx, (%rsi)
	jg	.L82
.L84:
	addq	$1, %r12
	cmpl	%r12d, 4(%rsi)
	jg	.L80
.L81:
	movq	%r13, %rcx
	call	fclose
	movl	$1, %eax
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L89:
	leaq	.LC10(%rip), %rcx
	call	printf
	xorl	%eax, %eax
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.seh_endproc
	.p2align 4
	.globl	freeImage
	.def	freeImage;	.scl	2;	.type	32;	.endef
	.seh_proc	freeImage
freeImage:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movq	%rcx, %rsi
	movq	8(%rcx), %rcx
	testq	%rcx, %rcx
	je	.L90
	movl	4(%rsi), %eax
	testl	%eax, %eax
	jle	.L92
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L94:
	movq	(%rcx,%rbx,8), %rcx
	addq	$1, %rbx
	call	free
	cmpl	%ebx, 4(%rsi)
	movq	8(%rsi), %rcx
	jg	.L94
.L92:
	call	free
	movq	$0, 8(%rsi)
.L90:
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
	.align 8
.LC13:
	.ascii "Usage: ./baseline input.ppm output.ppm blur|sharpen\12\0"
.LC14:
	.ascii "sharpen\0"
	.align 8
.LC15:
	.ascii "Error: Filter must be blur or sharpen.\12\0"
	.align 8
.LC16:
	.ascii "Error: Output memory allocation failed. \12\0"
.LC17:
	.ascii "Filter: %s\12\0"
.LC18:
	.ascii "Image size: %d x %d\12\0"
	.align 8
.LC20:
	.ascii "Processing time: %.6f seconds\12\0"
.LC21:
	.ascii "Output saved to: %s\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movl	%ecx, %esi
	movq	%rdx, %rbx
	call	__main
	cmpl	$4, %esi
	jne	.L118
	movq	24(%rbx), %r8
	movl	$5, %ecx
	leaq	.LC8(%rip), %rdi
	movq	%r8, %rsi
	repz cmpsb
	seta	%al
	sbbb	$0, %al
	testb	%al, %al
	je	.L101
	leaq	.LC14(%rip), %rdx
	movq	%r8, %rcx
	call	strcmp
	testl	%eax, %eax
	jne	.L119
.L101:
	leaq	32(%rsp), %r12
	movq	8(%rbx), %rcx
	movq	$0, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	%r12, %rdx
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	call	readImage
	testl	%eax, %eax
	jne	.L102
.L116:
	cmpq	$0, 40(%rsp)
	je	.L117
	movq	%r12, %rcx
	call	freeImage.part.0
	movl	$1, %eax
.L98:
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%r12
	popq	%r13
	ret
.L102:
	leaq	48(%rsp), %r13
	movl	36(%rsp), %r8d
	movl	32(%rsp), %edx
	movq	%r13, %rcx
	call	allocateImage
	testl	%eax, %eax
	je	.L120
	call	clock
	movq	24(%rbx), %r8
	movq	%r13, %rdx
	movq	%r12, %rcx
	movl	%eax, %edi
	call	applyFilter
	call	clock
	movq	16(%rbx), %rcx
	movq	%r13, %rdx
	movl	%eax, %esi
	call	writeImage
	testl	%eax, %eax
	jne	.L106
	cmpq	$0, 40(%rsp)
	je	.L107
	movq	%r12, %rcx
	call	freeImage.part.0
.L107:
	cmpq	$0, 56(%rsp)
	je	.L117
	movq	%r13, %rcx
	call	freeImage.part.0
.L117:
	movl	$1, %eax
	jmp	.L98
.L118:
	leaq	.LC13(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L98
.L120:
	leaq	.LC16(%rip), %rcx
	call	printf
	jmp	.L116
.L119:
	leaq	.LC15(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L98
.L106:
	movq	24(%rbx), %rdx
	leaq	.LC17(%rip), %rcx
	call	printf
	movl	36(%rsp), %r8d
	movl	32(%rsp), %edx
	leaq	.LC18(%rip), %rcx
	call	printf
	movl	%esi, %eax
	pxor	%xmm1, %xmm1
	leaq	.LC20(%rip), %rcx
	subl	%edi, %eax
	cvtsi2sdl	%eax, %xmm1
	divsd	.LC19(%rip), %xmm1
	movq	%xmm1, %rdx
	call	printf
	movq	16(%rbx), %rdx
	leaq	.LC21(%rip), %rcx
	call	printf
	cmpq	$0, 40(%rsp)
	je	.L108
	movq	%r12, %rcx
	call	freeImage.part.0
.L108:
	cmpq	$0, 56(%rsp)
	je	.L109
	movq	%r13, %rcx
	call	freeImage.part.0
	xorl	%eax, %eax
	jmp	.L98
.L109:
	xorl	%eax, %eax
	jmp	.L98
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC19:
	.long	0
	.long	1083129856
	.ident	"GCC: (tdm64-1) 10.3.0"
	.def	__mingw_vfscanf;	.scl	2;	.type	32;	.endef
	.def	__mingw_vfprintf;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
	.def	malloc;	.scl	2;	.type	32;	.endef
	.def	fopen;	.scl	2;	.type	32;	.endef
	.def	fclose;	.scl	2;	.type	32;	.endef
	.def	strcmp;	.scl	2;	.type	32;	.endef
	.def	clock;	.scl	2;	.type	32;	.endef
