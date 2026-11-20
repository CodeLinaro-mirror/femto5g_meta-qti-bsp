SRC_URI:append = " file://0001-alsa_lib-add-mmap-munmap-and-channel_info-callback-f.patch"

# Enable mmap mode for all machines except quin-gvm-gen4
SRC_URI:append = " ${@'' if d.getVar('MACHINE') == 'quin-gvm-gen4' else 'file://0001-alsa_lib-support-mmap-mode-for-ioplug.patch'}"

FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:${THISDIR}/${BPN}-${PV}:"
