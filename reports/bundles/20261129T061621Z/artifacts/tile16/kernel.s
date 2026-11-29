	.text
	.file	"LLVMDialectModule"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function matmul
.LCPI0_0:
	.long	12                              # 0xc
	.long	13                              # 0xd
	.long	14                              # 0xe
	.long	15                              # 0xf
.LCPI0_1:
	.long	8                               # 0x8
	.long	9                               # 0x9
	.long	10                              # 0xa
	.long	11                              # 0xb
.LCPI0_2:
	.long	4                               # 0x4
	.long	5                               # 0x5
	.long	6                               # 0x6
	.long	7                               # 0x7
.LCPI0_3:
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
	jne	.LBB0_123
# %bb.1:
	cmpq	280(%rsp), %rcx
	jne	.LBB0_124
# %bb.2:
	movq	232(%rsp), %rax
	cmpq	288(%rsp), %rax
	jne	.LBB0_125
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
	movq	%r10, %rbx
	shlq	$7, %rbx
	shlq	$2, %r10
	movq	%r9, %rax
	shlq	$5, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	shlq	$2, %r9
	movq	%r9, 88(%rsp)                   # 8-byte Spill
	xorl	%esi, %esi
	movdqa	.LCPI0_0(%rip), %xmm0           # xmm0 = [12,13,14,15]
	movdqa	.LCPI0_1(%rip), %xmm1           # xmm1 = [8,9,10,11]
	movdqa	.LCPI0_2(%rip), %xmm2           # xmm2 = [4,5,6,7]
	movdqa	.LCPI0_3(%rip), %xmm3           # xmm3 = [0,1,2,3]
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
                                        #           Child Loop BB0_86 Depth 5
                                        #             Child Loop BB0_88 Depth 6
	leaq	8(%rsi), %rax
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
	addq	$256, 24(%rsp)                  # 8-byte Folded Spill
                                        # imm = 0x100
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
                                        #           Child Loop BB0_86 Depth 5
                                        #             Child Loop BB0_88 Depth 6
	leaq	64(%rdi), %rax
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
.LBB0_84:                               # %._crit_edge32.us.us.us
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
                                        #           Child Loop BB0_86 Depth 5
                                        #             Child Loop BB0_88 Depth 6
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	imulq	296(%rsp), %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	leaq	(%rax,%rcx,4), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %r9                   # 8-byte Reload
	movq	%rdi, %rsi
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_83:                               # %else140
                                        #   in Loop: Header=BB0_17 Depth=4
	addq	$16, %rsi
	addq	$64, %r9
	cmpq	%rdx, %rsi
	jge	.LBB0_84
.LBB0_17:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_86 Depth 5
                                        #             Child Loop BB0_88 Depth 6
	movl	%edx, %ecx
	subl	%esi, %ecx
	movd	%ecx, %xmm4
	pshufd	$0, %xmm4, %xmm4                # xmm4 = xmm4[0,0,0,0]
	movq	128(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%rsi,4), %rdi
	movdqa	%xmm4, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm1, %xmm6
	packssdw	%xmm5, %xmm6
	movdqa	%xmm4, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pcmpgtd	%xmm3, %xmm4
	packssdw	%xmm5, %xmm4
	packsswb	%xmm6, %xmm4
	pmovmskb	%xmm4, %r11d
	testb	$1, %r11b
	je	.LBB0_18
# %bb.19:                               # %cond.load
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	(%rdi), %xmm7                   # xmm7 = mem[0],zero,zero,zero
	jmp	.LBB0_20
	.p2align	4, 0x90
.LBB0_18:                               #   in Loop: Header=BB0_17 Depth=4
	xorps	%xmm7, %xmm7
.LBB0_20:                               # %else
                                        #   in Loop: Header=BB0_17 Depth=4
	pxor	%xmm6, %xmm6
	pxor	%xmm5, %xmm5
	pxor	%xmm4, %xmm4
	testb	$2, %r11b
	jne	.LBB0_21
# %bb.22:                               # %else65
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %r11b
	jne	.LBB0_23
.LBB0_24:                               # %else68
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %r11b
	jne	.LBB0_25
.LBB0_26:                               # %else71
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$16, %r11b
	jne	.LBB0_27
.LBB0_28:                               # %else74
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$32, %r11b
	jne	.LBB0_29
.LBB0_30:                               # %else77
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$64, %r11b
	jne	.LBB0_31
.LBB0_32:                               # %else80
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	%r11b, %r11b
	js	.LBB0_33
.LBB0_34:                               # %else83
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$256, %r11d                     # imm = 0x100
	jne	.LBB0_35
.LBB0_36:                               # %else86
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$512, %r11d                     # imm = 0x200
	jne	.LBB0_37
.LBB0_38:                               # %else89
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$1024, %r11d                    # imm = 0x400
	jne	.LBB0_39
.LBB0_40:                               # %else92
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$2048, %r11d                    # imm = 0x800
	jne	.LBB0_41
.LBB0_42:                               # %else95
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$4096, %r11d                    # imm = 0x1000
	jne	.LBB0_43
.LBB0_44:                               # %else98
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$8192, %r11d                    # imm = 0x2000
	jne	.LBB0_45
.LBB0_46:                               # %else101
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$16384, %r11d                   # imm = 0x4000
	jne	.LBB0_47
.LBB0_48:                               # %else104
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$32768, %r11d                   # imm = 0x8000
	jne	.LBB0_49
.LBB0_50:                               # %else107
                                        #   in Loop: Header=BB0_17 Depth=4
	testq	%r12, %r12
	jg	.LBB0_85
	jmp	.LBB0_51
	.p2align	4, 0x90
.LBB0_21:                               # %cond.load64
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	4(%rdi), %xmm8                  # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm7, %xmm8                    # xmm8 = xmm8[0],xmm7[0]
	shufps	$226, %xmm7, %xmm8              # xmm8 = xmm8[2,0],xmm7[2,3]
	movaps	%xmm8, %xmm7
	testb	$4, %r11b
	je	.LBB0_24
.LBB0_23:                               # %cond.load67
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	8(%rdi), %xmm8                  # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm7, %xmm8               # xmm8 = xmm8[0,0],xmm7[3,0]
	shufps	$132, %xmm8, %xmm7              # xmm7 = xmm7[0,1],xmm8[0,2]
	testb	$8, %r11b
	je	.LBB0_26
