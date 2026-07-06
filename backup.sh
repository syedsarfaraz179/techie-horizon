#!/bin/bash

SOURCE="/tmp/files"
BACKUP="/tmp/files_backup.tar.gz"

tar -czf $BACKUP $SOURCE

echo "Backup completed."
