module attributes {llvm.target_triple = "x86_64-pc-linux-gnu"} {
  func.func @matmul(%arg0: memref<?x?xf32, strided<[?, 1], offset: ?>>, %arg1: memref<?x?xf32, strided<[?, 1], offset: ?>>, %arg2: memref<?x?xf32, strided<[?, 1], offset: ?>>) attributes {llvm.emit_c_interface, tile.noalias} {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c0_0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0_0 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %c1_1 = arith.constant 1 : index
    %dim_2 = memref.dim %arg0, %c1_1 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %c1_3 = arith.constant 1 : index
    %dim_4 = memref.dim %arg1, %c1_3 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %c0_5 = arith.constant 0 : index
    %dim_6 = memref.dim %arg1, %c0_5 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %c0_7 = arith.constant 0 : index
    %dim_8 = memref.dim %arg2, %c0_7 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %c1_9 = arith.constant 1 : index
    %dim_10 = memref.dim %arg2, %c1_9 : memref<?x?xf32, strided<[?, 1], offset: ?>>
    %0 = arith.cmpi eq, %dim_2, %dim_6 : index
    cf.assert %0, "tile runtime matrix dimensions disagree"
    %1 = arith.cmpi eq, %dim, %dim_8 : index
    cf.assert %1, "tile runtime matrix dimensions disagree"
    %2 = arith.cmpi eq, %dim_4, %dim_10 : index
    cf.assert %2, "tile runtime matrix dimensions disagree"
    scf.for %arg3 = %c0 to %dim step %c1 {
      scf.for %arg4 = %c0 to %dim_4 step %c1 {
        %3 = memref.load %arg2[%arg3, %arg4] : memref<?x?xf32, strided<[?, 1], offset: ?>>
        %4 = scf.for %arg5 = %c0 to %dim_2 step %c1 iter_args(%arg6 = %3) -> (f32) {
          %5 = memref.load %arg0[%arg3, %arg5] : memref<?x?xf32, strided<[?, 1], offset: ?>>
          %6 = memref.load %arg1[%arg5, %arg4] : memref<?x?xf32, strided<[?, 1], offset: ?>>
          %7 = arith.mulf %5, %6 : f32
          %8 = arith.addf %arg6, %7 : f32
          scf.yield %8 : f32
        }
        memref.store %4, %arg2[%arg3, %arg4] : memref<?x?xf32, strided<[?, 1], offset: ?>>
      }
    }
    return
  }
}

