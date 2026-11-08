# Auto Backup Project — `backup.sh`

## 1. Project Overview

Auto Backup is a Linux Bash automation project that creates compressed backups of project files, verifies backup integrity, records backup activities, and removes old backup archives.

The project demonstrates practical Linux system administration and DevOps skills through shell scripting and backup automation.

## 2. Project Objectives

- Automate the creation of compressed backups.
- Generate timestamped backup filenames.
- Maintain backup activity logs.
- Verify that backup archives are valid.
- Handle backup failures safely.
- Automatically clean up old backup archives.

## 3. Project Structure

```text
auto-backup-project/
├── backup.sh
├── README.md
├── backup.log
├── backup.sh.save
├── source-folder/
│   ├── rules.txt
│   └── viewers.txt
├── backups/
│   ├── backup-YYYY-MM-DD_HH-MM-SS.tar.gz
│   └── backup.log
└── logs/
    └── backup.log
```

## 4. Technologies and Linux Commands

| Tool | Purpose |
|---|---|
| Bash | Automation and scripting |
| `tar` | Creates compressed backup archives |
| `date` | Generates timestamps |
| `mkdir` | Creates directories |
| `find` | Locates and removes old backups |
| `touch` | Creates or updates log files |
| `rm` | Removes an incomplete backup after failure |
| `tail` | Displays recent log entries |

## 5. Project Features

### Timestamped Backups
Each backup receives a unique filename containing its creation date and time.

Example:

`backup-2026-11-08_09-10-08.tar.gz`

### Compressed Archives
The script uses TAR and GZIP compression to package project files into `.tar.gz` archives.

### Logging
Backup activities are recorded in:

`logs/backup.log`

The log records backup starts, successful creation, integrity checks, cleanup activities, and errors.

### Backup Integrity Verification
After creating an archive, the script runs:

`tar -tzf`

This checks whether the archive can be read and its contents listed.

### Automatic Cleanup
The script searches for backup archives older than approximately seven days and removes them.

### Error Handling
If TAR compression fails, the script records an error, removes the incomplete archive if present, and exits with a failure status.

## 6. How to Run the Project

Navigate to the project directory:

```bash
cd ~/auto-backup-project
```

Make the script executable if necessary:

```bash
chmod +x backup.sh
```

Run the backup:

```bash
./backup.sh
```

## 7. How to Verify a Backup

List available backup archives:

```bash
ls -lh backups/
```

Select the newest archive:

```bash
LATEST_BACKUP=$(ls -t backups/backup-*.tar.gz | head -n 1)
```

List its contents:

```bash
tar -tzf "$LATEST_BACKUP"
```

## 8. How to View Logs

Display the latest log entries:

```bash
tail -n 15 logs/backup.log
```

## 9. Testing and Validation

The project was tested for:

- Bash syntax errors using `bash -n backup.sh`.
- Successful backup creation.
- Archive readability and integrity.
- Correct backup activity logging.
- Old backup cleanup.
- Simulated TAR compression failure.

The simulated failure test confirmed that the script returned exit code `1` and recorded the compression error.

## 10. Skills Demonstrated

- Linux command-line administration.
- Bash scripting and automation.
- File and directory management.
- Backup and recovery fundamentals.
- Error handling.
- Logging and monitoring.
- Archive integrity verification.
- Basic DevOps practices.

## 11. Conclusion

The Auto Backup project demonstrates how Bash scripting can automate routine system administration tasks. It provides a practical foundation for understanding backup automation, file management, logging, error handling, and data protection on Linux systems.
