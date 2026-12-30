#!/usr/bin/bash

# Logging configuration
LOG_DIR="/opt/linux-admin/logs"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="$LOG_DIR/system-health-$TIMESTAMP.log"

exec > >(tee -a "$LOG_FILE") 2>&1

# Remove health-check logs older than 30 days
find "$LOG_DIR" -type f -name "system-health-*.log" -mtime +30 -delete

# ==========================================
# Linux System Health Check
# Purpose: Collect basic Linux system details
# ==========================================

echo "=================================="
echo "       SYSTEM HEALTH CHECK"
echo "=================================="

# Basic system information
HOSTNAME=$(hostname)
CURRENT_DATE=$(date)
OS_INFO=$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)

echo ""
echo "----- SYSTEM INFORMATION -----"
echo "Hostname: $HOSTNAME"
echo "Date: $CURRENT_DATE"
echo "Operating System: $OS_INFO"

# CPU information
CPU_COUNT=$(nproc)
CPU_MODEL=$(lscpu | grep "Model name" | head -n 1 | cut -d ':' -f 2 | xargs)

echo ""
echo "----- CPU INFORMATION -----"
echo "CPU Model: $CPU_MODEL"
echo "Logical CPUs: $CPU_COUNT"

# Memory information
TOTAL_MEMORY=$(free -h | awk '/^Mem:/ {print $2}')
USED_MEMORY=$(free -h | awk '/^Mem:/ {print $3}')
AVAILABLE_MEMORY=$(free -h | awk '/^Mem:/ {print $7}')

echo ""
echo "----- MEMORY INFORMATION -----"
echo "Total Memory: $TOTAL_MEMORY"
echo "Used Memory: $USED_MEMORY"
echo "Available Memory: $AVAILABLE_MEMORY"

# System uptime and load
UPTIME_INFO=$(uptime -p)
LOAD_AVERAGE=$(awk '{print $1, $2, $3}' /proc/loadavg)

echo ""
echo "----- SYSTEM PERFORMANCE -----"
echo "Uptime: $UPTIME_INFO"
echo "Load Average (1, 5, 15 min): $LOAD_AVERAGE"

# Disk usage monitoring
check_filesystem() {
    local mountpoint="$1"

    local usage
    local available

    usage=$(df -P "$mountpoint" | awk 'NR==2 {gsub("%","",$5); print $5}')
    available=$(df -hP "$mountpoint" | awk 'NR==2 {print $4}')

    echo "$mountpoint: ${usage}% used, ${available} available"

    if (( usage >= 80 )); then
        echo "WARNING: Disk usage is high on $mountpoint"
    else
        echo "Status: OK"
    fi
}

echo ""
echo "----- DISK USAGE -----"

check_filesystem /
check_filesystem /data
check_filesystem /boot

# Systemd service monitoring

echo ""
echo "----- SYSTEMD SERVICE HEALTH -----"

FAILED_SERVICES=$(systemctl --failed --type=service --no-legend --no-pager)

if [ -z "$FAILED_SERVICES" ]; then
    echo "Failed services: 0"
    echo "Status: OK"
else
    echo "WARNING: Failed services detected:"
    echo "$FAILED_SERVICES"
fi


echo ""
echo "=================================="
echo "System information collection completed."