.LBB0_25:                               # %cond.load70
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	12(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm7, %xmm8              # xmm8 = xmm8[0,1],xmm7[2,3]
	shufps	$36, %xmm8, %xmm7               # xmm7 = xmm7[0,1],xmm8[2,0]
	testb	$16, %r11b
	je	.LBB0_28
.LBB0_27:                               # %cond.load73
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	16(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm6                    # xmm6 = xmm8[0],xmm6[1,2,3]
	testb	$32, %r11b
	je	.LBB0_30
.LBB0_29:                               # %cond.load76
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	20(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm6, %xmm8                    # xmm8 = xmm8[0],xmm6[0]
	shufps	$226, %xmm6, %xmm8              # xmm8 = xmm8[2,0],xmm6[2,3]
	movaps	%xmm8, %xmm6
	testb	$64, %r11b
	je	.LBB0_32
.LBB0_31:                               # %cond.load79
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	24(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm6, %xmm8               # xmm8 = xmm8[0,0],xmm6[3,0]
	shufps	$132, %xmm8, %xmm6              # xmm6 = xmm6[0,1],xmm8[0,2]
	testb	%r11b, %r11b
	jns	.LBB0_34
.LBB0_33:                               # %cond.load82
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	28(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm6, %xmm8              # xmm8 = xmm8[0,1],xmm6[2,3]
	shufps	$36, %xmm8, %xmm6               # xmm6 = xmm6[0,1],xmm8[2,0]
	testl	$256, %r11d                     # imm = 0x100
	je	.LBB0_36
.LBB0_35:                               # %cond.load85
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	32(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1,2,3]
	testl	$512, %r11d                     # imm = 0x200
	je	.LBB0_38
.LBB0_37:                               # %cond.load88
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	36(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm5, %xmm8                    # xmm8 = xmm8[0],xmm5[0]
	shufps	$226, %xmm5, %xmm8              # xmm8 = xmm8[2,0],xmm5[2,3]
	movaps	%xmm8, %xmm5
	testl	$1024, %r11d                    # imm = 0x400
	je	.LBB0_40
.LBB0_39:                               # %cond.load91
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	40(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm5, %xmm8               # xmm8 = xmm8[0,0],xmm5[3,0]
	shufps	$132, %xmm8, %xmm5              # xmm5 = xmm5[0,1],xmm8[0,2]
	testl	$2048, %r11d                    # imm = 0x800
	je	.LBB0_42
.LBB0_41:                               # %cond.load94
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	44(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm5, %xmm8              # xmm8 = xmm8[0,1],xmm5[2,3]
	shufps	$36, %xmm8, %xmm5               # xmm5 = xmm5[0,1],xmm8[2,0]
	testl	$4096, %r11d                    # imm = 0x1000
	je	.LBB0_44
.LBB0_43:                               # %cond.load97
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	48(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm4                    # xmm4 = xmm8[0],xmm4[1,2,3]
	testl	$8192, %r11d                    # imm = 0x2000
	je	.LBB0_46
.LBB0_45:                               # %cond.load100
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	52(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm4, %xmm8                    # xmm8 = xmm8[0],xmm4[0]
	shufps	$226, %xmm4, %xmm8              # xmm8 = xmm8[2,0],xmm4[2,3]
	movaps	%xmm8, %xmm4
	testl	$16384, %r11d                   # imm = 0x4000
	je	.LBB0_48
.LBB0_47:                               # %cond.load103
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	56(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm4, %xmm8               # xmm8 = xmm8[0,0],xmm4[3,0]
	shufps	$132, %xmm8, %xmm4              # xmm4 = xmm4[0,1],xmm8[0,2]
	testl	$32768, %r11d                   # imm = 0x8000
	je	.LBB0_50
.LBB0_49:                               # %cond.load106
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	60(%rdi), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm4, %xmm8              # xmm8 = xmm8[0,1],xmm4[2,3]
	shufps	$36, %xmm8, %xmm4               # xmm4 = xmm4[0,1],xmm8[2,0]
	testq	%r12, %r12
	jle	.LBB0_51
.LBB0_85:                               # %.lr.ph29.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	%r9, %r15
	xorl	%r14d, %r14d
	jmp	.LBB0_86
	.p2align	4, 0x90
.LBB0_122:                              # %.loopexit.us.us.us
                                        #   in Loop: Header=BB0_86 Depth=5
	addq	%rbx, %r15
	subq	$-128, %rdx
	movq	%r13, %r14
	cmpq	%r12, %r13
	jge	.LBB0_51
.LBB0_86:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB0_88 Depth 6
	leaq	32(%r14), %r13
	cmpq	%r12, %r13
	movq	%r12, %r8
	cmovbq	%r13, %r8
	cmpq	%r8, %r14
	jge	.LBB0_122
# %bb.87:                               # %.lr.ph.us.us.us.preheader
                                        #   in Loop: Header=BB0_86 Depth=5
	movq	%r15, %rbp
	xorl	%ecx, %ecx
	jmp	.LBB0_88
	.p2align	4, 0x90
.LBB0_121:                              # %else188
                                        #   in Loop: Header=BB0_88 Depth=6
	shufps	$0, %xmm12, %xmm12              # xmm12 = xmm12[0,0,0,0]
	mulps	%xmm12, %xmm11
	addps	%xmm11, %xmm4
	mulps	%xmm12, %xmm10
	addps	%xmm10, %xmm5
	mulps	%xmm12, %xmm9
	addps	%xmm9, %xmm6
	mulps	%xmm8, %xmm12
	addps	%xmm12, %xmm7
	leaq	(%r14,%rcx), %rax
	incq	%rax
	incq	%rcx
	addq	%r10, %rbp
	cmpq	%r8, %rax
	jge	.LBB0_122
.LBB0_88:                               # %.lr.ph.us.us.us
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        #       Parent Loop BB0_16 Depth=3
                                        #         Parent Loop BB0_17 Depth=4
                                        #           Parent Loop BB0_86 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	testb	$1, %r11b
	je	.LBB0_89
# %bb.90:                               # %cond.load142
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	(%rbp), %xmm8                   # xmm8 = mem[0],zero,zero,zero
	jmp	.LBB0_91
	.p2align	4, 0x90
.LBB0_89:                               #   in Loop: Header=BB0_88 Depth=6
	xorps	%xmm8, %xmm8
.LBB0_91:                               # %else143
                                        #   in Loop: Header=BB0_88 Depth=6
	xorps	%xmm9, %xmm9
	xorps	%xmm10, %xmm10
	xorps	%xmm11, %xmm11
	testb	$2, %r11b
	jne	.LBB0_92
# %bb.93:                               # %else146
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	$4, %r11b
	jne	.LBB0_94
.LBB0_95:                               # %else149
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	$8, %r11b
	jne	.LBB0_96
.LBB0_97:                               # %else152
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	$16, %r11b
	jne	.LBB0_98
.LBB0_99:                               # %else155
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	$32, %r11b
	jne	.LBB0_100
.LBB0_101:                              # %else158
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	$64, %r11b
	jne	.LBB0_102
.LBB0_103:                              # %else161
                                        #   in Loop: Header=BB0_88 Depth=6
	testb	%r11b, %r11b
	js	.LBB0_104
.LBB0_105:                              # %else164
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$256, %r11d                     # imm = 0x100
	jne	.LBB0_106
.LBB0_107:                              # %else167
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$512, %r11d                     # imm = 0x200
	jne	.LBB0_108
.LBB0_109:                              # %else170
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	(%rdx,%rcx,4), %xmm12           # xmm12 = mem[0],zero,zero,zero
	testl	$1024, %r11d                    # imm = 0x400
	jne	.LBB0_110
.LBB0_111:                              # %else173
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$2048, %r11d                    # imm = 0x800
	jne	.LBB0_112
.LBB0_113:                              # %else176
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$4096, %r11d                    # imm = 0x1000
	jne	.LBB0_114
.LBB0_115:                              # %else179
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$8192, %r11d                    # imm = 0x2000
	jne	.LBB0_116
.LBB0_117:                              # %else182
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$16384, %r11d                   # imm = 0x4000
	jne	.LBB0_118
.LBB0_119:                              # %else185
                                        #   in Loop: Header=BB0_88 Depth=6
	testl	$32768, %r11d                   # imm = 0x8000
	je	.LBB0_121
	jmp	.LBB0_120
	.p2align	4, 0x90
.LBB0_92:                               # %cond.load145
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	4(%rbp), %xmm12                 # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm8, %xmm12                   # xmm12 = xmm12[0],xmm8[0]
	shufps	$226, %xmm8, %xmm12             # xmm12 = xmm12[2,0],xmm8[2,3]
	movaps	%xmm12, %xmm8
	testb	$4, %r11b
	je	.LBB0_95
.LBB0_94:                               # %cond.load148
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	8(%rbp), %xmm12                 # xmm12 = mem[0],zero,zero,zero
	shufps	$48, %xmm8, %xmm12              # xmm12 = xmm12[0,0],xmm8[3,0]
	shufps	$132, %xmm12, %xmm8             # xmm8 = xmm8[0,1],xmm12[0,2]
	testb	$8, %r11b
	je	.LBB0_97
.LBB0_96:                               # %cond.load151
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	12(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$228, %xmm8, %xmm12             # xmm12 = xmm12[0,1],xmm8[2,3]
	shufps	$36, %xmm12, %xmm8              # xmm8 = xmm8[0,1],xmm12[2,0]
	testb	$16, %r11b
	je	.LBB0_99
.LBB0_98:                               # %cond.load154
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	16(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movss	%xmm12, %xmm9                   # xmm9 = xmm12[0],xmm9[1,2,3]
	testb	$32, %r11b
	je	.LBB0_101
.LBB0_100:                              # %cond.load157
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	20(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm9, %xmm12                   # xmm12 = xmm12[0],xmm9[0]
	shufps	$226, %xmm9, %xmm12             # xmm12 = xmm12[2,0],xmm9[2,3]
	movaps	%xmm12, %xmm9
	testb	$64, %r11b
	je	.LBB0_103
.LBB0_102:                              # %cond.load160
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	24(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$48, %xmm9, %xmm12              # xmm12 = xmm12[0,0],xmm9[3,0]
	shufps	$132, %xmm12, %xmm9             # xmm9 = xmm9[0,1],xmm12[0,2]
	testb	%r11b, %r11b
	jns	.LBB0_105
.LBB0_104:                              # %cond.load163
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	28(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$228, %xmm9, %xmm12             # xmm12 = xmm12[0,1],xmm9[2,3]
	shufps	$36, %xmm12, %xmm9              # xmm9 = xmm9[0,1],xmm12[2,0]
	testl	$256, %r11d                     # imm = 0x100
	je	.LBB0_107
.LBB0_106:                              # %cond.load166
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	32(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movss	%xmm12, %xmm10                  # xmm10 = xmm12[0],xmm10[1,2,3]
	testl	$512, %r11d                     # imm = 0x200
	je	.LBB0_109
.LBB0_108:                              # %cond.load169
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	36(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm10, %xmm12                  # xmm12 = xmm12[0],xmm10[0]
	shufps	$226, %xmm10, %xmm12            # xmm12 = xmm12[2,0],xmm10[2,3]
	movaps	%xmm12, %xmm10
	movss	(%rdx,%rcx,4), %xmm12           # xmm12 = mem[0],zero,zero,zero
	testl	$1024, %r11d                    # imm = 0x400
	je	.LBB0_111
.LBB0_110:                              # %cond.load172
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	40(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$48, %xmm10, %xmm13             # xmm13 = xmm13[0,0],xmm10[3,0]
	shufps	$132, %xmm13, %xmm10            # xmm10 = xmm10[0,1],xmm13[0,2]
	testl	$2048, %r11d                    # imm = 0x800
	je	.LBB0_113
.LBB0_112:                              # %cond.load175
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	44(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$228, %xmm10, %xmm13            # xmm13 = xmm13[0,1],xmm10[2,3]
	shufps	$36, %xmm13, %xmm10             # xmm10 = xmm10[0,1],xmm13[2,0]
	testl	$4096, %r11d                    # imm = 0x1000
	je	.LBB0_115
.LBB0_114:                              # %cond.load178
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	48(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	movss	%xmm13, %xmm11                  # xmm11 = xmm13[0],xmm11[1,2,3]
	testl	$8192, %r11d                    # imm = 0x2000
	je	.LBB0_117
.LBB0_116:                              # %cond.load181
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	52(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	movlhps	%xmm11, %xmm13                  # xmm13 = xmm13[0],xmm11[0]
	shufps	$226, %xmm11, %xmm13            # xmm13 = xmm13[2,0],xmm11[2,3]
	movaps	%xmm13, %xmm11
	testl	$16384, %r11d                   # imm = 0x4000
	je	.LBB0_119
.LBB0_118:                              # %cond.load184
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	56(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$48, %xmm11, %xmm13             # xmm13 = xmm13[0,0],xmm11[3,0]
	shufps	$132, %xmm13, %xmm11            # xmm11 = xmm11[0,1],xmm13[0,2]
	testl	$32768, %r11d                   # imm = 0x8000
	je	.LBB0_121
.LBB0_120:                              # %cond.load187
                                        #   in Loop: Header=BB0_88 Depth=6
	movss	60(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$228, %xmm11, %xmm13            # xmm13 = xmm13[0,1],xmm11[2,3]
	shufps	$36, %xmm13, %xmm11             # xmm11 = xmm11[0,1],xmm13[2,0]
	jmp	.LBB0_121
	.p2align	4, 0x90
.LBB0_51:                               # %._crit_edge.us.us.us
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$1, %r11b
	jne	.LBB0_52
# %bb.53:                               # %else110
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$2, %r11b
	movq	120(%rsp), %rdx                 # 8-byte Reload
	jne	.LBB0_54
.LBB0_55:                               # %else112
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$4, %r11b
	jne	.LBB0_56
.LBB0_57:                               # %else114
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$8, %r11b
	jne	.LBB0_58
.LBB0_59:                               # %else116
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$16, %r11b
	jne	.LBB0_60
.LBB0_61:                               # %else118
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$32, %r11b
	jne	.LBB0_62
.LBB0_63:                               # %else120
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	$64, %r11b
	jne	.LBB0_64
.LBB0_65:                               # %else122
                                        #   in Loop: Header=BB0_17 Depth=4
	testb	%r11b, %r11b
	js	.LBB0_66
.LBB0_67:                               # %else124
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$256, %r11d                     # imm = 0x100
	jne	.LBB0_68
.LBB0_69:                               # %else126
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$512, %r11d                     # imm = 0x200
	jne	.LBB0_70
.LBB0_71:                               # %else128
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$1024, %r11d                    # imm = 0x400
	jne	.LBB0_72
.LBB0_73:                               # %else130
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$2048, %r11d                    # imm = 0x800
	jne	.LBB0_74
.LBB0_75:                               # %else132
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$4096, %r11d                    # imm = 0x1000
	jne	.LBB0_76
.LBB0_77:                               # %else134
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$8192, %r11d                    # imm = 0x2000
	jne	.LBB0_78
.LBB0_79:                               # %else136
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$16384, %r11d                   # imm = 0x4000
	jne	.LBB0_80
.LBB0_81:                               # %else138
                                        #   in Loop: Header=BB0_17 Depth=4
	testl	$32768, %r11d                   # imm = 0x8000
	je	.LBB0_83
	jmp	.LBB0_82
	.p2align	4, 0x90
.LBB0_52:                               # %cond.store
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm7, (%rdi)
	testb	$2, %r11b
	movq	120(%rsp), %rdx                 # 8-byte Reload
	je	.LBB0_55
.LBB0_54:                               # %cond.store111
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm7, %xmm8
	shufps	$85, %xmm7, %xmm8               # xmm8 = xmm8[1,1],xmm7[1,1]
	movss	%xmm8, 4(%rdi)
	testb	$4, %r11b
	je	.LBB0_57
.LBB0_56:                               # %cond.store113
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm7, %xmm8
	unpckhpd	%xmm7, %xmm8                    # xmm8 = xmm8[1],xmm7[1]
	movss	%xmm8, 8(%rdi)
	testb	$8, %r11b
	je	.LBB0_59
.LBB0_58:                               # %cond.store115
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm7, %xmm7              # xmm7 = xmm7[3,3,3,3]
	movss	%xmm7, 12(%rdi)
	testb	$16, %r11b
	je	.LBB0_61
.LBB0_60:                               # %cond.store117
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm6, 16(%rdi)
	testb	$32, %r11b
	je	.LBB0_63
.LBB0_62:                               # %cond.store119
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm6, %xmm7
	shufps	$85, %xmm6, %xmm7               # xmm7 = xmm7[1,1],xmm6[1,1]
	movss	%xmm7, 20(%rdi)
	testb	$64, %r11b
	je	.LBB0_65
.LBB0_64:                               # %cond.store121
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm6, %xmm7
	unpckhpd	%xmm6, %xmm7                    # xmm7 = xmm7[1],xmm6[1]
	movss	%xmm7, 24(%rdi)
	testb	%r11b, %r11b
	jns	.LBB0_67
.LBB0_66:                               # %cond.store123
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm6, %xmm6              # xmm6 = xmm6[3,3,3,3]
	movss	%xmm6, 28(%rdi)
	testl	$256, %r11d                     # imm = 0x100
	je	.LBB0_69
.LBB0_68:                               # %cond.store125
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm5, 32(%rdi)
	testl	$512, %r11d                     # imm = 0x200
	je	.LBB0_71
.LBB0_70:                               # %cond.store127
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm5, %xmm6
	shufps	$85, %xmm5, %xmm6               # xmm6 = xmm6[1,1],xmm5[1,1]
	movss	%xmm6, 36(%rdi)
	testl	$1024, %r11d                    # imm = 0x400
	je	.LBB0_73
.LBB0_72:                               # %cond.store129
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm5, %xmm6
	unpckhpd	%xmm5, %xmm6                    # xmm6 = xmm6[1],xmm5[1]
	movss	%xmm6, 40(%rdi)
	testl	$2048, %r11d                    # imm = 0x800
	je	.LBB0_75
.LBB0_74:                               # %cond.store131
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm5, %xmm5              # xmm5 = xmm5[3,3,3,3]
	movss	%xmm5, 44(%rdi)
	testl	$4096, %r11d                    # imm = 0x1000
	je	.LBB0_77
.LBB0_76:                               # %cond.store133
                                        #   in Loop: Header=BB0_17 Depth=4
	movss	%xmm4, 48(%rdi)
	testl	$8192, %r11d                    # imm = 0x2000
	je	.LBB0_79
.LBB0_78:                               # %cond.store135
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm4, %xmm5
	shufps	$85, %xmm4, %xmm5               # xmm5 = xmm5[1,1],xmm4[1,1]
	movss	%xmm5, 52(%rdi)
	testl	$16384, %r11d                   # imm = 0x4000
	je	.LBB0_81
.LBB0_80:                               # %cond.store137
                                        #   in Loop: Header=BB0_17 Depth=4
	movaps	%xmm4, %xmm5
	unpckhpd	%xmm4, %xmm5                    # xmm5 = xmm5[1],xmm4[1]
	movss	%xmm5, 56(%rdi)
	testl	$32768, %r11d                   # imm = 0x8000
	je	.LBB0_83
.LBB0_82:                               # %cond.store139
                                        #   in Loop: Header=BB0_17 Depth=4
	shufps	$255, %xmm4, %xmm4              # xmm4 = xmm4[3,3,3,3]
	movss	%xmm4, 60(%rdi)
	jmp	.LBB0_83
	.p2align	4, 0x90
.LBB0_10:                               # %.loopexit25.us.preheader
                                        #   in Loop: Header=BB0_9 Depth=1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_11:                               # %.loopexit25.us
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$64, %rax
	cmpq	%rdx, %rax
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
.LBB0_123:
	.cfi_def_cfa_offset 192
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_124:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_125:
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
	.long	12                              # 0xc
	.long	13                              # 0xd
	.long	14                              # 0xe
	.long	15                              # 0xf
.LCPI1_1:
	.long	8                               # 0x8
	.long	9                               # 0x9
	.long	10                              # 0xa
	.long	11                              # 0xb
.LCPI1_2:
	.long	4                               # 0x4
	.long	5                               # 0x5
	.long	6                               # 0x6
	.long	7                               # 0x7
.LCPI1_3:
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
	jne	.LBB1_123
# %bb.1:
	movq	24(%rdi), %r11
	cmpq	24(%rdx), %r11
	jne	.LBB1_124
# %bb.2:
	movq	32(%rsi), %r9
	cmpq	32(%rdx), %r9
	jne	.LBB1_125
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
	movq	%rsi, %rbx
	shlq	$7, %rbx
	shlq	$2, %rsi
	movq	%r14, %rax
	shlq	$5, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	shlq	$2, %r14
	movq	%r14, 104(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	movdqa	.LCPI1_0(%rip), %xmm0           # xmm0 = [12,13,14,15]
	movdqa	.LCPI1_1(%rip), %xmm1           # xmm1 = [8,9,10,11]
	movdqa	.LCPI1_2(%rip), %xmm2           # xmm2 = [4,5,6,7]
	movdqa	.LCPI1_3(%rip), %xmm3           # xmm3 = [0,1,2,3]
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
                                        #           Child Loop BB1_86 Depth 5
                                        #             Child Loop BB1_88 Depth 6
	leaq	8(%rcx), %rax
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
	addq	$256, 32(%rsp)                  # 8-byte Folded Spill
                                        # imm = 0x100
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
                                        #           Child Loop BB1_86 Depth 5
                                        #             Child Loop BB1_88 Depth 6
	leaq	64(%r11), %rax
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
.LBB1_84:                               # %._crit_edge32.us.us.us.i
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
                                        #           Child Loop BB1_86 Depth 5
                                        #             Child Loop BB1_88 Depth 6
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	imulq	96(%rsp), %rax                  # 8-byte Folded Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %rdi                  # 8-byte Reload
	jmp	.LBB1_17
	.p2align	4, 0x90
.LBB1_83:                               # %else147
                                        #   in Loop: Header=BB1_17 Depth=4
	addq	$16, %r11
	addq	$64, %rdi
	cmpq	%r8, %r11
	jge	.LBB1_84
.LBB1_17:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB1_86 Depth 5
                                        #             Child Loop BB1_88 Depth 6
	movl	%r8d, %eax
	subl	%r11d, %eax
	movd	%eax, %xmm4
	pshufd	$0, %xmm4, %xmm4                # xmm4 = xmm4[0,0,0,0]
	movq	144(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%r11,4), %rdx
	movdqa	%xmm4, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm1, %xmm6
	packssdw	%xmm5, %xmm6
	movdqa	%xmm4, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pcmpgtd	%xmm3, %xmm4
	packssdw	%xmm5, %xmm4
	packsswb	%xmm6, %xmm4
	pmovmskb	%xmm4, %r9d
	testb	$1, %r9b
	je	.LBB1_18
# %bb.19:                               # %cond.load
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	(%rdx), %xmm7                   # xmm7 = mem[0],zero,zero,zero
	jmp	.LBB1_20
	.p2align	4, 0x90
.LBB1_18:                               #   in Loop: Header=BB1_17 Depth=4
	xorps	%xmm7, %xmm7
.LBB1_20:                               # %else
                                        #   in Loop: Header=BB1_17 Depth=4
	pxor	%xmm6, %xmm6
	pxor	%xmm5, %xmm5
	pxor	%xmm4, %xmm4
	testb	$2, %r9b
	jne	.LBB1_21
# %bb.22:                               # %else72
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %r9b
	jne	.LBB1_23
.LBB1_24:                               # %else75
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %r9b
	jne	.LBB1_25
.LBB1_26:                               # %else78
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$16, %r9b
	jne	.LBB1_27
.LBB1_28:                               # %else81
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$32, %r9b
	jne	.LBB1_29
.LBB1_30:                               # %else84
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$64, %r9b
	jne	.LBB1_31
.LBB1_32:                               # %else87
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	%r9b, %r9b
	js	.LBB1_33
.LBB1_34:                               # %else90
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$256, %r9d                      # imm = 0x100
	jne	.LBB1_35
.LBB1_36:                               # %else93
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$512, %r9d                      # imm = 0x200
	jne	.LBB1_37
.LBB1_38:                               # %else96
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$1024, %r9d                     # imm = 0x400
	jne	.LBB1_39
.LBB1_40:                               # %else99
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$2048, %r9d                     # imm = 0x800
	jne	.LBB1_41
.LBB1_42:                               # %else102
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$4096, %r9d                     # imm = 0x1000
	jne	.LBB1_43
.LBB1_44:                               # %else105
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$8192, %r9d                     # imm = 0x2000
	jne	.LBB1_45
.LBB1_46:                               # %else108
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$16384, %r9d                    # imm = 0x4000
	jne	.LBB1_47
.LBB1_48:                               # %else111
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$32768, %r9d                    # imm = 0x8000
	jne	.LBB1_49
.LBB1_50:                               # %else114
                                        #   in Loop: Header=BB1_17 Depth=4
	testq	%r12, %r12
	jg	.LBB1_85
	jmp	.LBB1_51
	.p2align	4, 0x90
.LBB1_21:                               # %cond.load71
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	4(%rdx), %xmm8                  # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm7, %xmm8                    # xmm8 = xmm8[0],xmm7[0]
	shufps	$226, %xmm7, %xmm8              # xmm8 = xmm8[2,0],xmm7[2,3]
	movaps	%xmm8, %xmm7
	testb	$4, %r9b
	je	.LBB1_24
.LBB1_23:                               # %cond.load74
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	8(%rdx), %xmm8                  # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm7, %xmm8               # xmm8 = xmm8[0,0],xmm7[3,0]
	shufps	$132, %xmm8, %xmm7              # xmm7 = xmm7[0,1],xmm8[0,2]
	testb	$8, %r9b
	je	.LBB1_26
.LBB1_25:                               # %cond.load77
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	12(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm7, %xmm8              # xmm8 = xmm8[0,1],xmm7[2,3]
	shufps	$36, %xmm8, %xmm7               # xmm7 = xmm7[0,1],xmm8[2,0]
	testb	$16, %r9b
	je	.LBB1_28
.LBB1_27:                               # %cond.load80
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	16(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm6                    # xmm6 = xmm8[0],xmm6[1,2,3]
	testb	$32, %r9b
	je	.LBB1_30
.LBB1_29:                               # %cond.load83
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	20(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm6, %xmm8                    # xmm8 = xmm8[0],xmm6[0]
	shufps	$226, %xmm6, %xmm8              # xmm8 = xmm8[2,0],xmm6[2,3]
	movaps	%xmm8, %xmm6
	testb	$64, %r9b
	je	.LBB1_32
.LBB1_31:                               # %cond.load86
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	24(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm6, %xmm8               # xmm8 = xmm8[0,0],xmm6[3,0]
	shufps	$132, %xmm8, %xmm6              # xmm6 = xmm6[0,1],xmm8[0,2]
	testb	%r9b, %r9b
	jns	.LBB1_34
.LBB1_33:                               # %cond.load89
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	28(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm6, %xmm8              # xmm8 = xmm8[0,1],xmm6[2,3]
	shufps	$36, %xmm8, %xmm6               # xmm6 = xmm6[0,1],xmm8[2,0]
	testl	$256, %r9d                      # imm = 0x100
	je	.LBB1_36
.LBB1_35:                               # %cond.load92
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	32(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1,2,3]
	testl	$512, %r9d                      # imm = 0x200
	je	.LBB1_38
.LBB1_37:                               # %cond.load95
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	36(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm5, %xmm8                    # xmm8 = xmm8[0],xmm5[0]
	shufps	$226, %xmm5, %xmm8              # xmm8 = xmm8[2,0],xmm5[2,3]
	movaps	%xmm8, %xmm5
	testl	$1024, %r9d                     # imm = 0x400
	je	.LBB1_40
.LBB1_39:                               # %cond.load98
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	40(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm5, %xmm8               # xmm8 = xmm8[0,0],xmm5[3,0]
	shufps	$132, %xmm8, %xmm5              # xmm5 = xmm5[0,1],xmm8[0,2]
	testl	$2048, %r9d                     # imm = 0x800
	je	.LBB1_42
.LBB1_41:                               # %cond.load101
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	44(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm5, %xmm8              # xmm8 = xmm8[0,1],xmm5[2,3]
	shufps	$36, %xmm8, %xmm5               # xmm5 = xmm5[0,1],xmm8[2,0]
	testl	$4096, %r9d                     # imm = 0x1000
	je	.LBB1_44
.LBB1_43:                               # %cond.load104
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	48(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movss	%xmm8, %xmm4                    # xmm4 = xmm8[0],xmm4[1,2,3]
	testl	$8192, %r9d                     # imm = 0x2000
	je	.LBB1_46
.LBB1_45:                               # %cond.load107
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	52(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	movlhps	%xmm4, %xmm8                    # xmm8 = xmm8[0],xmm4[0]
	shufps	$226, %xmm4, %xmm8              # xmm8 = xmm8[2,0],xmm4[2,3]
	movaps	%xmm8, %xmm4
	testl	$16384, %r9d                    # imm = 0x4000
	je	.LBB1_48
.LBB1_47:                               # %cond.load110
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	56(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$48, %xmm4, %xmm8               # xmm8 = xmm8[0,0],xmm4[3,0]
	shufps	$132, %xmm8, %xmm4              # xmm4 = xmm4[0,1],xmm8[0,2]
	testl	$32768, %r9d                    # imm = 0x8000
	je	.LBB1_50
.LBB1_49:                               # %cond.load113
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	60(%rdx), %xmm8                 # xmm8 = mem[0],zero,zero,zero
	shufps	$228, %xmm4, %xmm8              # xmm8 = xmm8[0,1],xmm4[2,3]
	shufps	$36, %xmm8, %xmm4               # xmm4 = xmm4[0,1],xmm8[2,0]
	testq	%r12, %r12
	jle	.LBB1_51
.LBB1_85:                               # %.lr.ph29.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	movq	8(%rsp), %r10                   # 8-byte Reload
	movq	%rdi, %rax
	xorl	%r14d, %r14d
	jmp	.LBB1_86
	.p2align	4, 0x90
.LBB1_122:                              # %.loopexit.us.us.us.i
                                        #   in Loop: Header=BB1_86 Depth=5
	addq	%rbx, %rax
	subq	$-128, %r10
	movq	%r13, %r14
	cmpq	%r12, %r13
	jge	.LBB1_51
.LBB1_86:                               #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        # =>        This Loop Header: Depth=5
                                        #             Child Loop BB1_88 Depth 6
	leaq	32(%r14), %r13
	cmpq	%r12, %r13
	movq	%r12, %rcx
	cmovbq	%r13, %rcx
	cmpq	%rcx, %r14
	jge	.LBB1_122
# %bb.87:                               # %.lr.ph.us.us.us.i.preheader
                                        #   in Loop: Header=BB1_86 Depth=5
	movq	%rax, %rbp
	xorl	%r15d, %r15d
	jmp	.LBB1_88
	.p2align	4, 0x90
.LBB1_121:                              # %else195
                                        #   in Loop: Header=BB1_88 Depth=6
	shufps	$0, %xmm12, %xmm12              # xmm12 = xmm12[0,0,0,0]
	mulps	%xmm12, %xmm11
	addps	%xmm11, %xmm4
	mulps	%xmm12, %xmm10
	addps	%xmm10, %xmm5
	mulps	%xmm12, %xmm9
	addps	%xmm9, %xmm6
	mulps	%xmm8, %xmm12
	addps	%xmm12, %xmm7
	leaq	(%r14,%r15), %r8
	incq	%r8
	incq	%r15
	addq	%rsi, %rbp
	cmpq	%rcx, %r8
	jge	.LBB1_122
.LBB1_88:                               # %.lr.ph.us.us.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        #     Parent Loop BB1_14 Depth=2
                                        #       Parent Loop BB1_16 Depth=3
                                        #         Parent Loop BB1_17 Depth=4
                                        #           Parent Loop BB1_86 Depth=5
                                        # =>          This Inner Loop Header: Depth=6
	testb	$1, %r9b
	je	.LBB1_89
# %bb.90:                               # %cond.load149
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	(%rbp), %xmm8                   # xmm8 = mem[0],zero,zero,zero
	jmp	.LBB1_91
	.p2align	4, 0x90
.LBB1_89:                               #   in Loop: Header=BB1_88 Depth=6
	xorps	%xmm8, %xmm8
.LBB1_91:                               # %else150
                                        #   in Loop: Header=BB1_88 Depth=6
	xorps	%xmm9, %xmm9
	xorps	%xmm10, %xmm10
	xorps	%xmm11, %xmm11
	testb	$2, %r9b
	jne	.LBB1_92
# %bb.93:                               # %else153
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	$4, %r9b
	jne	.LBB1_94
.LBB1_95:                               # %else156
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	$8, %r9b
	jne	.LBB1_96
.LBB1_97:                               # %else159
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	$16, %r9b
	jne	.LBB1_98
.LBB1_99:                               # %else162
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	$32, %r9b
	jne	.LBB1_100
.LBB1_101:                              # %else165
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	$64, %r9b
	jne	.LBB1_102
.LBB1_103:                              # %else168
                                        #   in Loop: Header=BB1_88 Depth=6
	testb	%r9b, %r9b
	js	.LBB1_104
.LBB1_105:                              # %else171
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$256, %r9d                      # imm = 0x100
	jne	.LBB1_106
.LBB1_107:                              # %else174
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$512, %r9d                      # imm = 0x200
	jne	.LBB1_108
.LBB1_109:                              # %else177
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	(%r10,%r15,4), %xmm12           # xmm12 = mem[0],zero,zero,zero
	testl	$1024, %r9d                     # imm = 0x400
	jne	.LBB1_110
.LBB1_111:                              # %else180
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$2048, %r9d                     # imm = 0x800
	jne	.LBB1_112
.LBB1_113:                              # %else183
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$4096, %r9d                     # imm = 0x1000
	jne	.LBB1_114
.LBB1_115:                              # %else186
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$8192, %r9d                     # imm = 0x2000
	jne	.LBB1_116
.LBB1_117:                              # %else189
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$16384, %r9d                    # imm = 0x4000
	jne	.LBB1_118
.LBB1_119:                              # %else192
                                        #   in Loop: Header=BB1_88 Depth=6
	testl	$32768, %r9d                    # imm = 0x8000
	je	.LBB1_121
	jmp	.LBB1_120
	.p2align	4, 0x90
.LBB1_92:                               # %cond.load152
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	4(%rbp), %xmm12                 # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm8, %xmm12                   # xmm12 = xmm12[0],xmm8[0]
	shufps	$226, %xmm8, %xmm12             # xmm12 = xmm12[2,0],xmm8[2,3]
	movaps	%xmm12, %xmm8
	testb	$4, %r9b
	je	.LBB1_95
.LBB1_94:                               # %cond.load155
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	8(%rbp), %xmm12                 # xmm12 = mem[0],zero,zero,zero
	shufps	$48, %xmm8, %xmm12              # xmm12 = xmm12[0,0],xmm8[3,0]
	shufps	$132, %xmm12, %xmm8             # xmm8 = xmm8[0,1],xmm12[0,2]
	testb	$8, %r9b
	je	.LBB1_97
.LBB1_96:                               # %cond.load158
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	12(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$228, %xmm8, %xmm12             # xmm12 = xmm12[0,1],xmm8[2,3]
	shufps	$36, %xmm12, %xmm8              # xmm8 = xmm8[0,1],xmm12[2,0]
	testb	$16, %r9b
	je	.LBB1_99
.LBB1_98:                               # %cond.load161
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	16(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movss	%xmm12, %xmm9                   # xmm9 = xmm12[0],xmm9[1,2,3]
	testb	$32, %r9b
	je	.LBB1_101
.LBB1_100:                              # %cond.load164
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	20(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm9, %xmm12                   # xmm12 = xmm12[0],xmm9[0]
	shufps	$226, %xmm9, %xmm12             # xmm12 = xmm12[2,0],xmm9[2,3]
	movaps	%xmm12, %xmm9
	testb	$64, %r9b
	je	.LBB1_103
.LBB1_102:                              # %cond.load167
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	24(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$48, %xmm9, %xmm12              # xmm12 = xmm12[0,0],xmm9[3,0]
	shufps	$132, %xmm12, %xmm9             # xmm9 = xmm9[0,1],xmm12[0,2]
	testb	%r9b, %r9b
	jns	.LBB1_105
.LBB1_104:                              # %cond.load170
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	28(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	shufps	$228, %xmm9, %xmm12             # xmm12 = xmm12[0,1],xmm9[2,3]
	shufps	$36, %xmm12, %xmm9              # xmm9 = xmm9[0,1],xmm12[2,0]
	testl	$256, %r9d                      # imm = 0x100
	je	.LBB1_107
.LBB1_106:                              # %cond.load173
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	32(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movss	%xmm12, %xmm10                  # xmm10 = xmm12[0],xmm10[1,2,3]
	testl	$512, %r9d                      # imm = 0x200
	je	.LBB1_109
.LBB1_108:                              # %cond.load176
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	36(%rbp), %xmm12                # xmm12 = mem[0],zero,zero,zero
	movlhps	%xmm10, %xmm12                  # xmm12 = xmm12[0],xmm10[0]
	shufps	$226, %xmm10, %xmm12            # xmm12 = xmm12[2,0],xmm10[2,3]
	movaps	%xmm12, %xmm10
	movss	(%r10,%r15,4), %xmm12           # xmm12 = mem[0],zero,zero,zero
	testl	$1024, %r9d                     # imm = 0x400
	je	.LBB1_111
.LBB1_110:                              # %cond.load179
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	40(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$48, %xmm10, %xmm13             # xmm13 = xmm13[0,0],xmm10[3,0]
	shufps	$132, %xmm13, %xmm10            # xmm10 = xmm10[0,1],xmm13[0,2]
	testl	$2048, %r9d                     # imm = 0x800
	je	.LBB1_113
.LBB1_112:                              # %cond.load182
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	44(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$228, %xmm10, %xmm13            # xmm13 = xmm13[0,1],xmm10[2,3]
	shufps	$36, %xmm13, %xmm10             # xmm10 = xmm10[0,1],xmm13[2,0]
	testl	$4096, %r9d                     # imm = 0x1000
	je	.LBB1_115
.LBB1_114:                              # %cond.load185
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	48(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	movss	%xmm13, %xmm11                  # xmm11 = xmm13[0],xmm11[1,2,3]
	testl	$8192, %r9d                     # imm = 0x2000
	je	.LBB1_117
.LBB1_116:                              # %cond.load188
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	52(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	movlhps	%xmm11, %xmm13                  # xmm13 = xmm13[0],xmm11[0]
	shufps	$226, %xmm11, %xmm13            # xmm13 = xmm13[2,0],xmm11[2,3]
	movaps	%xmm13, %xmm11
	testl	$16384, %r9d                    # imm = 0x4000
	je	.LBB1_119
.LBB1_118:                              # %cond.load191
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	56(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$48, %xmm11, %xmm13             # xmm13 = xmm13[0,0],xmm11[3,0]
	shufps	$132, %xmm13, %xmm11            # xmm11 = xmm11[0,1],xmm13[0,2]
	testl	$32768, %r9d                    # imm = 0x8000
	je	.LBB1_121
.LBB1_120:                              # %cond.load194
                                        #   in Loop: Header=BB1_88 Depth=6
	movss	60(%rbp), %xmm13                # xmm13 = mem[0],zero,zero,zero
	shufps	$228, %xmm11, %xmm13            # xmm13 = xmm13[0,1],xmm11[2,3]
	shufps	$36, %xmm13, %xmm11             # xmm11 = xmm11[0,1],xmm13[2,0]
	jmp	.LBB1_121
	.p2align	4, 0x90
.LBB1_51:                               # %._crit_edge.us.us.us.i
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$1, %r9b
	jne	.LBB1_52
# %bb.53:                               # %else117
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$2, %r9b
	movq	136(%rsp), %r8                  # 8-byte Reload
	jne	.LBB1_54
.LBB1_55:                               # %else119
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$4, %r9b
	jne	.LBB1_56
.LBB1_57:                               # %else121
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$8, %r9b
	jne	.LBB1_58
.LBB1_59:                               # %else123
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$16, %r9b
	jne	.LBB1_60
.LBB1_61:                               # %else125
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$32, %r9b
	jne	.LBB1_62
.LBB1_63:                               # %else127
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	$64, %r9b
	jne	.LBB1_64
.LBB1_65:                               # %else129
                                        #   in Loop: Header=BB1_17 Depth=4
	testb	%r9b, %r9b
	js	.LBB1_66
.LBB1_67:                               # %else131
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$256, %r9d                      # imm = 0x100
	jne	.LBB1_68
.LBB1_69:                               # %else133
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$512, %r9d                      # imm = 0x200
	jne	.LBB1_70
.LBB1_71:                               # %else135
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$1024, %r9d                     # imm = 0x400
	jne	.LBB1_72
.LBB1_73:                               # %else137
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$2048, %r9d                     # imm = 0x800
	jne	.LBB1_74
.LBB1_75:                               # %else139
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$4096, %r9d                     # imm = 0x1000
	jne	.LBB1_76
.LBB1_77:                               # %else141
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$8192, %r9d                     # imm = 0x2000
	jne	.LBB1_78
.LBB1_79:                               # %else143
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$16384, %r9d                    # imm = 0x4000
	jne	.LBB1_80
.LBB1_81:                               # %else145
                                        #   in Loop: Header=BB1_17 Depth=4
	testl	$32768, %r9d                    # imm = 0x8000
	je	.LBB1_83
	jmp	.LBB1_82
	.p2align	4, 0x90
.LBB1_52:                               # %cond.store
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm7, (%rdx)
	testb	$2, %r9b
	movq	136(%rsp), %r8                  # 8-byte Reload
	je	.LBB1_55
.LBB1_54:                               # %cond.store118
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm7, %xmm8
	shufps	$85, %xmm7, %xmm8               # xmm8 = xmm8[1,1],xmm7[1,1]
	movss	%xmm8, 4(%rdx)
	testb	$4, %r9b
	je	.LBB1_57
.LBB1_56:                               # %cond.store120
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm7, %xmm8
	unpckhpd	%xmm7, %xmm8                    # xmm8 = xmm8[1],xmm7[1]
	movss	%xmm8, 8(%rdx)
	testb	$8, %r9b
	je	.LBB1_59
.LBB1_58:                               # %cond.store122
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm7, %xmm7              # xmm7 = xmm7[3,3,3,3]
	movss	%xmm7, 12(%rdx)
	testb	$16, %r9b
	je	.LBB1_61
.LBB1_60:                               # %cond.store124
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm6, 16(%rdx)
	testb	$32, %r9b
	je	.LBB1_63
.LBB1_62:                               # %cond.store126
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm6, %xmm7
	shufps	$85, %xmm6, %xmm7               # xmm7 = xmm7[1,1],xmm6[1,1]
	movss	%xmm7, 20(%rdx)
	testb	$64, %r9b
	je	.LBB1_65
.LBB1_64:                               # %cond.store128
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm6, %xmm7
	unpckhpd	%xmm6, %xmm7                    # xmm7 = xmm7[1],xmm6[1]
	movss	%xmm7, 24(%rdx)
	testb	%r9b, %r9b
	jns	.LBB1_67
.LBB1_66:                               # %cond.store130
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm6, %xmm6              # xmm6 = xmm6[3,3,3,3]
	movss	%xmm6, 28(%rdx)
	testl	$256, %r9d                      # imm = 0x100
	je	.LBB1_69
.LBB1_68:                               # %cond.store132
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm5, 32(%rdx)
	testl	$512, %r9d                      # imm = 0x200
	je	.LBB1_71
.LBB1_70:                               # %cond.store134
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm5, %xmm6
	shufps	$85, %xmm5, %xmm6               # xmm6 = xmm6[1,1],xmm5[1,1]
	movss	%xmm6, 36(%rdx)
	testl	$1024, %r9d                     # imm = 0x400
	je	.LBB1_73
.LBB1_72:                               # %cond.store136
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm5, %xmm6
	unpckhpd	%xmm5, %xmm6                    # xmm6 = xmm6[1],xmm5[1]
	movss	%xmm6, 40(%rdx)
	testl	$2048, %r9d                     # imm = 0x800
	je	.LBB1_75
.LBB1_74:                               # %cond.store138
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm5, %xmm5              # xmm5 = xmm5[3,3,3,3]
	movss	%xmm5, 44(%rdx)
	testl	$4096, %r9d                     # imm = 0x1000
	je	.LBB1_77
.LBB1_76:                               # %cond.store140
                                        #   in Loop: Header=BB1_17 Depth=4
	movss	%xmm4, 48(%rdx)
	testl	$8192, %r9d                     # imm = 0x2000
	je	.LBB1_79
.LBB1_78:                               # %cond.store142
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm4, %xmm5
	shufps	$85, %xmm4, %xmm5               # xmm5 = xmm5[1,1],xmm4[1,1]
	movss	%xmm5, 52(%rdx)
	testl	$16384, %r9d                    # imm = 0x4000
	je	.LBB1_81
.LBB1_80:                               # %cond.store144
                                        #   in Loop: Header=BB1_17 Depth=4
	movaps	%xmm4, %xmm5
	unpckhpd	%xmm4, %xmm5                    # xmm5 = xmm5[1],xmm4[1]
	movss	%xmm5, 56(%rdx)
	testl	$32768, %r9d                    # imm = 0x8000
	je	.LBB1_83
.LBB1_82:                               # %cond.store146
                                        #   in Loop: Header=BB1_17 Depth=4
	shufps	$255, %xmm4, %xmm4              # xmm4 = xmm4[3,3,3,3]
	movss	%xmm4, 60(%rdx)
	jmp	.LBB1_83
	.p2align	4, 0x90
.LBB1_10:                               # %.loopexit25.us.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_11:                               # %.loopexit25.us.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addq	$64, %rax
	cmpq	%rdx, %rax
	jl	.LBB1_11
	jmp	.LBB1_12
.LBB1_5:                                # %.loopexit26.i.preheader
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB1_6:                                # %.loopexit26.i
                                        # =>This Inner Loop Header: Depth=1
	addq	$8, %rax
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
.LBB1_123:
	.cfi_def_cfa_offset 208
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_124:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_125:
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
