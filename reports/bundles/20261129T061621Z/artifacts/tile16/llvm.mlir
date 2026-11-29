module attributes {llvm.target_triple = "x86_64-pc-linux-gnu"} {
  llvm.mlir.global private constant @assert_msg_1(dense<[116, 105, 108, 101, 32, 114, 117, 110, 116, 105, 109, 101, 32, 109, 97, 116, 114, 105, 120, 32, 100, 105, 109, 101, 110, 115, 105, 111, 110, 115, 32, 100, 105, 115, 97, 103, 114, 101, 101, 0]> : tensor<40xi8>) {addr_space = 0 : i32} : !llvm.array<40 x i8>
  llvm.mlir.global private constant @assert_msg_0(dense<[116, 105, 108, 101, 32, 114, 117, 110, 116, 105, 109, 101, 32, 109, 97, 116, 114, 105, 120, 32, 100, 105, 109, 101, 110, 115, 105, 111, 110, 115, 32, 100, 105, 115, 97, 103, 114, 101, 101, 0]> : tensor<40xi8>) {addr_space = 0 : i32} : !llvm.array<40 x i8>
  llvm.func @abort()
  llvm.func @puts(!llvm.ptr)
  llvm.mlir.global private constant @assert_msg(dense<[116, 105, 108, 101, 32, 114, 117, 110, 116, 105, 109, 101, 32, 109, 97, 116, 114, 105, 120, 32, 100, 105, 109, 101, 110, 115, 105, 111, 110, 115, 32, 100, 105, 115, 97, 103, 114, 101, 101, 0]> : tensor<40xi8>) {addr_space = 0 : i32} : !llvm.array<40 x i8>
  llvm.func @matmul(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64, %arg3: i64, %arg4: i64, %arg5: i64, %arg6: i64, %arg7: !llvm.ptr, %arg8: !llvm.ptr, %arg9: i64, %arg10: i64, %arg11: i64, %arg12: i64, %arg13: i64, %arg14: !llvm.ptr, %arg15: !llvm.ptr, %arg16: i64, %arg17: i64, %arg18: i64, %arg19: i64, %arg20: i64) attributes {llvm.emit_c_interface, tile.noalias} {
    %0 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %1 = llvm.insertvalue %arg14, %0[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %2 = llvm.insertvalue %arg15, %1[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %3 = llvm.insertvalue %arg16, %2[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %4 = llvm.insertvalue %arg17, %3[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %5 = llvm.insertvalue %arg19, %4[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %6 = llvm.insertvalue %arg18, %5[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %7 = llvm.insertvalue %arg20, %6[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %8 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %9 = llvm.insertvalue %arg7, %8[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %10 = llvm.insertvalue %arg8, %9[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %11 = llvm.insertvalue %arg9, %10[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %12 = llvm.insertvalue %arg10, %11[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %13 = llvm.insertvalue %arg12, %12[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %14 = llvm.insertvalue %arg11, %13[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %15 = llvm.insertvalue %arg13, %14[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %16 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %17 = llvm.insertvalue %arg0, %16[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %18 = llvm.insertvalue %arg1, %17[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %19 = llvm.insertvalue %arg2, %18[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %20 = llvm.insertvalue %arg3, %19[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %21 = llvm.insertvalue %arg5, %20[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %22 = llvm.insertvalue %arg4, %21[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %23 = llvm.insertvalue %arg6, %22[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %24 = llvm.mlir.undef : vector<16xf32>
    %25 = llvm.mlir.constant(0 : i32) : i32
    %26 = llvm.mlir.undef : vector<16xi32>
    %27 = llvm.mlir.constant(dense<[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]> : vector<16xi32>) : vector<16xi32>
    %28 = llvm.mlir.constant(1 : index) : i64
    %29 = llvm.mlir.constant(0 : index) : i64
    %30 = llvm.mlir.constant(8 : index) : i64
    %31 = llvm.mlir.constant(64 : index) : i64
    %32 = llvm.mlir.constant(32 : index) : i64
    %33 = llvm.mlir.constant(16 : index) : i64
    %34 = llvm.mlir.constant(dense<0.000000e+00> : vector<16xf32>) : vector<16xf32>
    %35 = llvm.mlir.constant(1 : index) : i64
    %36 = llvm.extractvalue %23[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %37 = llvm.alloca %35 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %36, %37 : !llvm.array<2 x i64>, !llvm.ptr
    %38 = llvm.getelementptr %37[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %39 = llvm.load %38 : !llvm.ptr -> i64
    %40 = llvm.mlir.constant(1 : index) : i64
    %41 = llvm.extractvalue %23[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %42 = llvm.alloca %40 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %41, %42 : !llvm.array<2 x i64>, !llvm.ptr
    %43 = llvm.getelementptr %42[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %44 = llvm.load %43 : !llvm.ptr -> i64
    %45 = llvm.mlir.constant(1 : index) : i64
    %46 = llvm.extractvalue %15[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %47 = llvm.alloca %45 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %46, %47 : !llvm.array<2 x i64>, !llvm.ptr
    %48 = llvm.getelementptr %47[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %49 = llvm.load %48 : !llvm.ptr -> i64
    %50 = llvm.mlir.constant(1 : index) : i64
    %51 = llvm.extractvalue %15[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %52 = llvm.alloca %50 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %51, %52 : !llvm.array<2 x i64>, !llvm.ptr
    %53 = llvm.getelementptr %52[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %54 = llvm.load %53 : !llvm.ptr -> i64
    %55 = llvm.mlir.constant(1 : index) : i64
    %56 = llvm.extractvalue %7[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %57 = llvm.alloca %55 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %56, %57 : !llvm.array<2 x i64>, !llvm.ptr
    %58 = llvm.getelementptr %57[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %59 = llvm.load %58 : !llvm.ptr -> i64
    %60 = llvm.mlir.constant(1 : index) : i64
    %61 = llvm.extractvalue %7[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %62 = llvm.alloca %60 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %61, %62 : !llvm.array<2 x i64>, !llvm.ptr
    %63 = llvm.getelementptr %62[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %64 = llvm.load %63 : !llvm.ptr -> i64
    %65 = llvm.icmp "eq" %44, %54 : i64
    llvm.cond_br %65, ^bb1, ^bb22
  ^bb1:  // pred: ^bb0
    %66 = llvm.icmp "eq" %39, %59 : i64
    llvm.cond_br %66, ^bb2, ^bb23
  ^bb2:  // pred: ^bb1
    %67 = llvm.icmp "eq" %49, %64 : i64
    llvm.cond_br %67, ^bb3, ^bb24
  ^bb3:  // pred: ^bb2
    llvm.br ^bb4(%29 : i64)
  ^bb4(%68: i64):  // 2 preds: ^bb3, ^bb20
    %69 = llvm.icmp "slt" %68, %39 : i64
    llvm.cond_br %69, ^bb5, ^bb21
  ^bb5:  // pred: ^bb4
    %70 = llvm.add %68, %30 : i64
    %71 = llvm.intr.umin(%70, %39)  : (i64, i64) -> i64
    llvm.br ^bb6(%29 : i64)
  ^bb6(%72: i64):  // 2 preds: ^bb5, ^bb19
    %73 = llvm.icmp "slt" %72, %49 : i64
    llvm.cond_br %73, ^bb7, ^bb20
  ^bb7:  // pred: ^bb6
    %74 = llvm.add %72, %31 : i64
    %75 = llvm.intr.umin(%74, %49)  : (i64, i64) -> i64
    llvm.br ^bb8(%68 : i64)
  ^bb8(%76: i64):  // 2 preds: ^bb7, ^bb18
    %77 = llvm.icmp "slt" %76, %71 : i64
    llvm.cond_br %77, ^bb9, ^bb19
  ^bb9:  // pred: ^bb8
    llvm.br ^bb10(%72 : i64)
  ^bb10(%78: i64):  // 2 preds: ^bb9, ^bb17
    %79 = llvm.icmp "slt" %78, %75 : i64
    llvm.cond_br %79, ^bb11, ^bb18
  ^bb11:  // pred: ^bb10
    %80 = llvm.sub %75, %78 : i64
    %81 = llvm.trunc %80 : i64 to i32
    %82 = llvm.insertelement %81, %26[%25 : i32] : vector<16xi32>
    %83 = llvm.shufflevector %82, %26 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : vector<16xi32> 
    %84 = llvm.icmp "sgt" %83, %27 : vector<16xi32>
    %85 = llvm.extractvalue %7[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %86 = llvm.extractvalue %7[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %87 = llvm.getelementptr %85[%86] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %88 = llvm.extractvalue %7[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %89 = llvm.mul %76, %88 : i64
    %90 = llvm.add %89, %78 : i64
    %91 = llvm.getelementptr %87[%90] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %92 = llvm.intr.masked.load %91, %84, %34 {alignment = 4 : i32} : (!llvm.ptr, vector<16xi1>, vector<16xf32>) -> vector<16xf32>
    llvm.br ^bb12(%29, %92 : i64, vector<16xf32>)
  ^bb12(%93: i64, %94: vector<16xf32>):  // 2 preds: ^bb11, ^bb16
    %95 = llvm.icmp "slt" %93, %44 : i64
    llvm.cond_br %95, ^bb13, ^bb17
  ^bb13:  // pred: ^bb12
    %96 = llvm.add %93, %32 : i64
    %97 = llvm.intr.umin(%96, %44)  : (i64, i64) -> i64
    llvm.br ^bb14(%93, %94 : i64, vector<16xf32>)
  ^bb14(%98: i64, %99: vector<16xf32>):  // 2 preds: ^bb13, ^bb15
    %100 = llvm.icmp "slt" %98, %97 : i64
    llvm.cond_br %100, ^bb15, ^bb16
  ^bb15:  // pred: ^bb14
    %101 = llvm.extractvalue %23[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %102 = llvm.extractvalue %23[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %103 = llvm.getelementptr %101[%102] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %104 = llvm.extractvalue %23[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %105 = llvm.mul %76, %104 : i64
    %106 = llvm.add %105, %98 : i64
    %107 = llvm.getelementptr %103[%106] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %108 = llvm.load %107 : !llvm.ptr -> f32
    %109 = llvm.insertelement %108, %24[%25 : i32] : vector<16xf32>
    %110 = llvm.shufflevector %109, %24 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : vector<16xf32> 
    %111 = llvm.extractvalue %15[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %112 = llvm.extractvalue %15[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %113 = llvm.getelementptr %111[%112] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %114 = llvm.extractvalue %15[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %115 = llvm.mul %98, %114 : i64
    %116 = llvm.add %115, %78 : i64
    %117 = llvm.getelementptr %113[%116] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %118 = llvm.intr.masked.load %117, %84, %34 {alignment = 4 : i32} : (!llvm.ptr, vector<16xi1>, vector<16xf32>) -> vector<16xf32>
    %119 = llvm.fmul %110, %118  : vector<16xf32>
    %120 = llvm.fadd %99, %119  : vector<16xf32>
    %121 = llvm.add %98, %28 : i64
    llvm.br ^bb14(%121, %120 : i64, vector<16xf32>)
  ^bb16:  // pred: ^bb14
    %122 = llvm.add %93, %32 : i64
    llvm.br ^bb12(%122, %99 : i64, vector<16xf32>)
  ^bb17:  // pred: ^bb12
    %123 = llvm.extractvalue %7[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %124 = llvm.extractvalue %7[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %125 = llvm.getelementptr %123[%124] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %126 = llvm.extractvalue %7[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %127 = llvm.mul %76, %126 : i64
    %128 = llvm.add %127, %78 : i64
    %129 = llvm.getelementptr %125[%128] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    llvm.intr.masked.store %94, %129, %84 {alignment = 4 : i32} : vector<16xf32>, vector<16xi1> into !llvm.ptr
    %130 = llvm.add %78, %33 : i64
    llvm.br ^bb10(%130 : i64)
  ^bb18:  // pred: ^bb10
    %131 = llvm.add %76, %28 : i64
    llvm.br ^bb8(%131 : i64)
  ^bb19:  // pred: ^bb8
    %132 = llvm.add %72, %31 : i64
    llvm.br ^bb6(%132 : i64)
  ^bb20:  // pred: ^bb6
    %133 = llvm.add %68, %30 : i64
    llvm.br ^bb4(%133 : i64)
  ^bb21:  // pred: ^bb4
    llvm.return
  ^bb22:  // pred: ^bb0
    %134 = llvm.mlir.addressof @assert_msg : !llvm.ptr
    %135 = llvm.getelementptr %134[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%135) : (!llvm.ptr) -> ()
    llvm.call @abort() : () -> ()
    llvm.unreachable
  ^bb23:  // pred: ^bb1
    %136 = llvm.mlir.addressof @assert_msg_0 : !llvm.ptr
    %137 = llvm.getelementptr %136[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%137) : (!llvm.ptr) -> ()
    llvm.call @abort() : () -> ()
    llvm.unreachable
  ^bb24:  // pred: ^bb2
    %138 = llvm.mlir.addressof @assert_msg_1 : !llvm.ptr
    %139 = llvm.getelementptr %138[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%139) : (!llvm.ptr) -> ()
    llvm.call @abort() : () -> ()
    llvm.unreachable
  }
  llvm.func @_mlir_ciface_matmul(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr) attributes {llvm.emit_c_interface, tile.noalias} {
    %0 = llvm.load %arg0 : !llvm.ptr -> !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %1 = llvm.extractvalue %0[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %2 = llvm.extractvalue %0[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %3 = llvm.extractvalue %0[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %4 = llvm.extractvalue %0[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %5 = llvm.extractvalue %0[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %6 = llvm.extractvalue %0[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %7 = llvm.extractvalue %0[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %8 = llvm.load %arg1 : !llvm.ptr -> !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %9 = llvm.extractvalue %8[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %10 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %11 = llvm.extractvalue %8[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %12 = llvm.extractvalue %8[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %13 = llvm.extractvalue %8[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %14 = llvm.extractvalue %8[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %15 = llvm.extractvalue %8[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %16 = llvm.load %arg2 : !llvm.ptr -> !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %17 = llvm.extractvalue %16[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %18 = llvm.extractvalue %16[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %19 = llvm.extractvalue %16[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %20 = llvm.extractvalue %16[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %21 = llvm.extractvalue %16[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %22 = llvm.extractvalue %16[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %23 = llvm.extractvalue %16[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @matmul(%1, %2, %3, %4, %5, %6, %7, %9, %10, %11, %12, %13, %14, %15, %17, %18, %19, %20, %21, %22, %23) : (!llvm.ptr, !llvm.ptr, i64, i64, i64, i64, i64, !llvm.ptr, !llvm.ptr, i64, i64, i64, i64, i64, !llvm.ptr, !llvm.ptr, i64, i64, i64, i64, i64) -> ()
    llvm.return
  }
}

