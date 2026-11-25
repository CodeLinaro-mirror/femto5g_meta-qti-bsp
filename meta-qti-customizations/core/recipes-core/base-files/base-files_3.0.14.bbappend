FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-${PV}:"
DEPENDS = "base-passwd"

SRC_URI:append = " file://fstab"

dirs755:append = " /media/cf /media/net /media/ram \
            /media/union /media/realroot /media/hdd /media/mmc1"


# userdata mount point is present by default in all machines.
# TODO: Add this path to MACHINE_MNT_POINTS in machine conf.
dirs755:append = " ${userfsdatadir}"
dirs755:append = " /cache /persist ${@bb.utils.contains('MACHINE_FEATURES', 'var-persist', '/var/persist', '', d)}"

dirs755:append = " ${MACHINE_MNT_POINTS}"

# Overlay
dirs755:append = " /overlay"

# Explicitly remove sepolicy entries from fstab when selinux is not present.
fix_sepolicies () {
    #For /run
    sed -i "s#,rootcontext=system_u:object_r:var_run_t:s0##g" ${WORKDIR}/fstab
    # For /var/volatile
    sed -i "s#,rootcontext=system_u:object_r:var_t:s0##g" ${WORKDIR}/fstab
}
do_install[prefuncs] += " ${@bb.utils.contains('DISTRO_FEATURES', 'selinux', '', 'fix_sepolicies', d)}"

do_install:append(){
    install -m 755 -o diag -g diag -d ${D}/media
    install -m 755 -o diag -g diag -d ${D}/mnt/sdcard

    ln -s /mnt/sdcard ${D}/sdcard

    if [ ${BASEMACHINE} == "mdm9650" ]; then
      ln -s /etc/resolvconf/run/resolv.conf ${D}/etc/resolv.conf
    else
      ln -s /var/run/resolv.conf ${D}/etc/resolv.conf
    fi

}

do_install:append() {
    install -d ${D}/${base_libdir}/firmware
    ln -s /firmware/image ${D}/${base_libdir}/firmware/updates
# Don't install fstab for systemd targets
    if ${@bb.utils.contains('DISTRO_FEATURES','systemd','true','false',d)}; then
        rm ${D}${sysconfdir}/fstab
    else
        install -m 0644 ${WORKDIR}/fstab ${D}${sysconfdir}/fstab
    fi

}

do_install:prepend:trustedvm (){
   sed -e '/-z "\$PS1"/d' -i ${WORKDIR}/profile
   sed -i "/# Set the prompt for bash/a [ -z \"\$PS1\" ] || PS1='~ # '" ${WORKDIR}/profile
}

do_install:prepend:trustedvm-v4 (){
   sed -e '/-z "\$PS1"/d' -i ${WORKDIR}/profile
   sed -i "/# Set the prompt for bash/a [ -z \"\$PS1\" ] || PS1='~ # '" ${WORKDIR}/profile
   echo 'cd /' >> ${WORKDIR}/profile
}

do_install:prepend:trustedvm-v4-1 (){
   sed -e '/-z "\$PS1"/d' -i ${WORKDIR}/profile
   sed -i "/# Set the prompt for bash/a [ -z \"\$PS1\" ] || PS1='~ # '" ${WORKDIR}/profile
   echo 'cd /' >> ${WORKDIR}/profile
}
