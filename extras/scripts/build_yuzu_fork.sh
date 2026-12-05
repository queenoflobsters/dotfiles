#!/usr/bin/env bash
set -euo pipefail

git clone "$1" Source

cmake -B Source/build -S Source \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER=clang \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_CXX_FLAGS="-march=native -mtune=native -O3" \
  -DCMAKE_C_FLAGS="-march=native -mtune=native -O3" \
  -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON \
  -DYUZU_ENABLE_LTO=ON \
  -DYUZU_TESTS=OFF \
  -GNinja

cmake --build Source/build --config Release
