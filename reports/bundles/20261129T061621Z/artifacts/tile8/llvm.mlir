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
    %24 = llvm.mlir.undef : vector<8xf32>
    %25 = llvm.mlir.constant(0 : i32) : i32
    %26 = llvm.mlir.undef : vector<8xi32>
    %27 = llvm.mlir.constant(dense<[0, 1, 2, 3, 4, 5, 6, 7]> : vector<8xi32>) : vector<8xi32>
    %28 = llvm.mlir.constant(1 : index) : i64
    %29 = llvm.mlir.constant(0 : index) : i64
    %30 = llvm.mlir.constant(8 : index) : i64
    %31 = llvm.mlir.constant(32 : index) : i64
    %32 = llvm.mlir.constant(dense<0.000000e+00> : vector<8xf32>) : vector<8xf32>
    %33 = llvm.mlir.constant(1 : index) : i64
    %34 = llvm.extractvalue %23[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %35 = llvm.alloca %33 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %34, %35 : !llvm.array<2 x i64>, !llvm.ptr
    %36 = llvm.getelementptr %35[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %37 = llvm.load %36 : !llvm.ptr -> i64
    %38 = llvm.mlir.constant(1 : index) : i64
    %39 = llvm.extractvalue %23[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %40 = llvm.alloca %38 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %39, %40 : !llvm.array<2 x i64>, !llvm.ptr
    %41 = llvm.getelementptr %40[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %42 = llvm.load %41 : !llvm.ptr -> i64
    %43 = llvm.mlir.constant(1 : index) : i64
    %44 = llvm.extractvalue %15[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %45 = llvm.alloca %43 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %44, %45 : !llvm.array<2 x i64>, !llvm.ptr
    %46 = llvm.getelementptr %45[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %47 = llvm.load %46 : !llvm.ptr -> i64
    %48 = llvm.mlir.constant(1 : index) : i64
    %49 = llvm.extractvalue %15[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %50 = llvm.alloca %48 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %49, %50 : !llvm.array<2 x i64>, !llvm.ptr
    %51 = llvm.getelementptr %50[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %52 = llvm.load %51 : !llvm.ptr -> i64
    %53 = llvm.mlir.constant(1 : index) : i64
    %54 = llvm.extractvalue %7[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %55 = llvm.alloca %53 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %54, %55 : !llvm.array<2 x i64>, !llvm.ptr
    %56 = llvm.getelementptr %55[0, %29] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %57 = llvm.load %56 : !llvm.ptr -> i64
    %58 = llvm.mlir.constant(1 : index) : i64
    %59 = llvm.extractvalue %7[3] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %60 = llvm.alloca %58 x !llvm.array<2 x i64> : (i64) -> !llvm.ptr
    llvm.store %59, %60 : !llvm.array<2 x i64>, !llvm.ptr
    %61 = llvm.getelementptr %60[0, %28] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.array<2 x i64>
    %62 = llvm.load %61 : !llvm.ptr -> i64
    %63 = llvm.icmp "eq" %42, %52 : i64
    llvm.cond_br %63, ^bb1, ^bb22
  ^bb1:  // pred: ^bb0
    %64 = llvm.icmp "eq" %37, %57 : i64
    llvm.cond_br %64, ^bb2, ^bb23
  ^bb2:  // pred: ^bb1
    %65 = llvm.icmp "eq" %47, %62 : i64
    llvm.cond_br %65, ^bb3, ^bb24
  ^bb3:  // pred: ^bb2
    llvm.br ^bb4(%29 : i64)
  ^bb4(%66: i64):  // 2 preds: ^bb3, ^bb20
    %67 = llvm.icmp "slt" %66, %37 : i64
    llvm.cond_br %67, ^bb5, ^bb21
  ^bb5:  // pred: ^bb4
    %68 = llvm.add %66, %30 : i64
    %69 = llvm.intr.umin(%68, %37)  : (i64, i64) -> i64
    llvm.br ^bb6(%29 : i64)
  ^bb6(%70: i64):  // 2 preds: ^bb5, ^bb19
    %71 = llvm.icmp "slt" %70, %47 : i64
    llvm.cond_br %71, ^bb7, ^bb20
  ^bb7:  // pred: ^bb6
    %72 = llvm.add %70, %31 : i64
    %73 = llvm.intr.umin(%72, %47)  : (i64, i64) -> i64
    llvm.br ^bb8(%66 : i64)
  ^bb8(%74: i64):  // 2 preds: ^bb7, ^bb18
    %75 = llvm.icmp "slt" %74, %69 : i64
    llvm.cond_br %75, ^bb9, ^bb19
  ^bb9:  // pred: ^bb8
    llvm.br ^bb10(%70 : i64)
  ^bb10(%76: i64):  // 2 preds: ^bb9, ^bb17
    %77 = llvm.icmp "slt" %76, %73 : i64
    llvm.cond_br %77, ^bb11, ^bb18
  ^bb11:  // pred: ^bb10
    %78 = llvm.sub %73, %76 : i64
    %79 = llvm.trunc %78 : i64 to i32
    %80 = llvm.insertelement %79, %26[%25 : i32] : vector<8xi32>
    %81 = llvm.shufflevector %80, %26 [0, 0, 0, 0, 0, 0, 0, 0] : vector<8xi32> 
    %82 = llvm.icmp "sgt" %81, %27 : vector<8xi32>
    %83 = llvm.extractvalue %7[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %84 = llvm.extractvalue %7[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %85 = llvm.getelementptr %83[%84] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %86 = llvm.extractvalue %7[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %87 = llvm.mul %74, %86 : i64
    %88 = llvm.add %87, %76 : i64
    %89 = llvm.getelementptr %85[%88] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %90 = llvm.intr.masked.load %89, %82, %32 {alignment = 4 : i32} : (!llvm.ptr, vector<8xi1>, vector<8xf32>) -> vector<8xf32>
    llvm.br ^bb12(%29, %90 : i64, vector<8xf32>)
  ^bb12(%91: i64, %92: vector<8xf32>):  // 2 preds: ^bb11, ^bb16
    %93 = llvm.icmp "slt" %91, %42 : i64
    llvm.cond_br %93, ^bb13, ^bb17
  ^bb13:  // pred: ^bb12
    %94 = llvm.add %91, %31 : i64
    %95 = llvm.intr.umin(%94, %42)  : (i64, i64) -> i64
    llvm.br ^bb14(%91, %92 : i64, vector<8xf32>)
  ^bb14(%96: i64, %97: vector<8xf32>):  // 2 preds: ^bb13, ^bb15
    %98 = llvm.icmp "slt" %96, %95 : i64
    llvm.cond_br %98, ^bb15, ^bb16
  ^bb15:  // pred: ^bb14
    %99 = llvm.extractvalue %23[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %100 = llvm.extractvalue %23[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %101 = llvm.getelementptr %99[%100] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %102 = llvm.extractvalue %23[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %103 = llvm.mul %74, %102 : i64
    %104 = llvm.add %103, %96 : i64
    %105 = llvm.getelementptr %101[%104] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %106 = llvm.load %105 : !llvm.ptr -> f32
    %107 = llvm.insertelement %106, %24[%25 : i32] : vector<8xf32>
    %108 = llvm.shufflevector %107, %24 [0, 0, 0, 0, 0, 0, 0, 0] : vector<8xf32> 
    %109 = llvm.extractvalue %15[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %110 = llvm.extractvalue %15[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %111 = llvm.getelementptr %109[%110] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %112 = llvm.extractvalue %15[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %113 = llvm.mul %96, %112 : i64
    %114 = llvm.add %113, %76 : i64
    %115 = llvm.getelementptr %111[%114] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %116 = llvm.intr.masked.load %115, %82, %32 {alignment = 4 : i32} : (!llvm.ptr, vector<8xi1>, vector<8xf32>) -> vector<8xf32>
    %117 = llvm.fmul %108, %116  : vector<8xf32>
    %118 = llvm.fadd %97, %117  : vector<8xf32>
    %119 = llvm.add %96, %28 : i64
    llvm.br ^bb14(%119, %118 : i64, vector<8xf32>)
  ^bb16:  // pred: ^bb14
    %120 = llvm.add %91, %31 : i64
    llvm.br ^bb12(%120, %97 : i64, vector<8xf32>)
  ^bb17:  // pred: ^bb12
    %121 = llvm.extractvalue %7[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %122 = llvm.extractvalue %7[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %123 = llvm.getelementptr %121[%122] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %124 = llvm.extractvalue %7[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %125 = llvm.mul %74, %124 : i64
    %126 = llvm.add %125, %76 : i64
    %127 = llvm.getelementptr %123[%126] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    llvm.intr.masked.store %92, %127, %82 {alignment = 4 : i32} : vector<8xf32>, vector<8xi1> into !llvm.ptr
    %128 = llvm.add %76, %30 : i64
    llvm.br ^bb10(%128 : i64)
  ^bb18:  // pred: ^bb10
    %129 = llvm.add %74, %28 : i64
    llvm.br ^bb8(%129 : i64)
  ^bb19:  // pred: ^bb8
    %130 = llvm.add %70, %31 : i64
    llvm.br ^bb6(%130 : i64)
  ^bb20:  // pred: ^bb6
    %131 = llvm.add %66, %30 : i64
    llvm.br ^bb4(%131 : i64)
  ^bb21:  // pred: ^bb4
    llvm.return
  ^bb22:  // pred: ^bb0
    %132 = llvm.mlir.addressof @assert_msg : !llvm.ptr
    %133 = llvm.getelementptr %132[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%133) : (!llvm.ptr) -> ()
    llvm.call @abort() : () -> ()
    llvm.unreachable
  ^bb23:  // pred: ^bb1
    %134 = llvm.mlir.addressof @assert_msg_0 : !llvm.ptr
    %135 = llvm.getelementptr %134[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%135) : (!llvm.ptr) -> ()
    llvm.call @abort() : () -> ()
    llvm.unreachable
  ^bb24:  // pred: ^bb2
    %136 = llvm.mlir.addressof @assert_msg_1 : !llvm.ptr
    %137 = llvm.getelementptr %136[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<40 x i8>
    llvm.call @puts(%137) : (!llvm.ptr) -> ()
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

