# Enterprise Linux Systems Administration Lab

A hands-on Linux systems administration project built using Ubuntu Server, VirtualBox, and Vagrant. This lab demonstrates practical skills in Linux administration, storage management, networking, service troubleshooting, Bash scripting, scheduled automation, and backup and recovery operations.

## Project Overview

The objective is to simulate common Linux infrastructure administration tasks in a controlled virtual environment.

The project includes system monitoring scripts, automated backups, Linux user and group management, LVM storage, network configuration, firewall administration, SSH configuration, and systemd service management.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.3 LTS |
| Kernel | Linux 6.8.0-86-generic |
| Architecture | x86-64 |
| Virtualization | Oracle VirtualBox |
| VM Management | Vagrant |
| Hostname | linux-admin-server |
| CPU | 4 vCPUs |
| Memory | 8 GB RAM |
| Root Filesystem | 31 GB ext4 |
| Backup Filesystem | Approximately 10 GB ext4 |
| Storage Management | LVM |

## Project Structure

```text
linux-admin/
├── README.md
├── docs/
│   ├── backup-recovery.md
│   ├── network-troubleshooting.md
│   ├── storage-lvm.md
│   ├── systemd-troubleshooting.md
│   └── user-group-administration.md
├── logs/
├── reports/
└── scripts/
    ├── backup.sh
    └── system-health-check.sh
```

## Implemented Modules

### 1. User and Group Administration

- Created separate administrative, development, and support accounts.
- Configured primary and supplementary group memberships.
- Managed directory ownership and Linux permissions.
- Implemented setgid directory permissions.
- Configured Access Control Lists (ACL) and default ACL entries.

### 2. Storage and LVM Administration

- Created and configured an LVM logical volume.
- Formatted the volume using ext4.
- Mounted dedicated backup storage at `/data`.
- Configured persistent mounting through `/etc/fstab`.
- Verified filesystem UUID and mount configuration.

### 3. Networking and SSH

- Configured NAT and host-only networking.
- Assigned a static host-only IP address.
- Verified network connectivity and DNS resolution.
- Tested SSH connectivity from the Windows host.
- Reviewed SSH authentication and security settings.
- Configured and inspected UFW firewall rules.

### 4. systemd Service Management

- Created and managed systemd service units.
- Enabled, disabled, started, and stopped services.
- Investigated service failures using systemctl and journalctl.
- Documented troubleshooting procedures.

### 5. Bash Scripting and Automation

Developed two administrative scripts:

**system-health-check.sh**
- Collects operating system and hardware information.
- Reports CPU and memory usage.
- Checks uptime and system load.
- Monitors filesystem usage.
- Identifies failed systemd services.
- Maintains timestamped logs with 30-day retention.

**backup.sh**
- Checks source and destination directories.
- Verifies that the backup filesystem is mounted.
- Creates compressed backup archives.
- Excludes runtime logs.
- Validates archive integrity.
- Removes failed archives.
- Implements a seven-day retention policy.

### 6. Cron Job Automation

Configured root Cron jobs:

```cron
*/5 * * * * /opt/linux-admin/scripts/system-health-check.sh >/dev/null 2>&1
0 2 * * * /usr/bin/bash /opt/linux-admin/scripts/backup.sh
```

The system health check runs every five minutes, and backups are scheduled daily at 02:00.

## Backup and Recovery

Backup destination:

```text
/data/backups/
```

Backup archives use timestamped filenames:

```text
linux-admin-backup-YYYY-MM-DD_HH-MM-SS.tar.gz
```

The backup process includes archive integrity verification and retention cleanup.

A manual backup was successfully created and verified. Archive inspection confirmed that runtime logs are excluded.

## Documentation

Detailed operational documentation is available in the `docs/` directory:

- Backup and recovery procedures
- Network and SSH troubleshooting
- Storage and LVM administration
- systemd troubleshooting
- User and group administration

## Project Screenshots

### Server Environment
![Server Environment](screenshots/01-server-environment.png)

### Storage and LVM
![Storage and LVM](screenshots/02-storage-lvm.png)

### User and Group Administration
![Users and Permissions](screenshots/03-user-group-permissions.png)

### Networking and Firewall
![Networking](screenshots/04-networking-firewall.png)

### systemd Troubleshooting
![systemd](screenshots/05-systemd-services.png)

### System Health Monitoring
![Health Check](screenshots/06-system-health-check.png)

### Backup and Recovery
![Backup](screenshots/07-backup-recovery.png)

## Skills Demonstrated

- Linux system administration
- Ubuntu Server
- VirtualBox and Vagrant
- Linux users and groups
- File permissions and ACL
- LVM and ext4 filesystems
- Networking and DNS troubleshooting
- SSH and UFW
- systemd and journalctl
- Bash scripting
- Cron automation
- Backup and recovery
- Operational documentation

## Project Status

This is a practical Linux systems administration learning lab.

Completed and validated modules include:

- Linux server environment setup
- User and group administration
- Storage management and LVM
- Networking and SSH troubleshooting
- systemd service management and journalctl
- Bash scripting and system health checks
- Cron automation
- Backup creation, integrity verification, and recovery
- Backup retention and log management
- Operational documentation

The /data filesystem was successfully tested after a system reboot on December 30, 2026.

The project has been published on GitHub.

Repository: https://github.com/imedamr/enterprise-linux-systems-administration

Further improvements will focus on expanding practical troubleshooting scenarios, automation, and infrastructure administration.

## Author

Personal Linux Systems Administration Lab Project.
