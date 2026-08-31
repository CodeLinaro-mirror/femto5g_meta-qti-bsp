FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
QCVIRTIO_LINUX_ACK_FILES := "${THISDIR}/files/ack"

SRC_URI:append = " file://ack/virtio_camera.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_camera.fragment:True"

SRC_URI:append = " file://ack/virtio_gpu.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_gpu.fragment:True"

SRC_URI:append = " file://ack/virtio_video.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_video.fragment:True"

SRC_URI:append = " file://ack/virtio_snd.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_snd.fragment:True"

SRC_URI:append = " file://ack/virtio_gpio.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_gpio.fragment:True"

SRC_URI:append = " file://ack/virtio_i2c.fragment"

do_shared_workdir[file-checksums] += "${QCVIRTIO_LINUX_ACK_FILES}/virtio_i2c.fragment:True"

SRC_URI:append = " file://ack/0002-spidev-add-spi-virtio-id.patch"

KERNEL_MODULE_AUTOLOAD += "spidev"
