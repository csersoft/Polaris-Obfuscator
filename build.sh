CUR_DIR=$(pwd)
cd src
mkdir build
cd build
cmake -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=${CUR_DIR}/llvm_rel -DLLVM_ENABLE_PROJECTS="clang" -DLLVM_TARGETS_TO_BUILD="ARM;X86" ../llvm
cmake --build . --parallel 64

