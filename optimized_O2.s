	.file	"optimized.c"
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
	.globl	getIndex
	.def	getIndex;	.scl	2;	.type	32;	.endef
	.seh_proc	getIndex
getIndex:
	.seh_endprologue
	movslq	%r8d, %rax
	movslq	%edx, %rdx
	imulq	%rax, %rdx
	movslq	%ecx, %rax
	addq	%rdx, %rax
	ret
	.seh_endproc
	.p2align 4
	.globl	allocateImage
	.def	allocateImage;	.scl	2;	.type	32;	.endef
	.seh_proc	allocateImage
allocateImage:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	$0, (%rcx)
	movq	%rcx, %rbx
	movl	%edx, %esi
	movl	%r8d, %edi
	movq	$0, 8(%rcx)
	testl	%edx, %edx
	jle	.L11
	testl	%r8d, %r8d
	jle	.L11
	movslq	%edx, %rax
	movslq	%r8d, %rdx
	imulq	%rdx, %rax
	movabsq	$1537228672809129301, %rdx
	cmpq	%rdx, %rax
	jbe	.L15
.L11:
	xorl	%eax, %eax
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	leaq	(%rax,%rax,2), %rcx
	salq	$2, %rcx
	call	malloc
	movq	%rax, 8(%rbx)
	testq	%rax, %rax
	je	.L11
	movl	$1, %eax
	movl	%esi, (%rbx)
	movl	%edi, 4(%rbx)
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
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
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rdx, %rsi
	leaq	.LC0(%rip), %rdx
	call	fopen
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L32
	leaq	49(%rsp), %rbx
	leaq	.LC2(%rip), %rdx
	movq	%rax, %rcx
	movq	%rbx, %r8
	call	fscanf
	cmpl	$1, %eax
	jne	.L19
	cmpb	$80, 49(%rsp)
	je	.L33
.L19:
	leaq	.LC3(%rip), %rcx
	xorl	%r13d, %r13d
	call	printf
	movq	%r12, %rcx
	call	fclose
.L16:
	movl	%r13d, %eax
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	cmpb	$51, 50(%rsp)
	jne	.L19
	movzbl	51(%rsp), %r13d
	testl	%r13d, %r13d
	jne	.L19
	leaq	60(%rsp), %rax
	leaq	56(%rsp), %r9
	movq	%r12, %rcx
	movq	%rax, 32(%rsp)
	leaq	52(%rsp), %r8
	leaq	.LC4(%rip), %rdx
	call	fscanf
	cmpl	$3, %eax
	jne	.L22
	movl	52(%rsp), %edi
	testl	%edi, %edi
	jle	.L22
	movl	56(%rsp), %r14d
	testl	%r14d, %r14d
	jle	.L22
	cmpl	$255, 60(%rsp)
	je	.L23
.L22:
	leaq	.LC5(%rip), %rcx
	call	printf
	movq	%r12, %rcx
	call	fclose
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L32:
	leaq	.LC1(%rip), %rcx
	xorl	%r13d, %r13d
	call	printf
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L23:
	movslq	%r14d, %rdx
	movslq	%edi, %rax
	movq	$0, (%rsi)
	imulq	%rdx, %rax
	movq	$0, 8(%rsi)
	movabsq	$1537228672809129301, %rdx
	cmpq	%rdx, %rax
	ja	.L24
	leaq	(%rax,%rax,2), %rbp
	salq	$2, %rbp
	movq	%rbp, %rcx
	call	malloc
	movq	%rax, 8(%rsi)
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L24
	movl	%edi, (%rsi)
	xorl	%edi, %edi
	movl	%r14d, 4(%rsi)
	leaq	.LC4(%rip), %r14
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L35:
	cmpl	$255, 4(%rbx)
	ja	.L26
	cmpl	$255, 8(%rbx)
	ja	.L26
	addq	$12, %rdi
	cmpq	%rbp, %rdi
	je	.L34
	movq	8(%rsi), %rbx
.L25:
	addq	%rdi, %rbx
	movq	%r14, %rdx
	movq	%r12, %rcx
	leaq	8(%rbx), %rax
	leaq	4(%rbx), %r9
	movq	%rbx, %r8
	movq	%rax, 32(%rsp)
	call	fscanf
	cmpl	$3, %eax
	jne	.L26
	cmpl	$255, (%rbx)
	jbe	.L35
.L26:
	leaq	.LC7(%rip), %rcx
	call	printf
	movq	%r12, %rcx
	call	fclose
	movq	8(%rsi), %rcx
	call	free
	movq	$0, 8(%rsi)
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L24:
	leaq	.LC6(%rip), %rcx
	call	printf
	movq	%r12, %rcx
	call	fclose
	jmp	.L16
