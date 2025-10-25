#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_DIR="./backups"
BACKUP_FILE="$BACKUP_DIR/nginx_backup_$DATE.tar.gz"

tar -czf $BACKUP_FILE /etc/nginx/ /usr/share/nginx/html/ 2>/dev/null

echo "=== Nginx Backup Verification - $DATE ===" > $BACKUP_DIR/nginx_verify_$DATE.log
tar -tzf $BACKUP_FILE >> $BACKUP_DIR/nginx_verify_$DATE.log 2>&1
echo "Backup created: $BACKUP_FILE" >> $BACKUP_DIR/nginx_verify_$DATE.log
