; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"
target triple = "x86_64-pc-linux-gnu"

@assert_msg_1 = private constant [40 x i8] c"tile runtime matrix dimensions disagree\00"
@assert_msg_0 = private constant [40 x i8] c"tile runtime matrix dimensions disagree\00"
@assert_msg = private constant [40 x i8] c"tile runtime matrix dimensions disagree\00"

declare void @abort()

declare void @puts(ptr)

define void @matmul(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, ptr %7, ptr %8, i64 %9, i64 %10, i64 %11, i64 %12, i64 %13, ptr %14, ptr %15, i64 %16, i64 %17, i64 %18, i64 %19, i64 %20) {
  %22 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %14, 0
  %23 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %22, ptr %15, 1
  %24 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %23, i64 %16, 2
  %25 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, i64 %17, 3, 0
  %26 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %25, i64 %19, 4, 0
  %27 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %26, i64 %18, 3, 1
  %28 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %27, i64 %20, 4, 1
  %29 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %7, 0
  %30 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %29, ptr %8, 1
  %31 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %30, i64 %9, 2
  %32 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %31, i64 %10, 3, 0
  %33 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %32, i64 %12, 4, 0
  %34 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %33, i64 %11, 3, 1
  %35 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %34, i64 %13, 4, 1
  %36 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %0, 0
  %37 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %36, ptr %1, 1
  %38 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %37, i64 %2, 2
  %39 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %38, i64 %3, 3, 0
  %40 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %39, i64 %5, 4, 0
  %41 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %40, i64 %4, 3, 1
  %42 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %41, i64 %6, 4, 1
  %43 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 3
  %44 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %43, ptr %44, align 4
  %45 = getelementptr [2 x i64], ptr %44, i32 0, i64 0
  %46 = load i64, ptr %45, align 4
  %47 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 3
  %48 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %47, ptr %48, align 4
  %49 = getelementptr [2 x i64], ptr %48, i32 0, i64 1
  %50 = load i64, ptr %49, align 4
  %51 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 3
  %52 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %51, ptr %52, align 4
  %53 = getelementptr [2 x i64], ptr %52, i32 0, i64 1
  %54 = load i64, ptr %53, align 4
  %55 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 3
  %56 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %55, ptr %56, align 4
  %57 = getelementptr [2 x i64], ptr %56, i32 0, i64 0
  %58 = load i64, ptr %57, align 4
  %59 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 3
  %60 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %59, ptr %60, align 4
  %61 = getelementptr [2 x i64], ptr %60, i32 0, i64 0
  %62 = load i64, ptr %61, align 4
  %63 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 3
  %64 = alloca [2 x i64], i64 1, align 8
  store [2 x i64] %63, ptr %64, align 4
  %65 = getelementptr [2 x i64], ptr %64, i32 0, i64 1
  %66 = load i64, ptr %65, align 4
  %67 = icmp eq i64 %50, %58
  br i1 %67, label %68, label %125

68:                                               ; preds = %21
  %69 = icmp eq i64 %46, %62
  br i1 %69, label %70, label %126

70:                                               ; preds = %68
  %71 = icmp eq i64 %54, %66
  br i1 %71, label %72, label %127

72:                                               ; preds = %70
  br label %73

73:                                               ; preds = %122, %72
  %74 = phi i64 [ %123, %122 ], [ 0, %72 ]
  %75 = icmp slt i64 %74, %46
  br i1 %75, label %76, label %124

76:                                               ; preds = %73
  br label %77

77:                                               ; preds = %113, %76
  %78 = phi i64 [ %121, %113 ], [ 0, %76 ]
  %79 = icmp slt i64 %78, %54
  br i1 %79, label %80, label %122

80:                                               ; preds = %77
  %81 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 1
  %82 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 2
  %83 = getelementptr float, ptr %81, i64 %82
  %84 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 4, 0
  %85 = mul i64 %74, %84
  %86 = add i64 %85, %78
  %87 = getelementptr float, ptr %83, i64 %86
  %88 = load float, ptr %87, align 4
  br label %89

89:                                               ; preds = %93, %80
  %90 = phi i64 [ %112, %93 ], [ 0, %80 ]
  %91 = phi float [ %111, %93 ], [ %88, %80 ]
  %92 = icmp slt i64 %90, %50
  br i1 %92, label %93, label %113

93:                                               ; preds = %89
  %94 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 1
  %95 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 2
  %96 = getelementptr float, ptr %94, i64 %95
  %97 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 4, 0
  %98 = mul i64 %74, %97
  %99 = add i64 %98, %90
  %100 = getelementptr float, ptr %96, i64 %99
  %101 = load float, ptr %100, align 4
  %102 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 1
  %103 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 2
  %104 = getelementptr float, ptr %102, i64 %103
  %105 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 4, 0
  %106 = mul i64 %90, %105
  %107 = add i64 %106, %78
  %108 = getelementptr float, ptr %104, i64 %107
  %109 = load float, ptr %108, align 4
  %110 = fmul float %101, %109
  %111 = fadd float %91, %110
  %112 = add i64 %90, 1
  br label %89

113:                                              ; preds = %89
  %114 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 1
  %115 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 2
  %116 = getelementptr float, ptr %114, i64 %115
  %117 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 4, 0
  %118 = mul i64 %74, %117
  %119 = add i64 %118, %78
  %120 = getelementptr float, ptr %116, i64 %119
  store float %91, ptr %120, align 4
  %121 = add i64 %78, 1
  br label %77

122:                                              ; preds = %77
  %123 = add i64 %74, 1
  br label %73

124:                                              ; preds = %73
  ret void

125:                                              ; preds = %21
  call void @puts(ptr @assert_msg)
  call void @abort()
  unreachable

126:                                              ; preds = %68
  call void @puts(ptr @assert_msg_0)
  call void @abort()
  unreachable

127:                                              ; preds = %70
  call void @puts(ptr @assert_msg_1)
  call void @abort()
  unreachable
}

define void @_mlir_ciface_matmul(ptr %0, ptr %1, ptr %2) {
  %4 = load { ptr, ptr, i64, [2 x i64], [2 x i64] }, ptr %0, align 8
  %5 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 0
  %6 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 1
  %7 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 2
  %8 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 3, 0
  %9 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 3, 1
  %10 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 4, 0
  %11 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, 4, 1
  %12 = load { ptr, ptr, i64, [2 x i64], [2 x i64] }, ptr %1, align 8
  %13 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 0
  %14 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 1
  %15 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 2
  %16 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 3, 0
  %17 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 3, 1
  %18 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 4, 0
  %19 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, 4, 1
  %20 = load { ptr, ptr, i64, [2 x i64], [2 x i64] }, ptr %2, align 8
  %21 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 0
  %22 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 1
  %23 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 2
  %24 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 3, 0
  %25 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 3, 1
  %26 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 4, 0
  %27 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, 4, 1
  call void @matmul(ptr %5, ptr %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11, ptr %13, ptr %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19, ptr %21, ptr %22, i64 %23, i64 %24, i64 %25, i64 %26, i64 %27)
  ret void
}

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