.L34:
	movq	%r12, %rcx
	movl	$1, %r13d
	call	fclose
	jmp	.L16
	.seh_endproc
	.p2align 4
	.globl	copyImage
	.def	copyImage;	.scl	2;	.type	32;	.endef
	.seh_proc	copyImage
copyImage:
	.seh_endprologue
	movq	8(%rdx), %r9
	movslq	(%rcx), %rax
	movslq	4(%rcx), %rdx
	imulq	%rdx, %rax
	movq	8(%rcx), %rdx
	movq	%r9, %rcx
	leaq	(%rax,%rax,2), %r8
	salq	$2, %r8
	jmp	memcpy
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
	subq	$104, %rsp
	.seh_stackalloc	104
	.seh_endprologue
	movq	%rcx, 176(%rsp)
	movq	176(%rsp), %rdi
	movq	%r8, %rsi
	movq	176(%rsp), %rax
	movq	8(%rdx), %rcx
	movq	%rdx, 184(%rsp)
	movslq	4(%rdi), %rdx
	movslq	(%rax), %rax
	imulq	%rdx, %rax
	movq	8(%rdi), %rdx
	leaq	.LC8(%rip), %rdi
	leaq	(%rax,%rax,2), %r8
	salq	$2, %r8
	call	memcpy
	movl	$5, %ecx
	movq	176(%rsp), %rax
	repz cmpsb
	movl	(%rax), %edi
	movl	4(%rax), %eax
	movl	%eax, 40(%rsp)
	movl	%edi, 80(%rsp)
	seta	%bpl
	sbbb	$0, %bpl
	subl	$1, %eax
	movl	%eax, 84(%rsp)
	movsbl	%bpl, %ebp
	cmpl	$1, %eax
	jle	.L37
	movslq	%edi, %rax
	movl	$1, 60(%rsp)
	movq	%rax, 88(%rsp)
	leaq	(%rax,%rax,2), %rax
	leaq	0(,%rax,4), %r14
	movq	$0, 64(%rsp)
	leaq	12(%r14), %rax
	movq	%rax, 72(%rsp)
	leal	-3(%rdi), %eax
	addq	$2, %rax
	movq	%rax, 48(%rsp)
	.p2align 4,,10
	.p2align 3
.L39:
	cmpl	$2, 80(%rsp)
	jle	.L46
	movq	184(%rsp), %rax
	movq	72(%rsp), %r13
	movq	$1, 40(%rsp)
	movq	176(%rsp), %rdi
	addq	8(%rax), %r13
	movq	64(%rsp), %rax
	movq	8(%rdi), %rdx
	leaq	3(%rax,%rax,2), %rax
	leaq	(%rdx,%rax,4), %r15
	.p2align 4,,10
	.p2align 3
.L48:
	movq	%r15, %r12
	movl	$-1, %edi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
.L47:
	movq	%r12, %rax
	movl	$-1, %ecx
.L43:
	movl	-12(%rax), %esi
	movl	-8(%rax), %r11d
	movl	-4(%rax), %ebx
	testl	%ebp, %ebp
	jne	.L40
	addl	%esi, %r8d
	addl	%r11d, %r9d
	addl	%ebx, %r10d
.L41:
	addl	$1, %ecx
	addq	$12, %rax
	cmpl	$2, %ecx
	jne	.L43
	addl	$1, %edi
	addq	%r14, %r12
	cmpl	$2, %edi
	jne	.L47
	testl	%ebp, %ebp
	jne	.L45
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
.L45:
	movl	$255, %eax
	cmpl	$255, %r8d
	movl	$0, %ebx
	cmovg	%eax, %r8d
	testl	%r8d, %r8d
	cmovs	%ebx, %r8d
	cmpl	$255, %r9d
	cmovg	%eax, %r9d
	movl	%r8d, 0(%r13)
	testl	%r9d, %r9d
	cmovs	%ebx, %r9d
	cmpl	$255, %r10d
	cmovg	%eax, %r10d
	movl	%r9d, 4(%r13)
	testl	%r10d, %r10d
	cmovs	%ebx, %r10d
	addq	$1, 40(%rsp)
	addq	$12, %r13
	addq	$12, %r15
	movq	40(%rsp), %rax
	movl	%r10d, -4(%r13)
	cmpq	48(%rsp), %rax
	jne	.L48
.L46:
	addl	$1, 60(%rsp)
	movq	88(%rsp), %rdi
	addq	%r14, 72(%rsp)
	movl	60(%rsp), %eax
	addq	%rdi, 64(%rsp)
	cmpl	84(%rsp), %eax
	jne	.L39
