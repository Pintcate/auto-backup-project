
#!/bin/bash

# ==========================================
# AUTO BACKUP SCRIPT
# ==========================================

SOURCE_DIR="$HOME/auto-backup-project"
BACKUP_DIR="$HOME/auto-backup-project/backups"
LOG_DIR="$HOME/auto-backup-project/logs"
LOG_FILE="$LOG_DIR/backup.log"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.tar.gz"

# ==========================================
# LOGGING FUNCTION
# ==========================================

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# ==========================================
# CREATE REQUIRED DIRECTORIES
# ==========================================

if ! mkdir -p "$BACKUP_DIR" "$LOG_DIR"; then
    echo "ERROR: Cannot create backup or log directories."
    exit 1
fi

# ==========================================
# CHECK LOG FILE
# ==========================================

if ! touch "$LOG_FILE"; then
    echo "ERROR: Cannot access log file: $LOG_FILE"
    exit 1
fi

# ==========================================
# CHECK SOURCE DIRECTORY
# ==========================================

if [ ! -d "$SOURCE_DIR" ]; then
    log_message "ERROR: Source directory does not exist."
    exit 1
fi

log_message "Backup process started."

# ======================================
# ==========================================
# DELETE BACKUPS OLDER THAN 7 DAYS
# ==========================================
# ==========================================
# CREATE AND VERIFY BACKUP
# ==========================================

if tar \
    --exclude='backups' \
    --exclude='logs' \
    --exclude='backup.log' \
    --exclude='backup.sh.save' \
    -czf "$BACKUP_FILE" \
    -C "$SOURCE_DIR" .; then

    log_message "Backup archive created. Starting integrity verification."

else

    log_message "ERROR: TAR compression failed."
    rm -f "$BACKUP_FILE"
    exit 1

fi

# ==========================================
# VERIFY BACKUP INTEGRITY
# ==========================================

if tar -tzf "$BACKUP_FILE" > /dev/null 2>&1; then

    log_message "SUCCESS: Backup integrity verification passed."
    log_message "SUCCESS: Backup created: $BACKUP_FILE"

else

    log_message "ERROR: Backup integrity verification failed."
    rm -f "$BACKUP_FILE"
    exit 1

fi

log_message "Starting old backup cleanup."

if CLEANUP_OUTPUT=$(find "$BACKUP_DIR" \
    -type f \
    -name "backup-*.tar.gz" \
    -mmin +10080 \
    -print -delete 2>&1); then

    if [ -n "$CLEANUP_OUTPUT" ]; then
        while IFS= read -r OLD_FILE; do
            log_message "Deleted old backup: $OLD_FILE"
        done <<< "$CLEANUP_OUTPUT"
    else
        log_message "No backups older than 7 days found."
    fi

    log_message "SUCCESS: Backup cleanup completed."

else

    log_message "ERROR: Backup cleanup failed: $CLEANUP_OUTPUT"

fi

# ==========================================
# BACKUP COMPLETED
# ==========================================

log_message "Backup process finished successfully."

exit 0

