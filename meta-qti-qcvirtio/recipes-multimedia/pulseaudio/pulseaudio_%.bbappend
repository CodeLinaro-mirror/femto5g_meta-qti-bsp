# Run PulseAudio as a system-wide daemon. The guest has only the root
# user, so a system unit is used; virtio-snd is picked up by
# module-udev-detect from system.pa.

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://pulseaudio-system.service"

SYSTEMD_PACKAGES = "${PN}-server"
SYSTEMD_SERVICE:${PN}-server = "pulseaudio-system.service"
SYSTEMD_AUTO_ENABLE:${PN}-server = "enable"

FILES:${PN}-server += "${systemd_system_unitdir}/pulseaudio-system.service"

do_install:append() {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/pulseaudio-system.service ${D}${systemd_system_unitdir}/

    # Allow any local client (incl. root) to connect to the system daemon
    # without membership in the 'pulse-access' group.
    sed -i -e 's|^load-module module-native-protocol-unix$|load-module module-native-protocol-unix auth-anonymous=1|' \
        ${D}${sysconfdir}/pulse/system.pa
    grep -q '^load-module module-native-protocol-unix auth-anonymous=1$' ${D}${sysconfdir}/pulse/system.pa || \
        bbfatal "Failed to enable auth-anonymous in system.pa"

    # Point clients at the system daemon and never autospawn a per-user one.
    sed -i -e 's|^; *default-server =.*|default-server = unix:/run/pulse/native|' \
           -e 's|^; *autospawn =.*|autospawn = no|' \
        ${D}${sysconfdir}/pulse/client.conf
    grep -q '^default-server = unix:/run/pulse/native$' ${D}${sysconfdir}/pulse/client.conf && \
        grep -q '^autospawn = no$' ${D}${sysconfdir}/pulse/client.conf || \
        bbfatal "Failed to configure client.conf"
}
