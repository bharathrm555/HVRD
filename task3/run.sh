cat > backup.sh << 'EOF'
#!/bin/bash

# Create backups directory
mkdir -p ./backups

# Install Apache and Nginx
echo "Installing Apache and Nginx..."
sudo apt update
sudo apt install apache2 nginx -y

# Start and enable services
sudo systemctl start apache2 nginx
sudo systemctl enable apache2 nginx

# Create sample content
sudo mkdir -p /var/www/html /usr/share/nginx/html
echo "Apache Server" | sudo tee /var/www/html/index.html
echo "Nginx Server" | sudo tee /usr/share/nginx/html/index.html

# Create Apache backup script
cat > ./apache-backup.sh << 'SCRIPT'
#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_DIR="./backups"
BACKUP_FILE="$BACKUP_DIR/apache_backup_$DATE.tar.gz"

tar -czf $BACKUP_FILE /etc/apache2/ /var/www/html/ 2>/dev/null

echo "=== Apache Backup Verification - $DATE ===" > $BACKUP_DIR/apache_verify_$DATE.log
tar -tzf $BACKUP_FILE >> $BACKUP_DIR/apache_verify_$DATE.log 2>&1
echo "Backup created: $BACKUP_FILE" >> $BACKUP_DIR/apache_verify_$DATE.log
SCRIPT

# Create Nginx backup script
cat > ./nginx-backup.sh << 'SCRIPT'
#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_DIR="./backups"
BACKUP_FILE="$BACKUP_DIR/nginx_backup_$DATE.tar.gz"

tar -czf $BACKUP_FILE /etc/nginx/ /usr/share/nginx/html/ 2>/dev/null

echo "=== Nginx Backup Verification - $DATE ===" > $BACKUP_DIR/nginx_verify_$DATE.log
tar -tzf $BACKUP_FILE >> $BACKUP_DIR/nginx_verify_$DATE.log 2>&1
echo "Backup created: $BACKUP_FILE" >> $BACKUP_DIR/nginx_verify_$DATE.log
SCRIPT

# Make scripts executable
chmod +x ./apache-backup.sh
chmod +x ./nginx-backup.sh

# Test backups
echo "Running test backups..."
sudo ./apache-backup.sh
sudo ./nginx-backup.sh

# Display results
echo ""
echo "=== Backup files created ==="
ls -lh ./backups/*.tar.gz

echo ""
echo "=== Verification logs ==="
cat ./backups/apache_verify_*.log
cat ./backups/nginx_verify_*.log

# Get absolute path for cron
SCRIPT_DIR=$(pwd)

# Add cron jobs
echo ""
echo "Setting up cron jobs..."
(sudo crontab -l 2>/dev/null; echo "0 0 * * 2 $SCRIPT_DIR/apache-backup.sh"; echo "0 0 * * 2 $SCRIPT_DIR/nginx-backup.sh") | sudo crontab -

echo ""
echo "=== Cron jobs configured ==="
sudo crontab -l

echo ""
echo "Task 3 setup complete!"
EOF

chmod +x backup.sh
./backup.sh
