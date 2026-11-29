	.text
	.file	"LLVMDialectModule"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function matmul
.LCPI0_0:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	2                               # 0x2
	.long	3                               # 0x3
	.text
	.globl	matmul
	.p2align	4, 0x90
	.type	matmul,@function
matmul:                                 # @matmul
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	cmpq	224(%rsp), %r8
	jne	.LBB0_49
# %bb.1:
	cmpq	280(%rsp), %rcx
	jne	.LBB0_50
# %bb.2:
	movq	232(%rsp), %rax
	cmpq	288(%rsp), %rax
	jne	.LBB0_51
# %bb.3:                                # %.preheader27
	testq	%rcx, %rcx
	jle	.LBB0_7
# %bb.4:                                # %.lr.ph36
	testq	%rax, %rax
	jle	.LBB0_5
# %bb.8:                                # %.lr.ph.us.preheader
	movq	%r8, %r12
	movq	272(%rsp), %rax
	movq	264(%rsp), %r11
	movq	240(%rsp), %r10
	movq	216(%rsp), %rdi
	movq	208(%rsp), %r8
	leaq	(%r11,%rax,4), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	leaq	(%rsi,%rdx,4), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	leaq	(%r8,%rdi,4), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	232(%rsp), %rdx
	leaq	(%r10,%r10,8), %rax
	leaq	(%rax,%rax,2), %rbx
	addq	%r10, %rbx
	shlq	$2, %r10
	shlq	$2, %r9
	movq	%r9, 88(%rsp)                   # 8-byte Spill
	leaq	(%r9,%r9,2), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%esi, %esi
	movdqa	.LCPI0_0(%rip), %xmm0           # xmm0 = [0,1,2,3]
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_12:                               # %..loopexit26_crit_edge.us
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	addq	%rax, 16(%rsp)                  # 8-byte Folded Spill
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rsi
	movq	48(%rsp), %rcx                  # 8-byte Reload
	cmpq	%rcx, %rax
	jge	.LBB0_7
.LBB0_9:                                # %.lr.ph.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #       Child Loop BB0_16 Depth 3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_37 Depth 5
                                        #             Child Loop BB0_39 Depth 6
	leaq	3(%rsi), %rax
	cmpq	%rcx, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rsi
	jge	.LBB0_10
# %bb.13:                               # %.preheader.lr.ph.us.us.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%edi, %edi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB0_14
	.p2align	4, 0x90
.LBB0_15:                               # %..loopexit25_crit_edge.us.us
                                        #   in Loop: Header=BB0_14 Depth=2
	addq	$20, 24(%rsp)                   # 8-byte Folded Spill
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rdi
	movq	232(%rsp), %rdx
	cmpq	%rdx, %rax
	movq	64(%rsp), %rsi                  # 8-byte Reload
	jge	.LBB0_12
