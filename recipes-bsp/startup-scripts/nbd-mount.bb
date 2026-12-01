DESCRIPTION = "Start up script for partitions mount"
HOMEPAGE = "http://codeaurora.org"
LICENSE = "BSD-3-Clause-Clear"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/BSD;md5=3775480a712fc46a69647678acb234cb"

SRC_URI += " \
     file://${BASEMACHINE}/nbd-mount-manager.sh \
     file://${BASEMACHINE}/nbd-mount.service \
 "

S = "${WORKDIR}"
PR = "r1"

inherit systemd

SYSTEMD_SERVICE:${PN} = "nbd-mount.service"
SYSTEMD_AUTO_ENABLE:${PN} = "enable"
#
do_install:append() {
    install -d ${D}${bindir}
    install -m 0755 \
        ${WORKDIR}/${BASEMACHINE}/nbd-mount-manager.sh \
        ${D}${bindir}/nbd-mount-manager.sh

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 \
        ${WORKDIR}/${BASEMACHINE}/nbd-mount.service \
        ${D}${systemd_system_unitdir}/nbd-mount.service

   #For modem config files in DU nbd6p1 needs a mount point in etc (ro filesystem)
   install -d ${D}/etc/csm/x100
   install -d ${D}/data
   #creating a dummy files so that during package folder is not dorpped
   touch ${D}/etc/csm/x100/.keep
   touch ${D}/data/.keep
}
