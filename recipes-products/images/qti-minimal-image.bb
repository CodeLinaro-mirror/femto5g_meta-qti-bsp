# QTI Linux minimal boot image file.
# Provides packages required to build an image with
# boot to console

inherit qimage

IMAGE_FEATURES += "read-only-rootfs persist-volume"

CORE_IMAGE_EXTRA_INSTALL += "\
              glib-2.0 \
              kernel-modules \
              systemd-machine-units \
              packagegroup-android-utils \
              packagegroup-startup-scripts \
"

IMAGE_FEATURES:remove:qcm2290-mtp = "persist-volume"
IMAGE_FEATURES:remove:qcs610-odk-64 = "persist-volume"
IMAGE_FEATURES:remove:vienna = "persist-volume"
IMAGE_FEATURES:remove:pebble = "persist-volume"
IMAGE_FEATURES:remove:lianhua = "persist-volume"

CORE_IMAGE_EXTRA_INSTALL:remove:qcm2290-mtp = "kernel-modules"
CORE_IMAGE_EXTRA_INSTALL:append:qcm2290-mtp = " gki-kernel-modules-second-stage"
CORE_IMAGE_EXTRA_INSTALL:remove:qcs610-odk-64 = "kernel-modules"
CORE_IMAGE_EXTRA_INSTALL:append:qcs610-odk-64 = " gki-kernel-modules-second-stage"
CORE_IMAGE_EXTRA_INSTALL:remove:vienna = "kernel-modules"
CORE_IMAGE_EXTRA_INSTALL:append:vienna = " gki-kernel-modules-second-stage"
CORE_IMAGE_EXTRA_INSTALL:remove:pebble = "kernel-modules"
CORE_IMAGE_EXTRA_INSTALL:append:pebble = " gki-kernel-modules-second-stage"
CORE_IMAGE_EXTRA_INSTALL:remove:lianhua = "kernel-modules"
CORE_IMAGE_EXTRA_INSTALL:append:lianhua = " gki-kernel-modules-second-stage"
