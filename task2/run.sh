cat > user-management.sh << 'EOF'
#!/bin/bash

# Create users
sudo useradd sarah
sudo useradd mike

# Set passwords
echo "sarah:Srah_54590" | sudo chpasswd
echo "mike:Mke_54590" | sudo chpasswd

# Create workspace directories
sudo mkdir -p /home/sarah/workspace
sudo mkdir -p /home/mike/workspace

# Set ownership
sudo chown sarah:sarah /home/sarah/workspace
sudo chown mike:mike /home/mike/workspace

# Set permissions (only owner can access)
sudo chmod 700 /home/sarah/workspace
sudo chmod 700 /home/mike/workspace

# Configure password policy (30 days expiration)
sudo chage -M 30 sarah
sudo chage -M 30 mike

# Display results
echo "=== User Management Completed ==="
echo ""
echo "Users created:"
id sarah
id mike
echo ""
echo "Workspace directories:"
ls -ld /home/sarah/workspace
ls -ld /home/mike/workspace
echo ""
echo "Password policies:"
sudo chage -l sarah
sudo chage -l mike
EOF

chmod +x user-management.sh
sudo ./user-management.sh
