	.text
	.file	"LLVMDialectModule"
	.globl	matmul                          # -- Begin function matmul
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r9, (%rsp)                     # 8-byte Spill
	cmpq	128(%rsp), %r8
	jne	.LBB0_17
# %bb.1:
	cmpq	184(%rsp), %rcx
	jne	.LBB0_18
# %bb.2:
	movq	136(%rsp), %rax
	cmpq	192(%rsp), %rax
	jne	.LBB0_19
# %bb.3:                                # %.preheader21
	testq	%rcx, %rcx
	jle	.LBB0_16
# %bb.4:                                # %.preheader.lr.ph
	cmpq	$0, 136(%rsp)
	setle	%al
	testq	%r8, %r8
	setle	%dil
	orb	%al, %dil
	jne	.LBB0_16
# %bb.5:                                # %.preheader.us.us.preheader
	movq	176(%rsp), %rax
	movq	168(%rsp), %r11
	movq	144(%rsp), %r10
	movq	120(%rsp), %rdi
	movq	112(%rsp), %r9
	leaq	(%r11,%rax,4), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	leaq	(%rsi,%rdx,4), %rbx
	leaq	(%r9,%rdi,4), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	%r8d, %r15d
	andl	$3, %r15d
	movabsq	$9223372036854775804, %r12      # imm = 0x7FFFFFFFFFFFFFFC
	andq	%r8, %r12
	leaq	(%rsi,%rdx,4), %rdx
	addq	$12, %rdx
	shlq	$2, (%rsp)                      # 8-byte Folded Spill
	leaq	(,%r10,4), %rsi
	leaq	(%rsi,%rsi,2), %r13
	movq	%r10, %rbp
	shlq	$4, %rbp
	xorl	%edi, %edi
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_15:                               # %._crit_edge23.split.us.us.us
                                        #   in Loop: Header=BB0_6 Depth=1
	movq	32(%rsp), %rdi                  # 8-byte Reload
	incq	%rdi
	movq	(%rsp), %rax                    # 8-byte Reload
	addq	%rax, %rdx
	addq	%rax, %rbx
	movq	24(%rsp), %rcx                  # 8-byte Reload
	cmpq	%rcx, %rdi
	je	.LBB0_16
.LBB0_6:                                # %.preheader.us.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #       Child Loop BB0_10 Depth 3
                                        #       Child Loop BB0_13 Depth 3
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	movq	%rdi, %rax
	imulq	200(%rsp), %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	leaq	(%rcx,%rax,4), %r11
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorl	%edi, %edi
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_14:                               # %._crit_edge.us.us.us
                                        #   in Loop: Header=BB0_7 Depth=2
	movss	%xmm0, (%r11,%rdi,4)
	incq	%rdi
	addq	$4, %r9
	cmpq	136(%rsp), %rdi
	je	.LBB0_15
