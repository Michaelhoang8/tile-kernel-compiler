FROM ubuntu@sha256:9a04f13b3f80ef056361e30868593b1cfd2279fe19e4081cb93a90bf56819d6a
ARG LLVM_PACKAGE_VERSION=1:19.1.1-1ubuntu1~24.04.2
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    libmlir-19-dev=${LLVM_PACKAGE_VERSION} mlir-19-tools=${LLVM_PACKAGE_VERSION} \
    llvm-19-dev=${LLVM_PACKAGE_VERSION} clang-19=${LLVM_PACKAGE_VERSION} \
    lld-19=${LLVM_PACKAGE_VERSION} cmake ninja-build python3 python3-numpy \
    ca-certificates libffi-dev libedit-dev zlib1g-dev libzstd-dev \
    && dpkg-query -W > /toolchain-packages.tsv \
    && rm -rf /var/lib/apt/lists/*
ENV PATH=/usr/lib/llvm-19/bin:${PATH}
ENV OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
WORKDIR /workspace
