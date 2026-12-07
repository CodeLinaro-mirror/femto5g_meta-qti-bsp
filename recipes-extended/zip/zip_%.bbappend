
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

python __anonymous() {
    import os

    distro = d.getVar("HOST_DISTRO")
    version = d.getVar("HOST_DISTRO_VERSION")

    # Normalize empty values
    if not distro or not version:
        bb.note("HOST_DISTRO/HOST_DISTRO_VERSION not fully set, falling back to /etc/os-release")

        os_release = "/etc/os-release"
        try:
            with open(os_release, "r") as f:
                for line in f:
                    if not distro and line.startswith("ID="):
                        distro = line.strip().split("=", 1)[1].strip('"')
                    elif not version and line.startswith("VERSION_ID="):
                        version = line.strip().split("=", 1)[1].strip('"')
        except FileNotFoundError:
            bb.warn("/etc/os-release not found; unable to detect host distro")

    # Final decision point
    if distro == "ubuntu" and version == "24.04":
        bb.note("Applying Ubuntu 24.04 specific patch for unzip")
        d.appendVar("SRC_URI", " file://0001-fileio-fix-mbstowcs-buffer-overflow-bug2165653.patch")
    else:
        bb.note("Host distro detected as %s %s, no Ubuntu 24.04 patch applied" %
                (distro or "unknown", version or "unknown"))
}

