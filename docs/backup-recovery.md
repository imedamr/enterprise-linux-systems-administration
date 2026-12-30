# Backup and Recovery

## 1. Overview

This module implements an automated backup and recovery process for the Linux Administration Lab.

The system creates compressed archives of `/opt/linux-admin` and stores them on a separate filesystem mounted at `/data`.

## 2. Backup Configuration

| Setting | Value |
|---|---|
| Source directory | `/opt/linux-admin` |
| Backup destination | `/data/backups` |
| Backup format | `.tar.gz` |
| Backup script | `/opt/linux-admin/scripts/backup.sh` |
| Log file | `/opt/linux-admin/logs/backup.log` |
| Scheduled execution | Daily at 02:00 |
| Retention filter | `find -mtime +7` |

## 3. Manual Backup

Execute the backup script:

```bash
sudo /opt/linux-admin/scripts/backup.sh
```

The script:
- Checks that the source and destination directories exist.
- Creates a compressed archive.
- Verifies archive integrity.
- Records the operation in the backup log.
- Removes matching old archives according to the retention filter.

## 4. Automated Backup

The backup is scheduled through the root user's crontab:

```cron
0 2 * * * /opt/linux-admin/scripts/backup.sh
```

The Cron service is enabled and running.

The scheduled execution was tested successfully.

## 5. Backup Verification

List available archives:

```bash
sudo ls -lh /data/backups/
```

Verify an archive:

```bash
sudo tar -tzf /data/backups/BACKUP_FILENAME.tar.gz
```

Replace `BACKUP_FILENAME.tar.gz` with the actual archive name.

## 6. Recovery Procedure

Create a temporary recovery directory:

```bash
sudo mkdir -p /tmp/backup-restore-test
```

Extract an archive:

```bash
sudo tar -xzf /data/backups/BACKUP_FILENAME.tar.gz \
-C /tmp/backup-restore-test
```

Compare the restored files with the original project:

```bash
sudo diff -qr /opt/linux-admin \
/tmp/backup-restore-test/linux-admin
```

Differences may occur when files have changed after the backup was created.

## 7. Retention Policy

The script uses:

```bash
find "$BACKUP_DIR" -type f \
-name 'linux-admin-backup-*.tar.gz' \
-mtime +"$RETENTION_DAYS" -print -delete
```

The configured value is seven days.

GNU `find -mtime +7` selects files older than seven complete 24-hour periods, effectively eight days or older.

The deletion filter was tested in a temporary directory before being used against actual backups.

## 8. Logging and Monitoring

Backup operations are recorded in:

```text
/opt/linux-admin/logs/backup.log
```

Review recent activity:

```bash
sudo tail -n 30 /opt/linux-admin/logs/backup.log
```

## 9. Validation Results

- Manual backup execution: successful.
- Automated Cron execution: successful.
- Archive integrity verification: passed.
- Recovery extraction: tested.
- Restored file comparison: performed.
- Retention filter dry run: successful.
- Retention deletion test: successful.

## 10. Important Operational Considerations

- Verify that `/data` is mounted before relying on it as the backup destination.
- Periodically test recovery, not only archive creation.
- Protect backup archives because they may contain operational configuration and logs.
- Store an additional copy outside the VM for protection against VM or disk failure.

## Backup Exclusion and Integrity Verification

The backup script excludes the runtime logs directory
to prevent unnecessary log files from increasing archive size.

Validation performed on December 30, 2026:

- Backup creation: PASSED
- Archive integrity verification: PASSED
- Backup contents inspection: PASSED
- Runtime logs exclusion: PASSED
- Original logs preserved: YES

The archive was inspected using tar -tzf.
No files under linux-admin/logs/ were found.

The backup script was executed explicitly with Bash.
