# Install htop
sudo apt install htop -y

cat > system-monitor.sh << 'EOF'
#!/bin/bash
DATE=$(date +%Y-%m-%d_%H-%M)
LOG_DIR="."

echo "=== System Monitoring Report - $DATE ===" > $LOG_DIR/monitor_$DATE.log
echo "" >> $LOG_DIR/monitor_$DATE.log
echo "CPU and Memory Usage (htop snapshot):" >> $LOG_DIR/monitor_$DATE.log
TERM=linux timeout 2 htop -C 2>/dev/null | head -20 >> $LOG_DIR/monitor_$DATE.log
echo "" >> $LOG_DIR/monitor_$DATE.log
echo "Disk Usage:" >> $LOG_DIR/monitor_$DATE.log
df -h >> $LOG_DIR/monitor_$DATE.log
echo "" >> $LOG_DIR/monitor_$DATE.log
echo "Directory Usage (Top 10):" >> $LOG_DIR/monitor_$DATE.log
du -sh /* 2>/dev/null | sort -hr | head -10 >> $LOG_DIR/monitor_$DATE.log
echo "" >> $LOG_DIR/monitor_$DATE.log
echo "Top 10 Resource Intensive Processes:" >> $LOG_DIR/monitor_$DATE.log
ps aux --sort=-%cpu | head -11 >> $LOG_DIR/monitor_$DATE.log
EOF

chmod +x system-monitor.sh
./system-monitor.sh
