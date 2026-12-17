inherit kernel-arch pkgconfig multilib_header

SUMMARY = "CAF Linux Kernel Headers"
DESCRIPTION = "Installs MSM kernel headers required to build userspace. \
These headers are installed in ${includedir}/linux-msm path."

LICENSE = "GPLv2.0-with-linux-syscall-note"
LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

PROVIDES = "linux-msm-headers"

COMPATIBLE_MACHINE = "seraph|pebble|lianhua"

FILESEXTRAPATHS:prepend := "${WORKSPACE}/kernel-${PREFERRED_VERSION_linux-msm}/kernel_platform/:"

SRC_URI = "file://common \
           file://soc-repo"

SRC_URI:pebble = " \
        file://common/COPYING \
        file://common/Makefile \
        file://common/Kbuild \
        file://common/Kconfig \
        file://common/Kconfig.ext \
        file://common/include/uapi \
        file://common/include/asm-generic \
        file://common/arch/arm64/Makefile \
        file://common/arch/arm64/include \
        file://common/arch/arm64/kernel/Makefile.syscalls \
        file://common/arch/arm64/tools/syscall_64.tbl \
        file://common/arch/arm64/tools/syscall_32.tbl \
        file://common/scripts \
        file://soc-repo/include \
"

S = "${WORKDIR}/common"
SOC_REPO = "${WORKDIR}/soc-repo"

DEPENDS += "rsync-native"

do_configure[noexec] = "1"
do_compile[noexec] = "1"

COMMON_HDR_DEST = "${includedir}/linux-msm/usr/common/include"

do_install:prepend:pebble () {
    common_objtree=${S}/common-headers
    rm -rf $common_objtree
    install -d $common_objtree

    oe_runmake_call -C ${S} ARCH=${ARCH} headers_install O=$common_objtree

    install -d ${D}${COMMON_HDR_DEST}
    cp -fR $common_objtree/usr/include/. ${D}${COMMON_HDR_DEST}/

    find ${D}${COMMON_HDR_DEST} -name '.*.cmd' -delete
    find ${D}${COMMON_HDR_DEST} -name '..install.cmd' -delete
    find ${D}${COMMON_HDR_DEST} -name '.install' -delete
}

do_install () {
    cp -ardf ${SOC_REPO}/include/* ${S}/include/.
    cd ${B}
    headerdir=${B}/headers
    kerneldir=${D}${includedir}/linux-msm
    install -d $kerneldir

    # Install all headers inside B and copy only required ones to D
    oe_runmake_call -C ${B} ARCH=${ARCH} headers_install O=$headerdir

    if [ -d $headerdir/include/generated ]; then
        mkdir -p $kerneldir/include/generated/
        cp -fR $headerdir/include/generated/* $kerneldir/include/generated/
    fi

    if [ -d $headerdir/arch/${ARCH}/include/generated ]; then
        mkdir -p $kerneldir/arch/${ARCH}/include/generated/
        cp -fR $headerdir/arch/${ARCH}/include/generated/* $kerneldir/arch/${ARCH}/include/generated/
    fi

    if [ -d $headerdir/${includedir} ]; then
        mkdir -p $kerneldir/${includedir}
        cp -fR $headerdir/${includedir}/* $kerneldir/${includedir}
    fi

    if ( [ "${MACHINE}" = "pebble" ] || [ "${MACHINE}" = "lianhua" ] ) && [ "${MACHINE_USES_KERNEL_PREBUILTS}" = "False" ]; then
        install -d ${D}${includedir}/soc-repo
        cp -fR ${SOC_REPO}/include/* ${D}${includedir}/soc-repo/
    fi

    # Remove ..install.cmd and .install
    find $kerneldir/${includedir} -name ..install.cmd | xargs rm -f
    find $kerneldir/${includedir} -name .install | xargs rm -f
}

# kernel headers are generally machine specific
PACKAGE_ARCH = "${MACHINE_ARCH}"

# Allow to build empty main package, to include -dev package into the SDK
ALLOW_EMPTY:${PN} = "1"

FILES:${PN}-dev += "linux-msm/*"

INHIBIT_DEFAULT_DEPS = "1"

