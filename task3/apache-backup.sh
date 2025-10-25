#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_DIR="./backups"
BACKUP_FILE="$BACKUP_DIR/apache_backup_$DATE.tar.gz"

tar -czf $BACKUP_FILE /etc/apache2/ /var/www/html/ 2>/dev/null

echo "=== Apache Backup Verification - $DATE ===" > $BACKUP_DIR/apache_verify_$DATE.log
tar -tzf $BACKUP_FILE >> $BACKUP_DIR/apache_verify_$DATE.log 2>&1
echo "Backup created: $BACKUP_FILE" >> $BACKUP_DIR/apache_verify_$DATE.log