.L37:
	addq	$104, %rsp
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
.L40:
	movl	%edi, %edx
	orl	%ecx, %edx
	cmpl	$1, %edx
	sbbl	%edx, %edx
	andl	$10, %edx
	subl	$1, %edx
	imull	%edx, %esi
	imull	%edx, %r11d
	imull	%ebx, %edx
	addl	%esi, %r8d
	addl	%r11d, %r9d
	addl	%edx, %r10d
	jmp	.L41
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
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rdx, %rbp
	leaq	.LC9(%rip), %rdx
	call	fopen
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L61
	movl	4(%rbp), %r9d
	movl	0(%rbp), %r8d
	leaq	.LC11(%rip), %rdx
	movq	%rax, %rcx
	call	fprintf
	movslq	0(%rbp), %rsi
	movslq	4(%rbp), %rax
	imulq	%rax, %rsi
	testq	%rsi, %rsi
	je	.L55
	xorl	%ebx, %ebx
	leaq	.LC12(%rip), %rdi
	.p2align 4,,10
	.p2align 3
.L56:
	movq	8(%rbp), %rax
	leaq	(%rbx,%rbx,2), %rdx
	movq	%r12, %rcx
	addq	$1, %rbx
	leaq	(%rax,%rdx,4), %rax
	movl	8(%rax), %edx
	movl	4(%rax), %r9d
	movl	%edx, 32(%rsp)
	movl	(%rax), %r8d
	movq	%rdi, %rdx
	call	fprintf
	cmpq	%rbx, %rsi
	jne	.L56
.L55:
	movq	%r12, %rcx
	call	fclose
	movl	$1, %eax
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	leaq	.LC10(%rip), %rcx
	call	printf
	xorl	%eax, %eax
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.seh_endproc
	.p2align 4
	.globl	freeImage
	.def	freeImage;	.scl	2;	.type	32;	.endef
	.seh_proc	freeImage
freeImage:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rbx
	movq	8(%rcx), %rcx
	call	free
	movq	$0, 8(%rbx)
	addq	$32, %rsp
	popq	%rbx
	ret
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
	.align 8
.LC13:
	.ascii "Usage: ./optimized input.ppm output.ppm blur|sharpen\12\0"
.LC14:
	.ascii "sharpen\0"
	.align 8
.LC15:
	.ascii "Error: Filter must be blur or sharpen.\12\0"
	.align 8
.LC16:
	.ascii "Error: Output memory allocation failed.\12\0"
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
	jne	.L77
	movq	24(%rbx), %r8
	movl	$5, %ecx
	leaq	.LC8(%rip), %rdi
	movq	%r8, %rsi
	repz cmpsb
	seta	%al
	sbbb	$0, %al
	testb	%al, %al
	je	.L66
	leaq	.LC14(%rip), %rdx
	movq	%r8, %rcx
	call	strcmp
	testl	%eax, %eax
	jne	.L78
.L66:
	leaq	32(%rsp), %r12
	movq	8(%rbx), %rcx
	movq	$0, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	%r12, %rdx
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	call	readImage
	testl	%eax, %eax
	je	.L76
	leaq	48(%rsp), %r13
	movl	36(%rsp), %r8d
	movl	32(%rsp), %edx
	movq	%r13, %rcx
	call	allocateImage
	testl	%eax, %eax
	je	.L79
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
	je	.L80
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
	movq	40(%rsp), %rcx
	call	free
	movq	56(%rsp), %rcx
	call	free
	xorl	%eax, %eax
	jmp	.L63
.L79:
	leaq	.LC16(%rip), %rcx
	call	printf
.L76:
	movq	40(%rsp), %rcx
	call	free
	movl	$1, %eax
.L63:
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%r12
	popq	%r13
	ret
.L77:
	leaq	.LC13(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L63
.L78:
	leaq	.LC15(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L63
.L80:
	movq	40(%rsp), %rcx
	call	free
	movq	56(%rsp), %rcx
	call	free
	movl	$1, %eax
	jmp	.L63
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC19:
	.long	0
	.long	1083129856
	.ident	"GCC: (tdm64-1) 10.3.0"
	.def	__mingw_vfscanf;	.scl	2;	.type	32;	.endef
	.def	__mingw_vfprintf;	.scl	2;	.type	32;	.endef
	.def	malloc;	.scl	2;	.type	32;	.endef
	.def	fopen;	.scl	2;	.type	32;	.endef
	.def	fclose;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	strcmp;	.scl	2;	.type	32;	.endef
	.def	clock;	.scl	2;	.type	32;	.endef
