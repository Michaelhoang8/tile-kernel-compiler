	.text
	.file	"LLVMDialectModule"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function matmul
.LCPI0_0:
	.long	4                               # 0x4
	.long	5                               # 0x5
	.long	6                               # 0x6
	.long	7                               # 0x7
.LCPI0_1:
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
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	cmpq	208(%rsp), %r8
	jne	.LBB0_73
# %bb.1:
	cmpq	264(%rsp), %rcx
	jne	.LBB0_74
# %bb.2:
	movq	216(%rsp), %r14
	cmpq	272(%rsp), %r14
	jne	.LBB0_75
# %bb.3:                                # %.preheader27
	testq	%rcx, %rcx
	jle	.LBB0_7
# %bb.4:                                # %.lr.ph36
	testq	%r14, %r14
	jle	.LBB0_5
# %bb.8:                                # %.lr.ph.us.preheader
	movq	%r8, %rax
	movq	256(%rsp), %rbx
	movq	248(%rsp), %r11
	movq	224(%rsp), %r10
	movq	200(%rsp), %rdi
	movq	192(%rsp), %r8
	leaq	(%r11,%rbx,4), %r11
	movq	%r11, 72(%rsp)                  # 8-byte Spill
	leaq	(%rsi,%rdx,4), %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	leaq	(%r8,%rdi,4), %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%r10, %rbx
	shlq	$7, %rbx
	shlq	$2, %r10
	movq	%r9, %rdx
	shlq	$5, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	shlq	$2, %r9
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	xorl	%esi, %esi
	movdqa	.LCPI0_0(%rip), %xmm0           # xmm0 = [4,5,6,7]
	movdqa	.LCPI0_1(%rip), %xmm1           # xmm1 = [0,1,2,3]
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_12:                               # %..loopexit26_crit_edge.us
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	addq	%rcx, 8(%rsp)                   # 8-byte Folded Spill
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %rsi
	movq	40(%rsp), %rcx                  # 8-byte Reload
	cmpq	%rcx, %rdx
	jge	.LBB0_7
.LBB0_9:                                # %.lr.ph.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #       Child Loop BB0_16 Depth 3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_53 Depth 5
                                        #             Child Loop BB0_55 Depth 6
	leaq	8(%rsi), %rdx
	cmpq	%rcx, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	cmovbq	%rdx, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rsi
	jge	.LBB0_10
# %bb.13:                               # %.preheader.lr.ph.us.us.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	xorl	%edi, %edi
	movq	%rsi, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB0_14
	.p2align	4, 0x90
.LBB0_15:                               # %..loopexit25_crit_edge.us.us
                                        #   in Loop: Header=BB0_14 Depth=2
	subq	$-128, 16(%rsp)                 # 8-byte Folded Spill
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, %rdi
	movq	216(%rsp), %r14
	cmpq	%r14, %rcx
	movq	56(%rsp), %rsi                  # 8-byte Reload
	jge	.LBB0_12
