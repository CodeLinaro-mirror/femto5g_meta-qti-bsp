FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://99-virtio-ptp.rules \
    file://90-wait-device.conf \
    file://91-virtio-rtc-cpu.conf \
"

SYSTEMD_AUTO_ENABLE:${PN} = "enable"

# Older Yocto releases unpack into WORKDIR; newer ones use UNPACKDIR.
CHRONY_CONFIG_DIR = "${@d.getVar('UNPACKDIR') or d.getVar('WORKDIR')}"

# The reference clock may start close to the Unix epoch.  The Chrony recipe has
# a recipe-local do_configure(), so EXTRA_OECONF cannot override its invalid
# shell-style NTP-era expression.  Preserve its arguments but give configure the
# literal epoch required to accept valid PHC samples.
do_configure() {
    ./configure --sysconfdir=${sysconfdir} --bindir=${bindir} --sbindir=${sbindir} \
                --localstatedir=${localstatedir} --datarootdir=${datadir} \
                --with-ntp-era=0 \
                --with-pidfile=/run/chrony/chronyd.pid \
                --chronyrundir=/run/chrony \
                --host-system=Linux \
                ${PACKAGECONFIG_CONFARGS}
}

do_install:append() {
    install -d ${D}${sysconfdir}/udev/rules.d
    install -m 0644 ${CHRONY_CONFIG_DIR}/99-virtio-ptp.rules \
        ${D}${sysconfdir}/udev/rules.d/99-virtio-ptp.rules

    install -d ${D}${systemd_unitdir}/system/chronyd.service.d
    install -m 0644 ${CHRONY_CONFIG_DIR}/90-wait-device.conf \
        ${D}${systemd_unitdir}/system/chronyd.service.d/90-wait-device.conf
    install -m 0644 ${CHRONY_CONFIG_DIR}/91-virtio-rtc-cpu.conf \
        ${D}${systemd_unitdir}/system/chronyd.service.d/91-virtio-rtc-cpu.conf
}

FILES:${PN} += "${systemd_unitdir}/system/chronyd.service.d"
