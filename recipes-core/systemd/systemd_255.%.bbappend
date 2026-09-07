FILESEXTRAPATHS:prepend := "${THISDIR}/systemd_255:"

SRC_URI += "file://Disable-unused-mount-points.patch"
SRC_URI += "file://sd-bus-Allow-extra-users-to-communicate.patch"
SRC_URI += "file://fstab-generator-Honor-verity-enabled-cmdline.patch"
SRC_URI += "file://0001-bring-up-lxc-in-gki-kernel.patch"

CFLAGS:append = " -DSKIP_PID1_CHECK=1"
