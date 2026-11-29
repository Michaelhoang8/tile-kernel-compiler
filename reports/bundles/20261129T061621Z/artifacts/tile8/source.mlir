// Original dynamic-buffer kernel. The operation is C := C + A*B.
// Row padding and offsets are represented in the type; inner strides are one.
// The checked native entry point must enforce disjoint A/B/C storage.
!matrix = memref<?x?xf32, strided<[?, 1], offset: ?>>
module attributes {llvm.target_triple = "x86_64-pc-linux-gnu"} {
  func.func @matmul(%A: !matrix, %B: !matrix, %C: !matrix)
      attributes {llvm.emit_c_interface, tile.noalias} {
    linalg.matmul ins(%A, %B: !matrix, !matrix) outs(%C: !matrix)
    return
  }
}