.LBB0_14:                               # %.preheader.lr.ph.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_16 Depth 3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_53 Depth 5
                                        #             Child Loop BB0_55 Depth 6
	leaq	32(%rdi), %rcx
	cmpq	%r14, %rcx
	movq	%r14, %r9
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	cmovbq	%rcx, %r9
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	%r9, %rdi
	movq	%rdi, 96(%rsp)                  # 8-byte Spill
	jl	.LBB0_16
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_51:                               # %._crit_edge32.us.us.us
                                        #   in Loop: Header=BB0_16 Depth=3
	movq	104(%rsp), %rsi                 # 8-byte Reload
	incq	%rsi
	movq	(%rsp), %rcx                    # 8-byte Reload
	addq	80(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	88(%rsp), %rsi                  # 8-byte Folded Reload
	movq	96(%rsp), %rdi                  # 8-byte Reload
	jge	.LBB0_15
.LBB0_16:                               # %.preheader.us.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_17 Depth 4
                                        #           Child Loop BB0_53 Depth 5
                                        #             Child Loop BB0_55 Depth 6
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	movq	%rsi, %rcx
	imulq	280(%rsp), %rcx
	movq	72(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rdx,%rcx,4), %rcx
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %r12                  # 8-byte Reload
	movq	%rdi, %rsi
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_50:                               # %else100
                                        #   in Loop: Header=BB0_17 Depth=4
	addq	$8, %rsi
	addq	$32, %r12
	cmpq	%r9, %rsi
	jge	.LBB0_51
.LBB0_17:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_53 Depth 5
                                        #             Child Loop BB0_55 Depth 6
	movl	%r9d, %ecx
	subl	%esi, %ecx
	movd	%ecx, %xmm2
	pshufd	$0, %xmm2, %xmm4                # xmm4 = xmm2[0,0,0,0]
	movq	112(%rsp), %rcx                 # 8-byte Reload
	leaq	(%rcx,%rsi,4), %rdi
	movdqa	%xmm4, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm4
	packssdw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm2
	packsswb	%xmm2, %xmm2
	pmovmskb	%xmm2, %edx
	xorps	%xmm3, %xmm3
	pxor	%xmm2, %xmm2
	testb	$1, %dl
	jne	.LBB0_18
# %bb.19:                               # %else
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$2, %dl
	jne	.LBB0_20
.LBB0_21:                               # %else65
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %dl
	jne	.LBB0_22
.LBB0_23:                               # %else68
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %dl
	jne	.LBB0_24
.LBB0_25:                               # %else71
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$16, %dl
	jne	.LBB0_26
.LBB0_27:                               # %else74
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$32, %dl
	jne	.LBB0_28
.LBB0_29:                               # %else77
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$64, %dl
	jne	.LBB0_30
.LBB0_31:                               # %else80
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$-128, %dl
	jne	.LBB0_32
.LBB0_33:                               # %else83
                                        #   in Loop: Header=BB0_17 Depth=4
	testq	%rax, %rax
	jg	.LBB0_52
	jmp	.LBB0_34
	.p2align	4, 0x90
.LBB0_18:                               # %cond.load
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	(%rdi), %xmm3                   # xmm3 = mem[0],zero,zero,zero
	testb	$2, %dl
	je	.LBB0_21
.LBB0_20:                               # %cond.load64
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	4(%rdi), %xmm5                  # xmm5 = mem[0],zero,zero,zero
	movlhps	%xmm3, %xmm5                    # xmm5 = xmm5[0],xmm3[0]
	shufps	$226, %xmm3, %xmm5              # xmm5 = xmm5[2,0],xmm3[2,3]
	movaps	%xmm5, %xmm3
	testb	$4, %dl
	je	.LBB0_23
.LBB0_22:                               # %cond.load67
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	8(%rdi), %xmm5                  # xmm5 = mem[0],zero,zero,zero
	shufps	$48, %xmm3, %xmm5               # xmm5 = xmm5[0,0],xmm3[3,0]
	shufps	$132, %xmm5, %xmm3              # xmm3 = xmm3[0,1],xmm5[0,2]
	testb	$8, %dl
	je	.LBB0_25
.LBB0_24:                               # %cond.load70
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	12(%rdi), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$228, %xmm3, %xmm5              # xmm5 = xmm5[0,1],xmm3[2,3]
	shufps	$36, %xmm5, %xmm3               # xmm3 = xmm3[0,1],xmm5[2,0]
	testb	$16, %dl
	je	.LBB0_27
.LBB0_26:                               # %cond.load73
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	16(%rdi), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	movss	%xmm5, %xmm2                    # xmm2 = xmm5[0],xmm2[1,2,3]
	testb	$32, %dl
	je	.LBB0_29
.LBB0_28:                               # %cond.load76
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	20(%rdi), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	movlhps	%xmm2, %xmm5                    # xmm5 = xmm5[0],xmm2[0]
	shufps	$226, %xmm2, %xmm5              # xmm5 = xmm5[2,0],xmm2[2,3]
	movaps	%xmm5, %xmm2
	testb	$64, %dl
	je	.LBB0_31
.LBB0_30:                               # %cond.load79
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	24(%rdi), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$48, %xmm2, %xmm5               # xmm5 = xmm5[0,0],xmm2[3,0]
	shufps	$132, %xmm5, %xmm2              # xmm2 = xmm2[0,1],xmm5[0,2]
	testb	$-128, %dl
	je	.LBB0_33
.LBB0_32:                               # %cond.load82
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	28(%rdi), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$228, %xmm2, %xmm5              # xmm5 = xmm5[0,1],xmm2[2,3]
	shufps	$36, %xmm5, %xmm2               # xmm2 = xmm2[0,1],xmm5[2,0]
	testq	%rax, %rax
	jle	.LBB0_34
.LBB0_52:                               # %.lr.ph29.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	%r12, %r15
	xorl	%r13d, %r13d
	jmp	.LBB0_53
	.p2align	4, 0x90
.LBB0_72:                               # %.loopexit.us.us.us
                                        #   in Loop: Header=BB0_53 Depth=5
	addq	%rbx, %r15
	subq	$-128, %rdx
	movq	%r14, %r13
	cmpq	%rax, %r14
	jge	.LBB0_34
.LBB0_53:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_55 Depth 6
	leaq	32(%r13), %r14
	cmpq	%rax, %r14
	movq	%rax, %r8
	cmovbq	%r14, %r8
	cmpq	%r8, %r13
	jge	.LBB0_72
# %bb.54:                               # %.lr.ph.us.us.us.preheader
                                        #   in Loop: Header=BB0_53 Depth=5
	movq	%r15, %rbp
	xorl	%r11d, %r11d
	jmp	.LBB0_55
	.p2align	4, 0x90
.LBB0_71:                               # %else124
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	(%rdx,%r11,4), %xmm7            # xmm7 = mem[0],zero,zero,zero
	shufps	$0, %xmm7, %xmm7                # xmm7 = xmm7[0,0,0,0]
	mulps	%xmm7, %xmm6
	addps	%xmm6, %xmm2
	mulps	%xmm5, %xmm7
	addps	%xmm7, %xmm3
	leaq	(%r11,%r13), %rcx
	incq	%rcx
	incq	%r11
	addq	%r10, %rbp
	cmpq	%r8, %rcx
	jge	.LBB0_72
.LBB0_55:                               # %.lr.ph.us.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        #           Parent Loop BB0_53 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	movdqa	%xmm4, %xmm5
	packsswb	%xmm5, %xmm5
	pmovmskb	%xmm5, %ecx
	pxor	%xmm5, %xmm5
	xorps	%xmm6, %xmm6
	testb	$1, %cl
	jne	.LBB0_56
# %bb.57:                               # %else103
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$2, %cl
	jne	.LBB0_58
.LBB0_59:                               # %else106
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$4, %cl
	jne	.LBB0_60
.LBB0_61:                               # %else109
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$8, %cl
	jne	.LBB0_62
.LBB0_63:                               # %else112
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$16, %cl
	jne	.LBB0_64
.LBB0_65:                               # %else115
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$32, %cl
	jne	.LBB0_66
.LBB0_67:                               # %else118
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$64, %cl
	jne	.LBB0_68
.LBB0_69:                               # %else121
                                        #   in Loop: Header=BB0_55 Depth=6
	testb	$-128, %cl
	je	.LBB0_71
	jmp	.LBB0_70
	.p2align	4, 0x90
.LBB0_56:                               # %cond.load102
                                        #   in Loop: Header=BB0_55 Depth=6
	movd	(%rbp), %xmm5                   # xmm5 = mem[0],zero,zero,zero
	testb	$2, %cl
	je	.LBB0_59
.LBB0_58:                               # %cond.load105
                                        #   in Loop: Header=BB0_55 Depth=6
	movd	4(%rbp), %xmm7                  # xmm7 = mem[0],zero,zero,zero
	punpcklqdq	%xmm5, %xmm7            # xmm7 = xmm7[0],xmm5[0]
	shufps	$226, %xmm5, %xmm7              # xmm7 = xmm7[2,0],xmm5[2,3]
	movaps	%xmm7, %xmm5
	testb	$4, %cl
	je	.LBB0_61
.LBB0_60:                               # %cond.load108
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	8(%rbp), %xmm7                  # xmm7 = mem[0],zero,zero,zero
	shufps	$48, %xmm5, %xmm7               # xmm7 = xmm7[0,0],xmm5[3,0]
	shufps	$132, %xmm7, %xmm5              # xmm5 = xmm5[0,1],xmm7[0,2]
	testb	$8, %cl
	je	.LBB0_63
.LBB0_62:                               # %cond.load111
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	12(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$228, %xmm5, %xmm7              # xmm7 = xmm7[0,1],xmm5[2,3]
	shufps	$36, %xmm7, %xmm5               # xmm5 = xmm5[0,1],xmm7[2,0]
	testb	$16, %cl
	je	.LBB0_65
.LBB0_64:                               # %cond.load114
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	16(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	movss	%xmm7, %xmm6                    # xmm6 = xmm7[0],xmm6[1,2,3]
	testb	$32, %cl
	je	.LBB0_67
.LBB0_66:                               # %cond.load117
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	20(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	movlhps	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0]
	shufps	$226, %xmm6, %xmm7              # xmm7 = xmm7[2,0],xmm6[2,3]
	movaps	%xmm7, %xmm6
	testb	$64, %cl
	je	.LBB0_69
.LBB0_68:                               # %cond.load120
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	24(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$48, %xmm6, %xmm7               # xmm7 = xmm7[0,0],xmm6[3,0]
	shufps	$132, %xmm7, %xmm6              # xmm6 = xmm6[0,1],xmm7[0,2]
	testb	$-128, %cl
	je	.LBB0_71
.LBB0_70:                               # %cond.load123
                                        #   in Loop: Header=BB0_55 Depth=6
	movss	28(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$228, %xmm6, %xmm7              # xmm7 = xmm7[0,1],xmm6[2,3]
	shufps	$36, %xmm7, %xmm6               # xmm6 = xmm6[0,1],xmm7[2,0]
	jmp	.LBB0_71
	.p2align	4, 0x90
.LBB0_34:                               # %._crit_edge.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	packsswb	%xmm4, %xmm4
	pmovmskb	%xmm4, %ecx
	testb	$1, %cl
	jne	.LBB0_35
# %bb.36:                               # %else86
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$2, %cl
	jne	.LBB0_37
.LBB0_38:                               # %else88
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %cl
	jne	.LBB0_39
.LBB0_40:                               # %else90
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %cl
	jne	.LBB0_41
.LBB0_42:                               # %else92
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$16, %cl
	jne	.LBB0_43
.LBB0_44:                               # %else94
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$32, %cl
	jne	.LBB0_45
.LBB0_46:                               # %else96
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$64, %cl
	jne	.LBB0_47
.LBB0_48:                               # %else98
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$-128, %cl
	je	.LBB0_50
	jmp	.LBB0_49
	.p2align	4, 0x90
.LBB0_35:                               # %cond.store
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm3, (%rdi)
	testb	$2, %cl
	je	.LBB0_38
.LBB0_37:                               # %cond.store87
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm3, %xmm4
	shufps	$85, %xmm3, %xmm4               # xmm4 = xmm4[1,1],xmm3[1,1]
	movss	%xmm4, 4(%rdi)
	testb	$4, %cl
	je	.LBB0_40
.LBB0_39:                               # %cond.store89
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm3, %xmm4
	unpckhpd	%xmm3, %xmm4                    # xmm4 = xmm4[1],xmm3[1]
	movss	%xmm4, 8(%rdi)
	testb	$8, %cl
	je	.LBB0_42
.LBB0_41:                               # %cond.store91
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm3, %xmm3              # xmm3 = xmm3[3,3,3,3]
	movss	%xmm3, 12(%rdi)
	testb	$16, %cl
	je	.LBB0_44
.LBB0_43:                               # %cond.store93
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm2, 16(%rdi)
	testb	$32, %cl
	je	.LBB0_46
.LBB0_45:                               # %cond.store95
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm2, %xmm3
	shufps	$85, %xmm2, %xmm3               # xmm3 = xmm3[1,1],xmm2[1,1]
	movss	%xmm3, 20(%rdi)
	testb	$64, %cl
	je	.LBB0_48
.LBB0_47:                               # %cond.store97
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm2, %xmm3
	unpckhpd	%xmm2, %xmm3                    # xmm3 = xmm3[1],xmm2[1]
	movss	%xmm3, 24(%rdi)
	testb	$-128, %cl
	je	.LBB0_50
.LBB0_49:                               # %cond.store99
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm2, %xmm2              # xmm2 = xmm2[3,3,3,3]
	movss	%xmm2, 28(%rdi)
	jmp	.LBB0_50
	.p2align	4, 0x90
.LBB0_10:                               # %.loopexit25.us.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_11:                               # %.loopexit25.us
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$32, %rcx
	cmpq	%r14, %rcx
	jl	.LBB0_11
	jmp	.LBB0_12
.LBB0_5:                                # %.loopexit26.preheader
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_6:                                # %.loopexit26
                                        # =>This Inner Loop Header: Depth=1
	addq	$8, %rax
	cmpq	%rcx, %rax
	jl	.LBB0_6
.LBB0_7:                                # %._crit_edge
	addq	$120, %rsp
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
.LBB0_73:
	.cfi_def_cfa_offset 176
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_74:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_75:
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
	.long	4                               # 0x4
	.long	5                               # 0x5
	.long	6                               # 0x6
	.long	7                               # 0x7
.LCPI1_1:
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
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	32(%rdi), %r9
	cmpq	24(%rsi), %r9
	jne	.LBB1_73
# %bb.1:
	movq	24(%rdi), %r14
	cmpq	24(%rdx), %r14
	jne	.LBB1_74
# %bb.2:
	movq	32(%rsi), %r15
	cmpq	32(%rdx), %r15
	jne	.LBB1_75
# %bb.3:                                # %.preheader27.i
	testq	%r14, %r14
	jle	.LBB1_7
# %bb.4:                                # %.lr.ph36.i
	testq	%r15, %r15
	jle	.LBB1_5
# %bb.8:                                # %.lr.ph.us.i.preheader
	movq	8(%rdi), %rax
	movq	16(%rdi), %rcx
	movq	40(%rdi), %r12
	movq	8(%rsi), %rdi
	movq	16(%rsi), %r8
	movq	40(%rsi), %rsi
	movq	8(%rdx), %r10
	movq	16(%rdx), %r11
	movq	40(%rdx), %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	leaq	(%r10,%r11,4), %rdx
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	leaq	(%rax,%rcx,4), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	leaq	(%rdi,%r8,4), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	%rsi, %rbx
	shlq	$7, %rbx
	shlq	$2, %rsi
	movq	%r12, %rax
	shlq	$5, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	shlq	$2, %r12
	movq	%r12, 96(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movdqa	.LCPI1_0(%rip), %xmm0           # xmm0 = [4,5,6,7]
	movdqa	.LCPI1_1(%rip), %xmm1           # xmm1 = [0,1,2,3]
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	movq	%r15, 56(%rsp)                  # 8-byte Spill
	jmp	.LBB1_9
	.p2align	4, 0x90
.LBB1_12:                               # %..loopexit26_crit_edge.us.i
                                        #   in Loop: Header=BB1_9 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	%rax, 8(%rsp)                   # 8-byte Folded Spill
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %rcx
	movq	40(%rsp), %r14                  # 8-byte Reload
	cmpq	%r14, %rax
	jge	.LBB1_7
.LBB1_9:                                # %.lr.ph.us.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_11 Depth 2
                                        #     Child Loop BB1_14 Depth 2
                                        #       Child Loop BB1_16 Depth 3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_53 Depth 5
                                        #             Child Loop BB1_55 Depth 6
	leaq	8(%rcx), %rax
	cmpq	%r14, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %r14
	movq	%r14, 104(%rsp)                 # 8-byte Spill
	cmpq	%r14, %rcx
	jge	.LBB1_10
# %bb.13:                               # %.preheader.lr.ph.us.us.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%r11d, %r11d
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	jmp	.LBB1_14
	.p2align	4, 0x90
.LBB1_15:                               # %..loopexit25_crit_edge.us.us.i
                                        #   in Loop: Header=BB1_14 Depth=2
	subq	$-128, 16(%rsp)                 # 8-byte Folded Spill
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, %r11
	movq	56(%rsp), %r15                  # 8-byte Reload
	cmpq	%r15, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	jge	.LBB1_12
.LBB1_14:                               # %.preheader.lr.ph.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB1_16 Depth 3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_53 Depth 5
                                        #             Child Loop BB1_55 Depth 6
	leaq	32(%r11), %rax
	cmpq	%r15, %rax
	movq	%r15, %r8
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	cmovbq	%rax, %r8
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	%r8, %r11
	movq	%r11, 112(%rsp)                 # 8-byte Spill
	jl	.LBB1_16
	jmp	.LBB1_15
	.p2align	4, 0x90
.LBB1_51:                               # %._crit_edge32.us.us.us.i
                                        #   in Loop: Header=BB1_16 Depth=3
	movq	120(%rsp), %rcx                 # 8-byte Reload
	incq	%rcx
	movq	(%rsp), %rax                    # 8-byte Reload
	addq	96(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, (%rsp)                    # 8-byte Spill
	cmpq	104(%rsp), %rcx                 # 8-byte Folded Reload
	movq	112(%rsp), %r11                 # 8-byte Reload
	jge	.LBB1_15
.LBB1_16:                               # %.preheader.us.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB1_17 Depth 4
                                        #           Child Loop BB1_53 Depth 5
                                        #             Child Loop BB1_55 Depth 6
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	imulq	88(%rsp), %rax                  # 8-byte Folded Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %r12                  # 8-byte Reload
	jmp	.LBB1_17
	.p2align	4, 0x90
.LBB1_50:                               # %else107
                                        #   in Loop: Header=BB1_17 Depth=4
	addq	$8, %r11
	addq	$32, %r12
	cmpq	%r8, %r11
	jge	.LBB1_51
.LBB1_17:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB1_53 Depth 5
                                        #             Child Loop BB1_55 Depth 6
	movl	%r8d, %eax
	subl	%r11d, %eax
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm4                # xmm4 = xmm2[0,0,0,0]
	movq	128(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%r11,4), %rdx
	movdqa	%xmm4, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm4
	packssdw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm2
	packsswb	%xmm2, %xmm2
	pmovmskb	%xmm2, %eax
	xorps	%xmm3, %xmm3
	pxor	%xmm2, %xmm2
	testb	$1, %al
	jne	.LBB1_18
# %bb.19:                               # %else
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$2, %al
	jne	.LBB1_20
.LBB1_21:                               # %else72
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %al
	jne	.LBB1_22
.LBB1_23:                               # %else75
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %al
	jne	.LBB1_24
.LBB1_25:                               # %else78
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$16, %al
	jne	.LBB1_26
.LBB1_27:                               # %else81
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$32, %al
	jne	.LBB1_28
.LBB1_29:                               # %else84
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$64, %al
	jne	.LBB1_30
.LBB1_31:                               # %else87
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$-128, %al
	jne	.LBB1_32
.LBB1_33:                               # %else90
                                        #   in Loop: Header=BB1_17 Depth=4
	testq	%r9, %r9
	jg	.LBB1_52
	jmp	.LBB1_34
	.p2align	4, 0x90
.LBB1_18:                               # %cond.load
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	(%rdx), %xmm3                   # xmm3 = mem[0],zero,zero,zero
	testb	$2, %al
	je	.LBB1_21
.LBB1_20:                               # %cond.load71
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	4(%rdx), %xmm5                  # xmm5 = mem[0],zero,zero,zero
	movlhps	%xmm3, %xmm5                    # xmm5 = xmm5[0],xmm3[0]
	shufps	$226, %xmm3, %xmm5              # xmm5 = xmm5[2,0],xmm3[2,3]
	movaps	%xmm5, %xmm3
	testb	$4, %al
	je	.LBB1_23
.LBB1_22:                               # %cond.load74
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	8(%rdx), %xmm5                  # xmm5 = mem[0],zero,zero,zero
	shufps	$48, %xmm3, %xmm5               # xmm5 = xmm5[0,0],xmm3[3,0]
	shufps	$132, %xmm5, %xmm3              # xmm3 = xmm3[0,1],xmm5[0,2]
	testb	$8, %al
	je	.LBB1_25
.LBB1_24:                               # %cond.load77
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	12(%rdx), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$228, %xmm3, %xmm5              # xmm5 = xmm5[0,1],xmm3[2,3]
	shufps	$36, %xmm5, %xmm3               # xmm3 = xmm3[0,1],xmm5[2,0]
	testb	$16, %al
	je	.LBB1_27
.LBB1_26:                               # %cond.load80
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	16(%rdx), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	movss	%xmm5, %xmm2                    # xmm2 = xmm5[0],xmm2[1,2,3]
	testb	$32, %al
	je	.LBB1_29
.LBB1_28:                               # %cond.load83
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	20(%rdx), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	movlhps	%xmm2, %xmm5                    # xmm5 = xmm5[0],xmm2[0]
	shufps	$226, %xmm2, %xmm5              # xmm5 = xmm5[2,0],xmm2[2,3]
	movaps	%xmm5, %xmm2
	testb	$64, %al
	je	.LBB1_31
.LBB1_30:                               # %cond.load86
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	24(%rdx), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$48, %xmm2, %xmm5               # xmm5 = xmm5[0,0],xmm2[3,0]
	shufps	$132, %xmm5, %xmm2              # xmm2 = xmm2[0,1],xmm5[0,2]
	testb	$-128, %al
	je	.LBB1_33
.LBB1_32:                               # %cond.load89
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	28(%rdx), %xmm5                 # xmm5 = mem[0],zero,zero,zero
	shufps	$228, %xmm2, %xmm5              # xmm5 = xmm5[0,1],xmm2[2,3]
	shufps	$36, %xmm5, %xmm2               # xmm2 = xmm2[0,1],xmm5[2,0]
	testq	%r9, %r9
	jle	.LBB1_34
.LBB1_52:                               # %.lr.ph29.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	movq	(%rsp), %r10                    # 8-byte Reload
	movq	%r12, %rax
	xorl	%r13d, %r13d
	jmp	.LBB1_53
	.p2align	4, 0x90
.LBB1_72:                               # %.loopexit.us.us.us.i
                                        #   in Loop: Header=BB1_53 Depth=5
	addq	%rbx, %rax
	subq	$-128, %r10
	movq	%r14, %r13
	cmpq	%r9, %r14
	jge	.LBB1_34
.LBB1_53:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB1_55 Depth 6
	leaq	32(%r13), %r14
	cmpq	%r9, %r14
	movq	%r9, %rcx
	cmovbq	%r14, %rcx
	cmpq	%rcx, %r13
	jge	.LBB1_72
# %bb.54:                               # %.lr.ph.us.us.us.i.preheader
                                        #   in Loop: Header=BB1_53 Depth=5
	movq	%rax, %rbp
	xorl	%edi, %edi
	jmp	.LBB1_55
	.p2align	4, 0x90
.LBB1_71:                               # %else131
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	(%r10,%rdi,4), %xmm7            # xmm7 = mem[0],zero,zero,zero
	shufps	$0, %xmm7, %xmm7                # xmm7 = xmm7[0,0,0,0]
	mulps	%xmm7, %xmm6
	addps	%xmm6, %xmm2
	mulps	%xmm5, %xmm7
	addps	%xmm7, %xmm3
	leaq	(%rdi,%r13), %r15
	incq	%r15
	incq	%rdi
	addq	%rsi, %rbp
	cmpq	%rcx, %r15
	jge	.LBB1_72
.LBB1_55:                               # %.lr.ph.us.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        #           Parent Loop BB1_53 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	movdqa	%xmm4, %xmm5
	packsswb	%xmm5, %xmm5
	pmovmskb	%xmm5, %r15d
	pxor	%xmm5, %xmm5
	xorps	%xmm6, %xmm6
	testb	$1, %r15b
	jne	.LBB1_56
# %bb.57:                               # %else110
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$2, %r15b
	jne	.LBB1_58
.LBB1_59:                               # %else113
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$4, %r15b
	jne	.LBB1_60
.LBB1_61:                               # %else116
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$8, %r15b
	jne	.LBB1_62
.LBB1_63:                               # %else119
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$16, %r15b
	jne	.LBB1_64
.LBB1_65:                               # %else122
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$32, %r15b
	jne	.LBB1_66
.LBB1_67:                               # %else125
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$64, %r15b
	jne	.LBB1_68
.LBB1_69:                               # %else128
                                        #   in Loop: Header=BB1_55 Depth=6
	testb	$-128, %r15b
	je	.LBB1_71
	jmp	.LBB1_70
	.p2align	4, 0x90
.LBB1_56:                               # %cond.load109
                                        #   in Loop: Header=BB1_55 Depth=6
	movd	(%rbp), %xmm5                   # xmm5 = mem[0],zero,zero,zero
	testb	$2, %r15b
	je	.LBB1_59
.LBB1_58:                               # %cond.load112
                                        #   in Loop: Header=BB1_55 Depth=6
	movd	4(%rbp), %xmm7                  # xmm7 = mem[0],zero,zero,zero
	punpcklqdq	%xmm5, %xmm7            # xmm7 = xmm7[0],xmm5[0]
	shufps	$226, %xmm5, %xmm7              # xmm7 = xmm7[2,0],xmm5[2,3]
	movaps	%xmm7, %xmm5
	testb	$4, %r15b
	je	.LBB1_61
.LBB1_60:                               # %cond.load115
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	8(%rbp), %xmm7                  # xmm7 = mem[0],zero,zero,zero
	shufps	$48, %xmm5, %xmm7               # xmm7 = xmm7[0,0],xmm5[3,0]
	shufps	$132, %xmm7, %xmm5              # xmm5 = xmm5[0,1],xmm7[0,2]
	testb	$8, %r15b
	je	.LBB1_63
.LBB1_62:                               # %cond.load118
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	12(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$228, %xmm5, %xmm7              # xmm7 = xmm7[0,1],xmm5[2,3]
	shufps	$36, %xmm7, %xmm5               # xmm5 = xmm5[0,1],xmm7[2,0]
	testb	$16, %r15b
	je	.LBB1_65
.LBB1_64:                               # %cond.load121
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	16(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	movss	%xmm7, %xmm6                    # xmm6 = xmm7[0],xmm6[1,2,3]
	testb	$32, %r15b
	je	.LBB1_67
.LBB1_66:                               # %cond.load124
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	20(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	movlhps	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0]
	shufps	$226, %xmm6, %xmm7              # xmm7 = xmm7[2,0],xmm6[2,3]
	movaps	%xmm7, %xmm6
	testb	$64, %r15b
	je	.LBB1_69
.LBB1_68:                               # %cond.load127
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	24(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$48, %xmm6, %xmm7               # xmm7 = xmm7[0,0],xmm6[3,0]
	shufps	$132, %xmm7, %xmm6              # xmm6 = xmm6[0,1],xmm7[0,2]
	testb	$-128, %r15b
	je	.LBB1_71
.LBB1_70:                               # %cond.load130
                                        #   in Loop: Header=BB1_55 Depth=6
	movss	28(%rbp), %xmm7                 # xmm7 = mem[0],zero,zero,zero
	shufps	$228, %xmm6, %xmm7              # xmm7 = xmm7[0,1],xmm6[2,3]
	shufps	$36, %xmm7, %xmm6               # xmm6 = xmm6[0,1],xmm7[2,0]
	jmp	.LBB1_71
	.p2align	4, 0x90
.LBB1_34:                               # %._crit_edge.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	packsswb	%xmm4, %xmm4
	pmovmskb	%xmm4, %eax
	testb	$1, %al
	jne	.LBB1_35
# %bb.36:                               # %else93
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$2, %al
	jne	.LBB1_37
.LBB1_38:                               # %else95
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %al
	jne	.LBB1_39
.LBB1_40:                               # %else97
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %al
	jne	.LBB1_41
.LBB1_42:                               # %else99
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$16, %al
	jne	.LBB1_43
.LBB1_44:                               # %else101
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$32, %al
	jne	.LBB1_45
.LBB1_46:                               # %else103
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$64, %al
	jne	.LBB1_47
.LBB1_48:                               # %else105
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$-128, %al
	je	.LBB1_50
	jmp	.LBB1_49
	.p2align	4, 0x90
.LBB1_35:                               # %cond.store
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm3, (%rdx)
	testb	$2, %al
	je	.LBB1_38
.LBB1_37:                               # %cond.store94
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm3, %xmm4
	shufps	$85, %xmm3, %xmm4               # xmm4 = xmm4[1,1],xmm3[1,1]
	movss	%xmm4, 4(%rdx)
	testb	$4, %al
	je	.LBB1_40
.LBB1_39:                               # %cond.store96
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm3, %xmm4
	unpckhpd	%xmm3, %xmm4                    # xmm4 = xmm4[1],xmm3[1]
	movss	%xmm4, 8(%rdx)
	testb	$8, %al
	je	.LBB1_42
.LBB1_41:                               # %cond.store98
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm3, %xmm3              # xmm3 = xmm3[3,3,3,3]
	movss	%xmm3, 12(%rdx)
	testb	$16, %al
	je	.LBB1_44
.LBB1_43:                               # %cond.store100
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm2, 16(%rdx)
	testb	$32, %al
	je	.LBB1_46
.LBB1_45:                               # %cond.store102
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm2, %xmm3
	shufps	$85, %xmm2, %xmm3               # xmm3 = xmm3[1,1],xmm2[1,1]
	movss	%xmm3, 20(%rdx)
	testb	$64, %al
	je	.LBB1_48
.LBB1_47:                               # %cond.store104
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm2, %xmm3
	unpckhpd	%xmm2, %xmm3                    # xmm3 = xmm3[1],xmm2[1]
	movss	%xmm3, 24(%rdx)
	testb	$-128, %al
	je	.LBB1_50
.LBB1_49:                               # %cond.store106
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm2, %xmm2              # xmm2 = xmm2[3,3,3,3]
	movss	%xmm2, 28(%rdx)
	jmp	.LBB1_50
	.p2align	4, 0x90
.LBB1_10:                               # %.loopexit25.us.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_11:                               # %.loopexit25.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$32, %rax
	cmpq	%r15, %rax
	jl	.LBB1_11
	jmp	.LBB1_12
.LBB1_5:                                # %.loopexit26.i.preheader
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_6:                                # %.loopexit26.i
                                        # =>This Inner Loop Header: Depth=1
	addq	$8, %rax
	cmpq	%r14, %rax
	jl	.LBB1_6
.LBB1_7:                                # %matmul.exit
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
.LBB1_73:
	.cfi_def_cfa_offset 192
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_74:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_75:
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
