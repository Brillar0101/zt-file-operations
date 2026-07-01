#!/bin/bash
USER=rhel

echo "Adding wheel" > /root/post-run.log
usermod -aG wheel rhel

echo "Setup vm control01" > /tmp/progress.log

chmod 666 /tmp/progress.log

# Create lab working directory
mkdir -p /home/rhel/fileops-lab

# Create a messy project directory that Manager Scott "organized"
mkdir -p /home/rhel/fileops-lab/scotts-mess/{stuff,things,misc,temp,old}

cat > /home/rhel/fileops-lab/scotts-mess/stuff/important-data.txt << 'EOF'
Super-Business Q1 Revenue Report
Total Revenue: $157,000
Total Expenses: $104,000
Net Profit: $53,000
EOF

cat > /home/rhel/fileops-lab/scotts-mess/things/server-notes.txt << 'EOF'
Server maintenance notes:
- web-server-01: Updated March 1st
- db-server-01: Needs kernel update
- app-server-01: Needs Java upgrade to 17
- app-server-02: Schedule decommission
EOF

cat > /home/rhel/fileops-lab/scotts-mess/misc/passwords.txt << 'EOF'
NOTE FROM NATE: This is a DEMO file for the lab exercise.
These are NOT real passwords. Scott left a real file like
this on a production server once. We had to rotate every
credential in the company. Don't be like Scott.

demo-user: password123
test-account: admin2025
EOF

cat > /home/rhel/fileops-lab/scotts-mess/temp/draft-email.txt << 'EOF'
From: Manager Scott
To: All Staff
Subject: New File Organization Policy

Everyone must put all files in a folder called "stuff."
If it doesn't fit in "stuff," put it in "things."
Everything else goes in "misc."

This is efficient management.

- Scott
EOF

cat > /home/rhel/fileops-lab/scotts-mess/old/legacy-config.conf << 'EOF'
# Legacy application config (2019)
# DO NOT DELETE - Scott says "we might need it"
app_name=old_inventory
database=mysql://old-db:3306/inventory_v1
log_level=VERBOSE
max_retries=999
timeout=0
EOF

# Create source files for copy/move exercises
mkdir -p /home/rhel/fileops-lab/source-files/reports
mkdir -p /home/rhel/fileops-lab/source-files/configs
mkdir -p /home/rhel/fileops-lab/source-files/scripts

for month in january february march april may june; do
    cat > /home/rhel/fileops-lab/source-files/reports/${month}-report.txt << EOF
Monthly Report: ${month^} 2026
Status: Complete
Prepared by: Accounting Department
EOF
done

cat > /home/rhel/fileops-lab/source-files/configs/web.conf << 'EOF'
server_name = web-server-01
port = 80
document_root = /var/www/html
EOF

cat > /home/rhel/fileops-lab/source-files/configs/db.conf << 'EOF'
server_name = db-server-01
port = 3306
data_dir = /var/lib/mysql
EOF

cat > /home/rhel/fileops-lab/source-files/configs/app.conf << 'EOF'
server_name = app-server-01
port = 8080
java_home = /usr/lib/jvm/java-17
EOF

cat > /home/rhel/fileops-lab/source-files/scripts/backup.sh << 'SCRIPTEOF'
#!/bin/bash
echo "Running backup..."
tar czf /tmp/backup-$(date +%Y%m%d).tar.gz /var/data/
echo "Backup complete"
SCRIPTEOF

cat > /home/rhel/fileops-lab/source-files/scripts/healthcheck.sh << 'SCRIPTEOF'
#!/bin/bash
echo "Checking services..."
systemctl is-active httpd
systemctl is-active mysqld
echo "Health check complete"
SCRIPTEOF

cat > /home/rhel/fileops-lab/source-files/scripts/cleanup.sh << 'SCRIPTEOF'
#!/bin/bash
echo "Cleaning temp files..."
find /tmp -type f -mtime +7 -delete
echo "Cleanup complete"
SCRIPTEOF

# Create a workspace directory
mkdir -p /home/rhel/fileops-lab/workspace

# Set ownership
chown -R rhel:rhel /home/rhel/fileops-lab

echo "Lab setup complete" >> /tmp/progress.log
