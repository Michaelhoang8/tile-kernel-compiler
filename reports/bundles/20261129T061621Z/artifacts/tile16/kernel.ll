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
  br i1 %67, label %68, label %157

68:                                               ; preds = %21
  %69 = icmp eq i64 %46, %62
  br i1 %69, label %70, label %158

70:                                               ; preds = %68
  %71 = icmp eq i64 %54, %66
  br i1 %71, label %72, label %159

72:                                               ; preds = %70
  br label %73

73:                                               ; preds = %154, %72
  %74 = phi i64 [ %155, %154 ], [ 0, %72 ]
  %75 = icmp slt i64 %74, %46
  br i1 %75, label %76, label %156

76:                                               ; preds = %73
  %77 = add i64 %74, 8
  %78 = call i64 @llvm.umin.i64(i64 %77, i64 %46)
  br label %79

79:                                               ; preds = %152, %76
  %80 = phi i64 [ %153, %152 ], [ 0, %76 ]
  %81 = icmp slt i64 %80, %54
  br i1 %81, label %82, label %154

82:                                               ; preds = %79
  %83 = add i64 %80, 64
  %84 = call i64 @llvm.umin.i64(i64 %83, i64 %54)
  br label %85

85:                                               ; preds = %150, %82
  %86 = phi i64 [ %151, %150 ], [ %74, %82 ]
  %87 = icmp slt i64 %86, %78
  br i1 %87, label %88, label %152

88:                                               ; preds = %85
  br label %89

89:                                               ; preds = %141, %88
  %90 = phi i64 [ %149, %141 ], [ %80, %88 ]
  %91 = icmp slt i64 %90, %84
  br i1 %91, label %92, label %150

92:                                               ; preds = %89
  %93 = sub i64 %84, %90
  %94 = trunc i64 %93 to i32
  %95 = insertelement <16 x i32> undef, i32 %94, i32 0
  %96 = shufflevector <16 x i32> %95, <16 x i32> undef, <16 x i32> zeroinitializer
  %97 = icmp sgt <16 x i32> %96, <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %98 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 1
  %99 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 2
  %100 = getelementptr float, ptr %98, i64 %99
  %101 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 4, 0
  %102 = mul i64 %86, %101
  %103 = add i64 %102, %90
  %104 = getelementptr float, ptr %100, i64 %103
  %105 = call <16 x float> @llvm.masked.load.v16f32.p0(ptr %104, i32 4, <16 x i1> %97, <16 x float> zeroinitializer)
  br label %106

106:                                              ; preds = %139, %92
  %107 = phi i64 [ %140, %139 ], [ 0, %92 ]
  %108 = phi <16 x float> [ %115, %139 ], [ %105, %92 ]
  %109 = icmp slt i64 %107, %50
  br i1 %109, label %110, label %141

110:                                              ; preds = %106
  %111 = add i64 %107, 32
  %112 = call i64 @llvm.umin.i64(i64 %111, i64 %50)
  br label %113

113:                                              ; preds = %117, %110
  %114 = phi i64 [ %138, %117 ], [ %107, %110 ]
  %115 = phi <16 x float> [ %137, %117 ], [ %108, %110 ]
  %116 = icmp slt i64 %114, %112
  br i1 %116, label %117, label %139

117:                                              ; preds = %113
  %118 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 1
  %119 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 2
  %120 = getelementptr float, ptr %118, i64 %119
  %121 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %42, 4, 0
  %122 = mul i64 %86, %121
  %123 = add i64 %122, %114
  %124 = getelementptr float, ptr %120, i64 %123
  %125 = load float, ptr %124, align 4
  %126 = insertelement <16 x float> undef, float %125, i32 0
  %127 = shufflevector <16 x float> %126, <16 x float> undef, <16 x i32> zeroinitializer
  %128 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 1
  %129 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 2
  %130 = getelementptr float, ptr %128, i64 %129
  %131 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %35, 4, 0
  %132 = mul i64 %114, %131
  %133 = add i64 %132, %90
  %134 = getelementptr float, ptr %130, i64 %133
  %135 = call <16 x float> @llvm.masked.load.v16f32.p0(ptr %134, i32 4, <16 x i1> %97, <16 x float> zeroinitializer)
  %136 = fmul <16 x float> %127, %135
  %137 = fadd <16 x float> %115, %136
  %138 = add i64 %114, 1
  br label %113

139:                                              ; preds = %113
  %140 = add i64 %107, 32
  br label %106

141:                                              ; preds = %106
  %142 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 1
  %143 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 2
  %144 = getelementptr float, ptr %142, i64 %143
  %145 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %28, 4, 0
  %146 = mul i64 %86, %145
  %147 = add i64 %146, %90
  %148 = getelementptr float, ptr %144, i64 %147
  call void @llvm.masked.store.v16f32.p0(<16 x float> %108, ptr %148, i32 4, <16 x i1> %97)
  %149 = add i64 %90, 16
  br label %89

150:                                              ; preds = %89
  %151 = add i64 %86, 1
  br label %85

152:                                              ; preds = %85
  %153 = add i64 %80, 64
  br label %79

154:                                              ; preds = %79
  %155 = add i64 %74, 8
  br label %73

156:                                              ; preds = %73
  ret void

157:                                              ; preds = %21
  call void @puts(ptr @assert_msg)
  call void @abort()
  unreachable

158:                                              ; preds = %68
  call void @puts(ptr @assert_msg_0)
  call void @abort()
  unreachable

159:                                              ; preds = %70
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

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <16 x float> @llvm.masked.load.v16f32.p0(ptr nocapture, i32 immarg, <16 x i1>, <16 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v16f32.p0(<16 x float>, ptr nocapture, i32 immarg, <16 x i1>) #2

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
