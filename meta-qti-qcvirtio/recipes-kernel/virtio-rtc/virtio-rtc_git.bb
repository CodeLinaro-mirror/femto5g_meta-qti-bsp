SUMMARY = "QCVirtIO RTC device driver"
DESCRIPTION = "Recipe to build virtio rtc driver module"

HOMEPAGE = "https://git.codelinaro.org"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/${LICENSE};md5=fed54355545ffd980b814dab4a3b312c"

SRC_URI = "${PATH_TO_REPO}/vendor/qcom/opensource/virtio-rtc-kernel/.git;protocol=${PROTO};destsuffix=vendor/qcom/opensource/virtio-rtc-kernel;usehead=1"
SRCREV = "${AUTOREV}"

COMPATIBLE_MACHINE = "gvm-gen4-5-virtio"

S = "${WORKDIR}/vendor/qcom/opensource/virtio-rtc-kernel"

PACKAGE_ARCH = "${MACHINE_ARCH}"

EXT_MODULE = "vendor/qcom/opensource/virtio-rtc-kernel"

TECHPACK_MODULES = "virtio_rtc.ko"
TECHPACK_MAKE_ARGS = "MODNAME=virtio_rtc"

inherit qti-techpack

KERNEL_MODULE_AUTOLOAD += "virtio_rtc"
