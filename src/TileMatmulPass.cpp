// Original implementation. MLIR APIs are provided by LLVM under its own licence.
#include "TileMatmulPass.h"
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/ControlFlow/IR/ControlFlowOps.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/Linalg/IR/Linalg.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/Dialect/Vector/IR/VectorOps.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/Pass/Pass.h"
#include "llvm/ADT/SmallVector.h"
#include <functional>

using namespace mlir;

namespace {
class TileMatmulPass : public PassWrapper<TileMatmulPass, OperationPass<ModuleOp>> {
public:
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TileMatmulPass)
  TileMatmulPass() = default;
  TileMatmulPass(const TileMatmulPass &other) : PassWrapper(other) {}

  StringRef getArgument() const final { return "tile-matmul"; }
  StringRef getDescription() const final {
    return "Lower contracted f32 matmul to ordered scalar or tiled masked-vector loops";
  }

  Option<int> tileM{*this, "tile-m", llvm::cl::desc("M tile extent"), llvm::cl::init(8)};
  Option<int> tileN{*this, "tile-n", llvm::cl::desc("N tile extent"), llvm::cl::init(32)};
  Option<int> tileK{*this, "tile-k", llvm::cl::desc("K tile extent"), llvm::cl::init(32)};
  Option<int> width{*this, "width", llvm::cl::desc("Independent output lanes (1,4,8,16)"),
                    llvm::cl::init(8)};
  Option<bool> scalar{*this, "scalar", llvm::cl::desc("Untiled i/j/k scalar baseline"),
                      llvm::cl::init(false)};

  void getDependentDialects(DialectRegistry &registry) const override {
    registry.insert<arith::ArithDialect, cf::ControlFlowDialect, func::FuncDialect,
                    memref::MemRefDialect, scf::SCFDialect, vector::VectorDialect>();
  }

  LogicalResult legal(linalg::MatmulOp op) {
    if (!op.hasPureBufferSemantics())
      return op.emitOpError("tile contract requires buffer semantics, not tensors");
    auto function = op->getParentOfType<func::FuncOp>();
    if (!function || !function->getAttrOfType<UnitAttr>("tile.noalias"))
      return op.emitOpError(
          "tile contract requires enclosing function unit attribute tile.noalias");
    auto context = op.getContext();
    auto d0 = getAffineDimExpr(0, context), d1 = getAffineDimExpr(1, context),
         d2 = getAffineDimExpr(2, context);
    SmallVector<AffineMap> expectedMaps{AffineMap::get(3, 0, {d0, d2}, context),
                                        AffineMap::get(3, 0, {d2, d1}, context),
                                        AffineMap::get(3, 0, {d0, d1}, context)};
    if (op.getIndexingMapsArray() != expectedMaps)
      return op.emitOpError("tile contract requires canonical i-k/k-j/i-j indexing maps");
    for (Value operand : op->getOperands()) {
      auto type = dyn_cast<MemRefType>(operand.getType());
      if (!type || type.getRank() != 2 || !type.getElementType().isF32() ||
          type.getMemorySpaceAsInt() != 0)
        return op.emitOpError("tile contract requires rank-2 f32 CPU memrefs");
      SmallVector<int64_t> strides;
      int64_t offset;
      if (failed(getStridesAndOffset(type, strides, offset)) || strides[1] != 1)
        return op.emitOpError("tile contract requires a provably unit inner stride");
    }
    // Named operations can be written in generic syntax with altered regions.
    // Never replace a non-canonical body by an assumed multiply-add semantics.
    Block &body = op.getRegion().front();
    if (body.getNumArguments() != 3 || body.getOperations().size() != 3)
      return op.emitOpError("tile contract requires canonical multiply-add body");
    auto iterator = body.begin();
    auto multiply = dyn_cast<arith::MulFOp>(&*iterator++);
    auto add = dyn_cast<arith::AddFOp>(&*iterator++);
    auto yield = dyn_cast<linalg::YieldOp>(&*iterator);
    if (!multiply || !add || !yield || multiply.getLhs() != body.getArgument(0) ||
        multiply.getRhs() != body.getArgument(1) || add.getLhs() != body.getArgument(2) ||
        add.getRhs() != multiply.getResult() || yield.getValues().size() != 1 ||
        yield.getValues()[0] != add.getResult())
      return op.emitOpError("tile contract requires canonical multiply-add body");
    if (multiply.getFastmath() != arith::FastMathFlags::none ||
        add.getFastmath() != arith::FastMathFlags::none)
      return op.emitOpError("tile contract forbids fast-math and reassociation");
    return success();
  }

