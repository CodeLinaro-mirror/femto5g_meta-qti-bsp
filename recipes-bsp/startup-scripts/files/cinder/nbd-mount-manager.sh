#!/bin/sh

# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# SPDX-License-Identifier: BSD-3-Clause-Clear

# =====================================================================
# File:   nbd-mount-manager.sh
# Desc:   Script to mount all partitions for NBD-booted systems.
#         Bypasses standard systemd mounts to ensure network stability.
# =====================================================================

# These must match the NBD mappings created in csmrd-init -nbdclient binding
# nbd0 = system (handled by csmrd-init)
# nbd1 = systemrw,
# nbd2 = persist, 
# nbd3 = userdata, 
# nbd4 = cache, 
# nbd5 = firmware,
# nbd7 = modem
MOUNT_LIST="
  /dev/nbd1|/systemrw|ext4|rw,noatime,data=ordered,noauto_da_alloc,discard,noexec,nodev,noauto,rootcontext=system_u:object_r:system_data_t:s0
  /dev/nbd2|/persist|ext4|rw,noatime,data=ordered,noauto_da_alloc,discard,noexec,nodev,nosuid,noauto,rootcontext=system_u:object_r:persist_t:s0
  /dev/nbd3|/data|ext4|rw,noatime,nosuid,nodev,barrier=1,data=ordered,noauto_da_alloc,discard,noexec,noauto,rootcontext=system_u:object_r:data_t:s0,inlinecrypt
  /dev/nbd4|/cache|ext4|noatime,data=ordered,noauto_da_alloc,discard,noexec,nodev,nosuid,noauto,rootcontext=system_u:object_r:cache_t:s0
  /dev/nbd5|/firmware|vfat|ro,noexec,nodev,context=system_u:object_r:firmware_t:s0
  /dev/nbd7|/manifest_a|vfat|rw,noexec,nodev,context=system_u:object_r:manifest_t:s0
"

# Check if kernel cmdline has network_boot
if grep -q "network_boot" /proc/cmdline; then
    echo "Detection: /dev/nbd0 found in mount list. Proceeding with NBD mounts..."
else
    echo "Detection: nbd0 not found in mounts. Assuming eMMC boot. Skipping NBD mounts."
    #Expected to skip this mount scripts for eMMC mount
    exit 0
fi

echo "--- NBD Mount Manager Starting ---"

        # Check and run Only if this is a Network Boot
        if ! grep -q "network_boot" /proc/cmdline; then
                echo "Boot mode is NOT network_boot. Skipping NBD mounts."
                exit 0
        fi

echo "Network boot detected. Processing NBD mounts..."

# 2. Execute Mounts
for entry in $MOUNT_LIST; do
    # Split the string using IFS (Internal Field Separator)
    # We use ":" to split the entry into 4 variables
    OLD_IFS=$IFS
    IFS="|"
    set -- $entry
    DEV=$1
    MNT_POINT=$2
    FS_TYPE=$3
    OPTS=$4
    IFS=$OLD_IFS
                
            echo "Attempting to mount $DEV to $MNT_POINT..."

# Use the dynamic filesystem type ($FS_TYPE) instead of hardcoded ext4
    mount -t "$FS_TYPE" -o "$OPTS" "$DEV" "$MNT_POINT"

              if [ $? -eq 0 ]; then
                  echo "Successfully mounted $MNT_POINT"
              else
                  echo "ERROR: Failed to mount $DEV to $MNT_POINT"
                  #  /sbin/sys_reboot "dm-verity network device corrupted" -f
              fi
done
echo "--- All NBD mounts completed ---"