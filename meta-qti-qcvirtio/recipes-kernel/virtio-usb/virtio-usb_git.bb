SUMMARY = "QCVirtIO USB driver"
LICENSE = "GPL-2.0-or-later"
LIC_FILES_CHKSUM = "\
    file://controller.c;endline=6;md5=b422849f202fab2df4a5f24cb8f29d1f \
    file://include/uapi/linux/virtio_usb.h;endline=4;md5=f62499715d3eefc2bda33a20ecc6f8a3 \
"
inherit qti-techpack

VENDOR_PATH = "vendor/qcom/opensource/virtio-usb-kernel"
SRC_URI = "${PATH_TO_REPO}/${VENDOR_PATH}/.git;protocol=${PROTO};destsuffix=${VENDOR_PATH};usehead=1"
SRCREV = "${AUTOREV}"
S = "${WORKDIR}/${VENDOR_PATH}"

COMPATIBLE_MACHINE = "gvm-gen4-5-virtio"

PACKAGE_ARCH = "${MACHINE_ARCH}"

EXT_MODULE = "vendor/qcom/opensource/virtio-usb-kernel"
TECHPACK_MODULES = "virtio-usb.ko"
TECHPACK_MAKE_ARGS = "MODNAME=virtio-usb"
MODULE_REL_PATH = "${@os.path.relpath(d.getVar('S'), d.getVar('STAGING_KERNEL_DIR'))}"
MAKE_TARGETS = "M=${MODULE_REL_PATH} ${TECHPACK_MAKE_ARGS} default"

KERNEL_MODULE_AUTOLOAD += "virtio-usb"
