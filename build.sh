clear
git clean -fd
curl -LSs "https://raw.githubusercontent.com/KernelSU-Next/KernelSU-Next/next/kernel/setup.sh" | bash -
make LLVM=1 LLVM_IAS=1 CONFIG_DEBUG_SECTION_MISMATCH=y KSU_DEFINED=1 CC_WRAPPER=ccache ARCH=arm64 SUBARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi- -j$(nproc) vendor/msm8998-perf_defconfig
make LLVM=1 LLVM_IAS=1 CONFIG_DEBUG_SECTION_MISMATCH=y KSU_DEFINED=1 CC_WRAPPER=ccache ARCH=arm64 SUBARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi-  -j$(nproc)
