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
    %c8 = arith.constant 8 : index
    %c64 = arith.constant 64 : index
    %c32 = arith.constant 32 : index
    %c16 = arith.constant 16 : index
    %cst = arith.constant dense<0.000000e+00> : vector<16xf32>
    scf.for %arg3 = %c0 to %dim step %c8 {
      %3 = arith.addi %arg3, %c8 : index
      %4 = arith.minui %3, %dim : index
      scf.for %arg4 = %c0 to %dim_4 step %c64 {
        %5 = arith.addi %arg4, %c64 : index
        %6 = arith.minui %5, %dim_4 : index
        scf.for %arg5 = %arg3 to %4 step %c1 {
          scf.for %arg6 = %arg4 to %6 step %c16 {
            %7 = arith.subi %6, %arg6 : index
            %8 = vector.create_mask %7 : vector<16xi1>
            %9 = vector.maskedload %arg2[%arg5, %arg6], %8, %cst : memref<?x?xf32, strided<[?, 1], offset: ?>>, vector<16xi1>, vector<16xf32> into vector<16xf32>
            %10 = scf.for %arg7 = %c0 to %dim_2 step %c32 iter_args(%arg8 = %9) -> (vector<16xf32>) {
              %11 = arith.addi %arg7, %c32 : index
              %12 = arith.minui %11, %dim_2 : index
              %13 = scf.for %arg9 = %arg7 to %12 step %c1 iter_args(%arg10 = %arg8) -> (vector<16xf32>) {
                %14 = memref.load %arg0[%arg5, %arg9] : memref<?x?xf32, strided<[?, 1], offset: ?>>
                %15 = vector.broadcast %14 : f32 to vector<16xf32>
                %16 = vector.maskedload %arg1[%arg9, %arg6], %8, %cst : memref<?x?xf32, strided<[?, 1], offset: ?>>, vector<16xi1>, vector<16xf32> into vector<16xf32>
                %17 = arith.mulf %15, %16 : vector<16xf32>
                %18 = arith.addf %arg10, %17 : vector<16xf32>
                scf.yield %18 : vector<16xf32>
              }
              scf.yield %13 : vector<16xf32>
            }
            vector.maskedstore %arg2[%arg5, %arg6], %8, %10 : memref<?x?xf32, strided<[?, 1], offset: ?>>, vector<16xi1>, vector<16xf32>
          }
        }
      }
    }
    return
  }
}