.LBB0_14:                               # %.preheader.lr.ph.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_16 Depth 3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_37 Depth 5
                                        #             Child Loop BB0_39 Depth 6
	leaq	5(%rdi), %rax
	cmpq	%rdx, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %rdx
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	%rsi, %rcx
	cmpq	%rdx, %rdi
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	movq	%rdi, 104(%rsp)                 # 8-byte Spill
	jl	.LBB0_16
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_35:                               # %._crit_edge32.us.us.us
                                        #   in Loop: Header=BB0_16 Depth=3
	movq	112(%rsp), %rcx                 # 8-byte Reload
	incq	%rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	addq	88(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	96(%rsp), %rcx                  # 8-byte Folded Reload
	movq	104(%rsp), %rdi                 # 8-byte Reload
	jge	.LBB0_15
.LBB0_16:                               # %.preheader.us.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_37 Depth 5
                                        #             Child Loop BB0_39 Depth 6
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	imulq	296(%rsp), %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	leaq	(%rax,%rcx,4), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %r9                   # 8-byte Reload
	movq	%rdi, %rsi
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_34:                               # %else80
                                        #   in Loop: Header=BB0_17 Depth=4
	addq	$4, %rsi
	addq	$16, %r9
	cmpq	%rdx, %rsi
	jge	.LBB0_35
.LBB0_17:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_37 Depth 5
                                        #             Child Loop BB0_39 Depth 6
	movl	%edx, %ecx
	subl	%esi, %ecx
	movd	%ecx, %xmm1
	pshufd	$0, %xmm1, %xmm1                # xmm1 = xmm1[0,0,0,0]
	pcmpgtd	%xmm0, %xmm1
	movq	128(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%rsi,4), %rdi
	movmskps	%xmm1, %r11d
	xorps	%xmm1, %xmm1
	testb	$1, %r11b
	jne	.LBB0_18
# %bb.19:                               # %else
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$2, %r11b
	jne	.LBB0_20
.LBB0_21:                               # %else65
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %r11b
	jne	.LBB0_22
.LBB0_23:                               # %else68
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %r11b
	jne	.LBB0_24
.LBB0_25:                               # %else71
                                        #   in Loop: Header=BB0_17 Depth=4
	testq	%r12, %r12
	jg	.LBB0_36
	jmp	.LBB0_26
	.p2align	4, 0x90
.LBB0_18:                               # %cond.load
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	(%rdi), %xmm1                   # xmm1 = mem[0],zero,zero,zero
	testb	$2, %r11b
	je	.LBB0_21
.LBB0_20:                               # %cond.load64
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	4(%rdi), %xmm2                  # xmm2 = mem[0],zero,zero,zero
	movlhps	%xmm1, %xmm2                    # xmm2 = xmm2[0],xmm1[0]
	shufps	$226, %xmm1, %xmm2              # xmm2 = xmm2[2,0],xmm1[2,3]
	movaps	%xmm2, %xmm1
	testb	$4, %r11b
	je	.LBB0_23
.LBB0_22:                               # %cond.load67
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	8(%rdi), %xmm2                  # xmm2 = mem[0],zero,zero,zero
	shufps	$48, %xmm1, %xmm2               # xmm2 = xmm2[0,0],xmm1[3,0]
	shufps	$132, %xmm2, %xmm1              # xmm1 = xmm1[0,1],xmm2[0,2]
	testb	$8, %r11b
	je	.LBB0_25
.LBB0_24:                               # %cond.load70
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	12(%rdi), %xmm2                 # xmm2 = mem[0],zero,zero,zero
	shufps	$228, %xmm1, %xmm2              # xmm2 = xmm2[0,1],xmm1[2,3]
	shufps	$36, %xmm2, %xmm1               # xmm1 = xmm1[0,1],xmm2[2,0]
	testq	%r12, %r12
	jle	.LBB0_26
.LBB0_36:                               # %.lr.ph29.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	%r9, %r15
	xorl	%r14d, %r14d
	jmp	.LBB0_37
	.p2align	4, 0x90
.LBB0_48:                               # %.loopexit.us.us.us
                                        #   in Loop: Header=BB0_37 Depth=5
	addq	%rbx, %r15
	addq	$28, %rdx
	movq	%r13, %r14
	cmpq	%r12, %r13
	jge	.LBB0_26
.LBB0_37:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_39 Depth 6
	leaq	7(%r14), %r13
	cmpq	%r12, %r13
	movq	%r12, %r8
	cmovbq	%r13, %r8
	cmpq	%r8, %r14
	jge	.LBB0_48
# %bb.38:                               # %.lr.ph.us.us.us.preheader
                                        #   in Loop: Header=BB0_37 Depth=5
	movq	%r15, %rbp
	xorl	%ecx, %ecx
	jmp	.LBB0_39
	.p2align	4, 0x90
.LBB0_47:                               # %else92
                                        #   in Loop: Header=BB0_39 Depth=6
	movss	(%rdx,%rcx,4), %xmm3            # xmm3 = mem[0],zero,zero,zero
	shufps	$0, %xmm3, %xmm3                # xmm3 = xmm3[0,0,0,0]
	mulps	%xmm2, %xmm3
	addps	%xmm3, %xmm1
	leaq	(%r14,%rcx), %rax
	incq	%rax
	incq	%rcx
	addq	%r10, %rbp
	cmpq	%r8, %rax
	jge	.LBB0_48
.LBB0_39:                               # %.lr.ph.us.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        #           Parent Loop BB0_37 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	xorps	%xmm2, %xmm2
	testb	$1, %r11b
	jne	.LBB0_40
# %bb.41:                               # %else83
                                        #   in Loop: Header=BB0_39 Depth=6
	testb	$2, %r11b
	jne	.LBB0_42
.LBB0_43:                               # %else86
                                        #   in Loop: Header=BB0_39 Depth=6
	testb	$4, %r11b
	jne	.LBB0_44
.LBB0_45:                               # %else89
                                        #   in Loop: Header=BB0_39 Depth=6
	testb	$8, %r11b
	je	.LBB0_47
	jmp	.LBB0_46
	.p2align	4, 0x90
.LBB0_40:                               # %cond.load82
                                        #   in Loop: Header=BB0_39 Depth=6
	movss	(%rbp), %xmm2                   # xmm2 = mem[0],zero,zero,zero
	testb	$2, %r11b
	je	.LBB0_43
.LBB0_42:                               # %cond.load85
                                        #   in Loop: Header=BB0_39 Depth=6
	movss	4(%rbp), %xmm3                  # xmm3 = mem[0],zero,zero,zero
	movlhps	%xmm2, %xmm3                    # xmm3 = xmm3[0],xmm2[0]
	shufps	$226, %xmm2, %xmm3              # xmm3 = xmm3[2,0],xmm2[2,3]
	movaps	%xmm3, %xmm2
	testb	$4, %r11b
	je	.LBB0_45
.LBB0_44:                               # %cond.load88
                                        #   in Loop: Header=BB0_39 Depth=6
	movss	8(%rbp), %xmm3                  # xmm3 = mem[0],zero,zero,zero
	shufps	$48, %xmm2, %xmm3               # xmm3 = xmm3[0,0],xmm2[3,0]
	shufps	$132, %xmm3, %xmm2              # xmm2 = xmm2[0,1],xmm3[0,2]
	testb	$8, %r11b
	je	.LBB0_47
.LBB0_46:                               # %cond.load91
                                        #   in Loop: Header=BB0_39 Depth=6
	movss	12(%rbp), %xmm3                 # xmm3 = mem[0],zero,zero,zero
	shufps	$228, %xmm2, %xmm3              # xmm3 = xmm3[0,1],xmm2[2,3]
	shufps	$36, %xmm3, %xmm2               # xmm2 = xmm2[0,1],xmm3[2,0]
	jmp	.LBB0_47
	.p2align	4, 0x90
.LBB0_26:                               # %._crit_edge.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$1, %r11b
	jne	.LBB0_27
# %bb.28:                               # %else74
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$2, %r11b
	movq	120(%rsp), %rdx                 # 8-byte Reload
	jne	.LBB0_29
.LBB0_30:                               # %else76
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %r11b
	jne	.LBB0_31
.LBB0_32:                               # %else78
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %r11b
	je	.LBB0_34
	jmp	.LBB0_33
	.p2align	4, 0x90
.LBB0_27:                               # %cond.store
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm1, (%rdi)
	testb	$2, %r11b
	movq	120(%rsp), %rdx                 # 8-byte Reload
	je	.LBB0_30
.LBB0_29:                               # %cond.store75
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm2               # xmm2 = xmm2[1,1],xmm1[1,1]
	movss	%xmm2, 4(%rdi)
	testb	$4, %r11b
	je	.LBB0_32
.LBB0_31:                               # %cond.store77
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2                    # xmm2 = xmm2[1],xmm1[1]
	movss	%xmm2, 8(%rdi)
	testb	$8, %r11b
	je	.LBB0_34
.LBB0_33:                               # %cond.store79
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	movss	%xmm1, 12(%rdi)
	jmp	.LBB0_34
	.p2align	4, 0x90
.LBB0_10:                               # %.loopexit25.us.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_11:                               # %.loopexit25.us
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$5, %rax
	cmpq	%rdx, %rax
	jl	.LBB0_11
	jmp	.LBB0_12
.LBB0_5:                                # %.loopexit26.preheader
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_6:                                # %.loopexit26
                                        # =>This Inner Loop Header: Depth=1
	addq	$3, %rax
	cmpq	%rcx, %rax
	jl	.LBB0_6
.LBB0_7:                                # %._crit_edge
	addq	$136, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB0_49:
	.cfi_def_cfa_offset 192
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_50:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_51:
	leaq	.Lassert_msg_1(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.Lfunc_end0:
	.size	matmul, .Lfunc_end0-matmul
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function _mlir_ciface_matmul
.LCPI1_0:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	2                               # 0x2
	.long	3                               # 0x3
	.text
	.globl	_mlir_ciface_matmul
	.p2align	4, 0x90
	.type	_mlir_ciface_matmul,@function
_mlir_ciface_matmul:                    # @_mlir_ciface_matmul
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$152, %rsp
	.cfi_def_cfa_offset 208
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	32(%rdi), %r12
	cmpq	24(%rsi), %r12
	jne	.LBB1_49
# %bb.1:
	movq	24(%rdi), %r11
	cmpq	24(%rdx), %r11
	jne	.LBB1_50
# %bb.2:
	movq	32(%rsi), %r9
	cmpq	32(%rdx), %r9
	jne	.LBB1_51
# %bb.3:                                # %.preheader27.i
	testq	%r11, %r11
	jle	.LBB1_7
# %bb.4:                                # %.lr.ph36.i
	testq	%r9, %r9
	jle	.LBB1_5
# %bb.8:                                # %.lr.ph.us.i.preheader
	movq	8(%rdi), %rax
	movq	16(%rdi), %rcx
	movq	40(%rdi), %r14
	movq	8(%rsi), %rdi
	movq	16(%rsi), %r8
	movq	40(%rsi), %rsi
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	movq	8(%rdx), %r9
	movq	16(%rdx), %r10
	movq	40(%rdx), %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	leaq	(%r9,%r10,4), %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	16(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rax,%rcx,4), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	leaq	(%rdi,%r8,4), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	leaq	(%rsi,%rsi,8), %rax
	leaq	(%rax,%rax,2), %rbx
	addq	%rsi, %rbx
	shlq	$2, %rsi
	shlq	$2, %r14
	movq	%r14, 104(%rsp)                 # 8-byte Spill
	leaq	(%r14,%r14,2), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movdqa	.LCPI1_0(%rip), %xmm0           # xmm0 = [0,1,2,3]
	movq	%r11, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB1_9
	.p2align	4, 0x90
.LBB1_12:                               # %..loopexit26_crit_edge.us.i
                                        #   in Loop: Header=BB1_9 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	addq	%rax, 24(%rsp)                  # 8-byte Folded Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rcx
	movq	56(%rsp), %r11                  # 8-byte Reload
	cmpq	%r11, %rax
	jge	.LBB1_7
.LBB1_9:                                # %.lr.ph.us.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_11 Depth 2
                                        #     Child Loop BB1_14 Depth 2
                                        #       Child Loop BB1_16 Depth 3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_37 Depth 5
                                        #             Child Loop BB1_39 Depth 6
	leaq	3(%rcx), %rax
	cmpq	%r11, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %r11
	movq	%r11, 112(%rsp)                 # 8-byte Spill
	cmpq	%r11, %rcx
	jge	.LBB1_10
# %bb.13:                               # %.preheader.lr.ph.us.us.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%r11d, %r11d
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	jmp	.LBB1_14
	.p2align	4, 0x90
.LBB1_15:                               # %..loopexit25_crit_edge.us.us.i
                                        #   in Loop: Header=BB1_14 Depth=2
	addq	$20, 32(%rsp)                   # 8-byte Folded Spill
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %r11
	movq	16(%rsp), %rdx                  # 8-byte Reload
	cmpq	%rdx, %rax
	movq	72(%rsp), %rcx                  # 8-byte Reload
	jge	.LBB1_12
.LBB1_14:                               # %.preheader.lr.ph.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB1_16 Depth 3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_37 Depth 5
                                        #             Child Loop BB1_39 Depth 6
	leaq	5(%r11), %rax
	cmpq	%rdx, %rax
	movq	%rdx, %r8
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %r8
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	%r8, %r11
	movq	%r8, 136(%rsp)                  # 8-byte Spill
	movq	%r11, 120(%rsp)                 # 8-byte Spill
	jl	.LBB1_16
	jmp	.LBB1_15
	.p2align	4, 0x90
.LBB1_35:                               # %._crit_edge32.us.us.us.i
                                        #   in Loop: Header=BB1_16 Depth=3
	movq	128(%rsp), %rcx                 # 8-byte Reload
	incq	%rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	addq	104(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	cmpq	112(%rsp), %rcx                 # 8-byte Folded Reload
	movq	120(%rsp), %r11                 # 8-byte Reload
	jge	.LBB1_15
.LBB1_16:                               # %.preheader.us.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_37 Depth 5
                                        #             Child Loop BB1_39 Depth 6
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	imulq	96(%rsp), %rax                  # 8-byte Folded Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %r9                   # 8-byte Reload
	jmp	.LBB1_17
	.p2align	4, 0x90
.LBB1_34:                               # %else87
                                        #   in Loop: Header=BB1_17 Depth=4
	addq	$4, %r11
	addq	$16, %r9
	cmpq	%r8, %r11
	jge	.LBB1_35
.LBB1_17:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB1_37 Depth 5
                                        #             Child Loop BB1_39 Depth 6
	movl	%r8d, %eax
	subl	%r11d, %eax
	movd	%eax, %xmm1
	pshufd	$0, %xmm1, %xmm1                # xmm1 = xmm1[0,0,0,0]
	pcmpgtd	%xmm0, %xmm1
	movq	144(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%r11,4), %rdi
	movmskps	%xmm1, %edx
	xorps	%xmm1, %xmm1
	testb	$1, %dl
	jne	.LBB1_18
# %bb.19:                               # %else
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$2, %dl
	jne	.LBB1_20
.LBB1_21:                               # %else72
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %dl
	jne	.LBB1_22
.LBB1_23:                               # %else75
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %dl
	jne	.LBB1_24
.LBB1_25:                               # %else78
                                        #   in Loop: Header=BB1_17 Depth=4
	testq	%r12, %r12
	jg	.LBB1_36
	jmp	.LBB1_26
	.p2align	4, 0x90
.LBB1_18:                               # %cond.load
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	(%rdi), %xmm1                   # xmm1 = mem[0],zero,zero,zero
	testb	$2, %dl
	je	.LBB1_21
.LBB1_20:                               # %cond.load71
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	4(%rdi), %xmm2                  # xmm2 = mem[0],zero,zero,zero
	movlhps	%xmm1, %xmm2                    # xmm2 = xmm2[0],xmm1[0]
	shufps	$226, %xmm1, %xmm2              # xmm2 = xmm2[2,0],xmm1[2,3]
	movaps	%xmm2, %xmm1
	testb	$4, %dl
	je	.LBB1_23
.LBB1_22:                               # %cond.load74
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	8(%rdi), %xmm2                  # xmm2 = mem[0],zero,zero,zero
	shufps	$48, %xmm1, %xmm2               # xmm2 = xmm2[0,0],xmm1[3,0]
	shufps	$132, %xmm2, %xmm1              # xmm1 = xmm1[0,1],xmm2[0,2]
	testb	$8, %dl
	je	.LBB1_25
.LBB1_24:                               # %cond.load77
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	12(%rdi), %xmm2                 # xmm2 = mem[0],zero,zero,zero
	shufps	$228, %xmm1, %xmm2              # xmm2 = xmm2[0,1],xmm1[2,3]
	shufps	$36, %xmm2, %xmm1               # xmm1 = xmm1[0,1],xmm2[2,0]
	testq	%r12, %r12
	jle	.LBB1_26
.LBB1_36:                               # %.lr.ph29.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	movq	8(%rsp), %r10                   # 8-byte Reload
	movq	%r9, %rax
	xorl	%r14d, %r14d
	jmp	.LBB1_37
	.p2align	4, 0x90
.LBB1_48:                               # %.loopexit.us.us.us.i
                                        #   in Loop: Header=BB1_37 Depth=5
	addq	%rbx, %rax
	addq	$28, %r10
	movq	%r13, %r14
	cmpq	%r12, %r13
	jge	.LBB1_26
.LBB1_37:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB1_39 Depth 6
	leaq	7(%r14), %r13
	cmpq	%r12, %r13
	movq	%r12, %rcx
	cmovbq	%r13, %rcx
	cmpq	%rcx, %r14
	jge	.LBB1_48
# %bb.38:                               # %.lr.ph.us.us.us.i.preheader
                                        #   in Loop: Header=BB1_37 Depth=5
	movq	%rax, %rbp
	xorl	%r15d, %r15d
	jmp	.LBB1_39
	.p2align	4, 0x90
.LBB1_47:                               # %else99
                                        #   in Loop: Header=BB1_39 Depth=6
	movss	(%r10,%r15,4), %xmm3            # xmm3 = mem[0],zero,zero,zero
	shufps	$0, %xmm3, %xmm3                # xmm3 = xmm3[0,0,0,0]
	mulps	%xmm2, %xmm3
	addps	%xmm3, %xmm1
	leaq	(%r14,%r15), %r8
	incq	%r8
	incq	%r15
	addq	%rsi, %rbp
	cmpq	%rcx, %r8
	jge	.LBB1_48
.LBB1_39:                               # %.lr.ph.us.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        #           Parent Loop BB1_37 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	xorps	%xmm2, %xmm2
	testb	$1, %dl
	jne	.LBB1_40
# %bb.41:                               # %else90
                                        #   in Loop: Header=BB1_39 Depth=6
	testb	$2, %dl
	jne	.LBB1_42
.LBB1_43:                               # %else93
                                        #   in Loop: Header=BB1_39 Depth=6
	testb	$4, %dl
	jne	.LBB1_44
.LBB1_45:                               # %else96
                                        #   in Loop: Header=BB1_39 Depth=6
	testb	$8, %dl
	je	.LBB1_47
	jmp	.LBB1_46
	.p2align	4, 0x90
.LBB1_40:                               # %cond.load89
                                        #   in Loop: Header=BB1_39 Depth=6
	movss	(%rbp), %xmm2                   # xmm2 = mem[0],zero,zero,zero
	testb	$2, %dl
	je	.LBB1_43
.LBB1_42:                               # %cond.load92
                                        #   in Loop: Header=BB1_39 Depth=6
	movss	4(%rbp), %xmm3                  # xmm3 = mem[0],zero,zero,zero
	movlhps	%xmm2, %xmm3                    # xmm3 = xmm3[0],xmm2[0]
	shufps	$226, %xmm2, %xmm3              # xmm3 = xmm3[2,0],xmm2[2,3]
	movaps	%xmm3, %xmm2
	testb	$4, %dl
	je	.LBB1_45
.LBB1_44:                               # %cond.load95
                                        #   in Loop: Header=BB1_39 Depth=6
	movss	8(%rbp), %xmm3                  # xmm3 = mem[0],zero,zero,zero
	shufps	$48, %xmm2, %xmm3               # xmm3 = xmm3[0,0],xmm2[3,0]
	shufps	$132, %xmm3, %xmm2              # xmm2 = xmm2[0,1],xmm3[0,2]
	testb	$8, %dl
	je	.LBB1_47
.LBB1_46:                               # %cond.load98
                                        #   in Loop: Header=BB1_39 Depth=6
	movss	12(%rbp), %xmm3                 # xmm3 = mem[0],zero,zero,zero
	shufps	$228, %xmm2, %xmm3              # xmm3 = xmm3[0,1],xmm2[2,3]
	shufps	$36, %xmm3, %xmm2               # xmm2 = xmm2[0,1],xmm3[2,0]
	jmp	.LBB1_47
	.p2align	4, 0x90
.LBB1_26:                               # %._crit_edge.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$1, %dl
	jne	.LBB1_27
# %bb.28:                               # %else81
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$2, %dl
	movq	136(%rsp), %r8                  # 8-byte Reload
	jne	.LBB1_29
.LBB1_30:                               # %else83
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %dl
	jne	.LBB1_31
.LBB1_32:                               # %else85
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %dl
	je	.LBB1_34
	jmp	.LBB1_33
	.p2align	4, 0x90
.LBB1_27:                               # %cond.store
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm1, (%rdi)
	testb	$2, %dl
	movq	136(%rsp), %r8                  # 8-byte Reload
	je	.LBB1_30
.LBB1_29:                               # %cond.store82
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm2               # xmm2 = xmm2[1,1],xmm1[1,1]
	movss	%xmm2, 4(%rdi)
	testb	$4, %dl
	je	.LBB1_32
.LBB1_31:                               # %cond.store84
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2                    # xmm2 = xmm2[1],xmm1[1]
	movss	%xmm2, 8(%rdi)
	testb	$8, %dl
	je	.LBB1_34
.LBB1_33:                               # %cond.store86
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	movss	%xmm1, 12(%rdi)
	jmp	.LBB1_34
	.p2align	4, 0x90
.LBB1_10:                               # %.loopexit25.us.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_11:                               # %.loopexit25.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$5, %rax
	cmpq	%rdx, %rax
	jl	.LBB1_11
	jmp	.LBB1_12
.LBB1_5:                                # %.loopexit26.i.preheader
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_6:                                # %.loopexit26.i
                                        # =>This Inner Loop Header: Depth=1
	addq	$3, %rax
	cmpq	%r11, %rax
	jl	.LBB1_6
.LBB1_7:                                # %matmul.exit
	addq	$152, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB1_49:
	.cfi_def_cfa_offset 208
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_50:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_51:
	leaq	.Lassert_msg_1(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.Lfunc_end1:
	.size	_mlir_ciface_matmul, .Lfunc_end1-_mlir_ciface_matmul
	.cfi_endproc
                                        # -- End function
	.type	.Lassert_msg_1,@object          # @assert_msg_1
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.Lassert_msg_1:
	.asciz	"tile runtime matrix dimensions disagree"
	.size	.Lassert_msg_1, 40

	.type	.Lassert_msg_0,@object          # @assert_msg_0
	.p2align	4, 0x0
.Lassert_msg_0:
	.asciz	"tile runtime matrix dimensions disagree"
	.size	.Lassert_msg_0, 40

	.type	.Lassert_msg,@object            # @assert_msg
	.p2align	4, 0x0
.Lassert_msg:
	.asciz	"tile runtime matrix dimensions disagree"
	.size	.Lassert_msg, 40

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .Lassert_msg_1
	.addrsig_sym .Lassert_msg_0
	.addrsig_sym .Lassert_msg