.LBB0_7:                                # %.lr.ph.us.us.us
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_10 Depth 3
                                        #       Child Loop BB0_13 Depth 3
	movss	(%r11,%rdi,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	cmpq	$4, %r8
	jae	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	xorl	%ecx, %ecx
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_9:                                # %.lr.ph.us.us.us.new.preheader
                                        #   in Loop: Header=BB0_7 Depth=2
	movq	%r9, %r14
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_10:                               # %.lr.ph.us.us.us.new
                                        #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movss	-12(%rdx,%rcx,4), %xmm1         # xmm1 = mem[0],zero,zero,zero
	mulss	(%r14), %xmm1
	movss	-8(%rdx,%rcx,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	addss	%xmm0, %xmm1
	mulss	(%r14,%r10,4), %xmm2
	addss	%xmm1, %xmm2
	movss	-4(%rdx,%rcx,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	mulss	(%r14,%r10,8), %xmm1
	addss	%xmm2, %xmm1
	movss	(%rdx,%rcx,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	mulss	(%r14,%r13), %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rcx
	addq	%rbp, %r14
	cmpq	%rcx, %r12
	jne	.LBB0_10
.LBB0_11:                               # %._crit_edge.us.us.us.unr-lcssa
                                        #   in Loop: Header=BB0_7 Depth=2
	testq	%r15, %r15
	je	.LBB0_14
# %bb.12:                               # %.epil.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=2
	movq	%rsi, %r14
	imulq	%rcx, %r14
	addq	%r9, %r14
	leaq	(%rbx,%rcx,4), %rcx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_13:                               # %.epil.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movss	(%rcx,%rax,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	mulss	(%r14), %xmm1
	addss	%xmm1, %xmm0
	incq	%rax
	addq	%rsi, %r14
	cmpq	%rax, %r15
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_16:                               # %._crit_edge
	addq	$40, %rsp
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
.LBB0_17:
	.cfi_def_cfa_offset 96
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_18:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB0_19:
	leaq	.Lassert_msg_1(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.Lfunc_end0:
	.size	matmul, .Lfunc_end0-matmul
	.cfi_endproc
                                        # -- End function
	.globl	_mlir_ciface_matmul             # -- Begin function _mlir_ciface_matmul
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	32(%rdi), %rax
	cmpq	24(%rsi), %rax
	jne	.LBB1_17
# %bb.1:
	movq	24(%rdi), %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	cmpq	24(%rdx), %rcx
	jne	.LBB1_18
# %bb.2:
	movq	32(%rsi), %r8
	cmpq	32(%rdx), %r8
	jne	.LBB1_19
# %bb.3:                                # %.preheader21.i
	cmpq	$0, (%rsp)                      # 8-byte Folded Reload
	jle	.LBB1_16
# %bb.4:                                # %.preheader.lr.ph.i
	testq	%r8, %r8
	setle	%cl
	testq	%rax, %rax
	setle	%r9b
	orb	%cl, %r9b
	jne	.LBB1_16
# %bb.5:                                # %.preheader.us.us.i.preheader
	movq	8(%rdi), %rcx
	movq	16(%rdi), %r9
	movq	40(%rdi), %r12
	movq	8(%rsi), %rdi
	movq	16(%rsi), %r10
	movq	40(%rsi), %rsi
	movq	8(%rdx), %r11
	movq	16(%rdx), %rbx
	movq	40(%rdx), %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	leaq	(%r11,%rbx,4), %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	leaq	(%rcx,%r9,4), %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	leaq	(%rdi,%r10,4), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	%eax, %ebx
	andl	$3, %ebx
	movabsq	$9223372036854775804, %r14      # imm = 0x7FFFFFFFFFFFFFFC
	andq	%rax, %r14
	leaq	(%rcx,%r9,4), %r15
	addq	$12, %r15
	shlq	$2, %r12
	movq	%r12, 40(%rsp)                  # 8-byte Spill
	leaq	(,%rsi,4), %r12
	leaq	(%r12,%r12,2), %r13
	movq	%rsi, %rbp
	shlq	$4, %rbp
	xorl	%edx, %edx
	jmp	.LBB1_6
	.p2align	4, 0x90
.LBB1_15:                               # %._crit_edge23.split.us.us.us.i
                                        #   in Loop: Header=BB1_6 Depth=1
	movq	48(%rsp), %rdx                  # 8-byte Reload
	incq	%rdx
	movq	40(%rsp), %rcx                  # 8-byte Reload
	addq	%rcx, %r15
	addq	%rcx, 8(%rsp)                   # 8-byte Folded Spill
	cmpq	(%rsp), %rdx                    # 8-byte Folded Reload
	je	.LBB1_16
.LBB1_6:                                # %.preheader.us.us.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_7 Depth 2
                                        #       Child Loop BB1_10 Depth 3
                                        #       Child Loop BB1_13 Depth 3
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rdx, %rcx
	imulq	32(%rsp), %rcx                  # 8-byte Folded Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	leaq	(%rdx,%rcx,4), %r9
	movq	16(%rsp), %rdx                  # 8-byte Reload
	xorl	%ecx, %ecx
	jmp	.LBB1_7
	.p2align	4, 0x90
.LBB1_14:                               # %._crit_edge.us.us.us.i
                                        #   in Loop: Header=BB1_7 Depth=2
	movss	%xmm0, (%r9,%rcx,4)
	incq	%rcx
	addq	$4, %rdx
	cmpq	%r8, %rcx
	je	.LBB1_15
.LBB1_7:                                # %.lr.ph.us.us.us.i
                                        #   Parent Loop BB1_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB1_10 Depth 3
                                        #       Child Loop BB1_13 Depth 3
	movss	(%r9,%rcx,4), %xmm0             # xmm0 = mem[0],zero,zero,zero
	cmpq	$4, %rax
	jae	.LBB1_9
# %bb.8:                                #   in Loop: Header=BB1_7 Depth=2
	xorl	%edi, %edi
	jmp	.LBB1_11
	.p2align	4, 0x90
.LBB1_9:                                # %.lr.ph.us.us.us.i.new.preheader
                                        #   in Loop: Header=BB1_7 Depth=2
	movq	%rdx, %r11
	xorl	%edi, %edi
	.p2align	4, 0x90
.LBB1_10:                               # %.lr.ph.us.us.us.i.new
                                        #   Parent Loop BB1_6 Depth=1
                                        #     Parent Loop BB1_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movss	-12(%r15,%rdi,4), %xmm1         # xmm1 = mem[0],zero,zero,zero
	mulss	(%r11), %xmm1
	movss	-8(%r15,%rdi,4), %xmm2          # xmm2 = mem[0],zero,zero,zero
	addss	%xmm0, %xmm1
	mulss	(%r11,%rsi,4), %xmm2
	addss	%xmm1, %xmm2
	movss	-4(%r15,%rdi,4), %xmm1          # xmm1 = mem[0],zero,zero,zero
	mulss	(%r11,%rsi,8), %xmm1
	addss	%xmm2, %xmm1
	movss	(%r15,%rdi,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	mulss	(%r11,%r13), %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rdi
	addq	%rbp, %r11
	cmpq	%rdi, %r14
	jne	.LBB1_10
.LBB1_11:                               # %._crit_edge.us.us.us.i.unr-lcssa
                                        #   in Loop: Header=BB1_7 Depth=2
	testq	%rbx, %rbx
	je	.LBB1_14
# %bb.12:                               # %.epil.preheader.preheader
                                        #   in Loop: Header=BB1_7 Depth=2
	movq	%r12, %r11
	imulq	%rdi, %r11
	addq	%rdx, %r11
	movq	8(%rsp), %r10                   # 8-byte Reload
	leaq	(%r10,%rdi,4), %rdi
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB1_13:                               # %.epil.preheader
                                        #   Parent Loop BB1_6 Depth=1
                                        #     Parent Loop BB1_7 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movss	(%rdi,%r10,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	mulss	(%r11), %xmm1
	addss	%xmm1, %xmm0
	incq	%r10
	addq	%r12, %r11
	cmpq	%r10, %rbx
	jne	.LBB1_13
	jmp	.LBB1_14
.LBB1_16:                               # %matmul.exit
	addq	$56, %rsp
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
.LBB1_17:
	.cfi_def_cfa_offset 112
	leaq	.Lassert_msg(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_18:
	leaq	.Lassert_msg_0(%rip), %rdi
	callq	puts@PLT
	callq	abort@PLT
.LBB1_19:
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
