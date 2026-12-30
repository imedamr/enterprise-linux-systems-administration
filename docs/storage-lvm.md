# Storage and LVM Administration

## 1. Overview

This module demonstrates Linux storage administration using
Logical Volume Manager (LVM) on Ubuntu Server 24.04.

A separate logical volume was created and configured
for backup storage.

## 2. Storage Configuration

| Component | Configuration |
|---|---|
| Volume Group | ubuntu-vg |
| Logical Volume | data-lv |
| Filesystem | ext4 |
| Mount Point | /data |
| Capacity | Approximately 10 GB |
| Used Space | 72 KB at last inspection |

## 3. Persistent Mount Configuration

The logical volume is configured in /etc/fstab
using its filesystem UUID:

UUID=68b07a2f-e577-452f-a104-44c31f01c664 /data ext4 defaults 0 2

Using UUID provides a stable filesystem identifier.

## 4. Verification

The following checks were performed:

- Filesystem identified with blkid.
- UUID compared with /etc/fstab.
- Mount point verified using df -hT.
- Filesystem type confirmed as ext4.
- Backup destination confirmed as /data/backups.

## 5. Backup Integration

The backup script uses /data/backups as its destination.

Before creating an archive, it checks that /data
is mounted using:

mountpoint -q /data

If the filesystem is not mounted, the backup process
is aborted to avoid writing backup data to the root filesystem.

## 6. Operational Considerations

- Monitor available storage capacity.
- Verify filesystem mounts before backup operations.
- Maintain valid /etc/fstab entries.
- Test recovery procedures periodically.
- Keep additional backup copies outside the VM.

## 7. Validation Status

- LVM logical volume creation: PASSED
- ext4 filesystem creation: PASSED
- /data mount configuration: PASSED
- UUID verification: PASSED
- /etc/fstab validation: PASSED
- systemd configuration reload: PASSED
- Reboot persistence test: PASSED

The system was rebooted on December 30, 2026.

After reboot, the /data filesystem mounted automatically
using the configured UUID.

Filesystem verification:

- Device: /dev/mapper/ubuntu--vg-data--lv
- Filesystem: ext4
- Capacity: 9.8 GB
- Available space: 9.3 GB
- Mount status: read/write
