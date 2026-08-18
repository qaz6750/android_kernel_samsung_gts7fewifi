#!/bin/bash

set -eu

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
OUT_DIR=${OUT_DIR:-"$ROOT_DIR/out-gts7fewifi"}
JOBS=${JOBS:-$(nproc)}
CROSS_COMPILE=${CROSS_COMPILE:-aarch64-linux-gnu-}
CLANG=${CLANG:-clang}
LD=${LD:-ld.lld}

MAKE_ARGS=(
	-C "$ROOT_DIR"
	O="$OUT_DIR"
	ARCH=arm64
	CROSS_COMPILE="$CROSS_COMPILE"
	CC="$CLANG"
	LD="$LD"
	LLVM=1
	LLVM_IAS=1
	CONFIG_SECTION_MISMATCH_WARN_ONLY=y
)

make -j"$JOBS" "${MAKE_ARGS[@]}" vendor/lineage-gts7fewifi_defconfig
make -j"$JOBS" "${MAKE_ARGS[@]}"
