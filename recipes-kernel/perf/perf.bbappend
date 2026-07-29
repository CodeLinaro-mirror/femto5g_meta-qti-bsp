PACKAGECONFIG[libtraceevent] = ",NO_LIBTRACEEVENT=1,libtraceevent"

# msm-kernel tools/include/uapi/asm-generic/bitsperlong.h defaults __BITS_PER_LONG=32.
# For aarch64 cross-compilation, override it to 64 so the asm-generic sanity check passes.
EXTRA_OEMAKE:append:aarch64 = " EXTRA_CFLAGS=-D__BITS_PER_LONG=64"
