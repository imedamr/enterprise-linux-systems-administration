
#!/usr/bin/bash

# ==========================================
# Linux Administration Lab - Backup Script
# ==========================================

SOURCE_DIR="/opt/linux-admin"
BACKUP_DIR="/data/backups"
LOG_DIR="/opt/linux-admin/logs"
LOG_FILE="$LOG_DIR/backup.log"
RETENTION_DAYS=7

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/linux-admin-backup-$TIMESTAMP.tar.gz"

# Create log directory if necessary
mkdir -p "$LOG_DIR"

# Record output in the log file and terminal
exec > >(tee -a "$LOG_FILE") 2>&1

echo "=========================================="
echo "BACKUP PROCESS: $(date)"
echo "=========================================="

# Check source directory
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

# Check backup destination
if [ ! -d "$BACKUP_DIR" ]; then
    echo "ERROR: Backup directory does not exist."
    exit 1
fi

# Verify backup filesystem is mounted
if ! mountpoint -q /data; then
    echo "ERROR: /data is not mounted. Backup aborted."
    exit 1
fi

# Create compressed backup, excluding runtime logs
if tar \
    --exclude="$(basename "$SOURCE_DIR")/logs" \
    -czf "$BACKUP_FILE" \
    -C "$(dirname "$SOURCE_DIR")" \
    "$(basename "$SOURCE_DIR")"; then

    echo "Backup created successfully."
else
    echo "ERROR: Backup creation failed."
    rm -f "$BACKUP_FILE"
    exit 1
fi

# Verify archive integrity
if tar -tzf "$BACKUP_FILE" > /dev/null; then
    echo "Backup integrity verification: PASSED"
else
    echo "ERROR: Backup verification failed."
    rm -f "$BACKUP_FILE"
    exit 1
fi

echo "Backup file: $BACKUP_FILE"

# Remove backups older than the retention period
find "$BACKUP_DIR" -type f \
    -name 'linux-admin-backup-*.tar.gz' \
    -mtime +"$RETENTION_DAYS" -print -delete

echo "Retention cleanup completed."
echo "Backup process completed: $(date)"
echo "=========================================="