  using Body = std::function<void(OpBuilder &, Value)>;
  using AccumBody = std::function<Value(OpBuilder &, Value, Value)>;

  void loop(OpBuilder &b, Location loc, Value lower, Value upper, Value step, const Body &body) {
    b.create<scf::ForOp>(loc, lower, upper, step, ValueRange{},
                         [&](OpBuilder &nested, Location innerLoc, Value iv, ValueRange) {
                           body(nested, iv);
                           nested.create<scf::YieldOp>(innerLoc);
                         });
  }

  Value accumulate(OpBuilder &b, Location loc, Value lower, Value upper, Value step, Value initial,
                   const AccumBody &body) {
    auto result = b.create<scf::ForOp>(
        loc, lower, upper, step, ValueRange{initial},
        [&](OpBuilder &nested, Location innerLoc, Value iv, ValueRange carried) {
          Value updated = body(nested, iv, carried[0]);
          nested.create<scf::YieldOp>(innerLoc, updated);
        });
    return result.getResult(0);
  }

  void lower(linalg::MatmulOp op) {
    OpBuilder b(op);
    Location loc = op.getLoc();
    Value a = op.getDpsInputs()[0], rhs = op.getDpsInputs()[1], c = op.getDpsInits()[0];
    Value zero = b.create<arith::ConstantIndexOp>(loc, 0);
    Value one = b.create<arith::ConstantIndexOp>(loc, 1);
    Value m = b.create<memref::DimOp>(loc, a, 0);
    Value kSize = b.create<memref::DimOp>(loc, a, 1);
    Value n = b.create<memref::DimOp>(loc, rhs, 1);
    for (auto item : {std::make_pair(kSize, b.create<memref::DimOp>(loc, rhs, 0).getResult()),
                      std::make_pair(m, b.create<memref::DimOp>(loc, c, 0).getResult()),
                      std::make_pair(n, b.create<memref::DimOp>(loc, c, 1).getResult())}) {
      Value equal = b.create<arith::CmpIOp>(loc, arith::CmpIPredicate::eq, item.first, item.second);
      b.create<cf::AssertOp>(loc, equal, "tile runtime matrix dimensions disagree");
    }
    if (scalar) {
      loop(b, loc, zero, m, one, [&](OpBuilder &bi, Value i) {
        loop(bi, loc, zero, n, one, [&](OpBuilder &bj, Value j) {
          Value initial = bj.create<memref::LoadOp>(loc, c, ValueRange{i, j});
          Value sum = accumulate(bj, loc, zero, kSize, one, initial,
                                 [&](OpBuilder &bk, Value k, Value acc) {
                                   Value av = bk.create<memref::LoadOp>(loc, a, ValueRange{i, k});
                                   Value bv = bk.create<memref::LoadOp>(loc, rhs, ValueRange{k, j});
                                   Value product = bk.create<arith::MulFOp>(loc, av, bv);
                                   return bk.create<arith::AddFOp>(loc, acc, product).getResult();
                                 });
          bj.create<memref::StoreOp>(loc, sum, c, ValueRange{i, j});
        });
      });
    } else {
      Value tm = b.create<arith::ConstantIndexOp>(loc, tileM);
      Value tn = b.create<arith::ConstantIndexOp>(loc, tileN);
      Value tk = b.create<arith::ConstantIndexOp>(loc, tileK);
      Value vw = b.create<arith::ConstantIndexOp>(loc, width);
      auto vectorType = VectorType::get({width}, b.getF32Type());
      auto maskType = VectorType::get({width}, b.getI1Type());
      Value padding = b.create<arith::ConstantOp>(loc, vectorType, b.getZeroAttr(vectorType));
      auto end = [&](OpBuilder &builder, Value start, Value extent, Value limit) {
        Value candidate = builder.create<arith::AddIOp>(loc, start, extent);
        return builder.create<arith::MinUIOp>(loc, candidate, limit).getResult();
      };
      loop(b, loc, zero, m, tm, [&](OpBuilder &bmi, Value mi) {
        Value mEnd = end(bmi, mi, tm, m);
        loop(bmi, loc, zero, n, tn, [&](OpBuilder &bnj, Value nj) {
          Value nEnd = end(bnj, nj, tn, n);
          loop(bnj, loc, mi, mEnd, one, [&](OpBuilder &bi, Value i) {
            loop(bi, loc, nj, nEnd, vw, [&](OpBuilder &bj, Value j) {
              Value remaining = bj.create<arith::SubIOp>(loc, nEnd, j);
              Value mask = bj.create<vector::CreateMaskOp>(loc, maskType, ValueRange{remaining});
              Value initial = bj.create<vector::MaskedLoadOp>(loc, vectorType, c, ValueRange{i, j},
                                                              mask, padding);
              Value sum = accumulate(
                  bj, loc, zero, kSize, tk, initial, [&](OpBuilder &bkk, Value kk, Value outerAcc) {
                    Value kEnd = end(bkk, kk, tk, kSize);
                    return accumulate(
                        bkk, loc, kk, kEnd, one, outerAcc, [&](OpBuilder &bk, Value k, Value acc) {
                          Value av = bk.create<memref::LoadOp>(loc, a, ValueRange{i, k});
                          Value broadcast = bk.create<vector::BroadcastOp>(loc, vectorType, av);
                          Value bv = bk.create<vector::MaskedLoadOp>(
                              loc, vectorType, rhs, ValueRange{k, j}, mask, padding);
                          Value product = bk.create<arith::MulFOp>(loc, broadcast, bv);
                          return bk.create<arith::AddFOp>(loc, acc, product).getResult();
                        });
                  });
              bj.create<vector::MaskedStoreOp>(loc, c, ValueRange{i, j}, mask, sum);
            });
          });
        });
      });
    }
    op.erase();
  }

  void runOnOperation() override {
    if (tileM < 1 || tileM > 256 || tileN < 1 || tileN > 256 || tileK < 1 || tileK > 256 ||
        (width != 1 && width != 4 && width != 8 && width != 16)) {
      getOperation().emitError("tile extents must be 1..256 and vector width one of 1,4,8,16");
      return signalPassFailure();
    }
    SmallVector<linalg::MatmulOp> kernels;
    bool invalid = false;
    getOperation().walk([&](Operation *operation) {
      if (auto matmul = dyn_cast<linalg::MatmulOp>(operation)) {
        kernels.push_back(matmul);
        invalid |= failed(legal(matmul));
      } else if (operation->getName().getDialectNamespace() == "linalg" &&
                 !isa<linalg::YieldOp>(operation)) {
        operation->emitError("tile compiler only supports linalg.matmul kernels");
        invalid = true;
      }
    });
    if (kernels.empty()) {
      getOperation().emitError("tile compiler found no matmul kernel");
      invalid = true;
    }
    if (invalid)
      return signalPassFailure();
    for (auto kernel : kernels)
      lower(kernel);
  }
};
} // namespace

void registerTileMatmulPass() { PassRegistration<TileMatmulPass>(); }
