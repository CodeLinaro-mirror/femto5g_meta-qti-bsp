# Keep PTP, RTC and timer selftests while omitting optional firmware tests.
TEST_LIST = " \
    ptp \
    rtc \
    timers \
    "

# Disable the default firmware feature and its libcap/bash dependencies.
PACKAGECONFIG = ""

RDEPENDS:${PN}:remove = "python3 perl perl-module-io-handle"
