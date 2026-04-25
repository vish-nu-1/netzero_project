
# Automated Server Provision Script
# Author: Vishnu Naravoor Padavetty
# Purpose: Build a secure web + database server with zero interaction


# Stop script if any command fails
set -e


# 1. Update & Upgrade System

# -y automatically answers "yes" to avoid prompts
sudo apt update -y
sudo apt upgrade -y


# 2. Install Core Stack

# nginx = web server
# mysql-server = database server
# php + php-fpm = backend runtime for dynamic apps
# htop, tree = admin tools
sudo apt install -y nginx mysql-server php php-fpm php-mysql htop tree


# 3. Enable & Start Services

# Ensures services run now and on reboot
sudo systemctl enable nginx
sudo systemctl start nginx

sudo systemctl enable mysql
sudo systemctl start mysql

sudo systemctl enable php8.3-fpm || true
sudo systemctl start php8.3-fpm || true


# 4. Configure Firewall (UFW)

# --force avoids interactive confirmation
sudo ufw --force reset

# Default policies
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Allow only required ports
sudo ufw allow 22   # SSH
sudo ufw allow 80   # HTTP
sudo ufw allow 443  # HTTPS

# Enable firewall without prompt
sudo ufw --force enable


# 5. Create Landing Page

# Custom page to prove provisioning worked
echo "<html>
<head><title>Coming Soon</title></head>
<body style='font-family: Arial; text-align:center; margin-top:50px;'>
<h1>Coming Soon</h1>
<p>Provisioned by Vishnu</p>
</body>
</html>" | sudo tee /var/www/html/index.html

# Restart nginx to apply changes
sudo systemctl restart nginx


# 6. Output Status

echo "===================================="
echo "Server Provisioning Complete!"
echo "Web server, database, and firewall are ready."
echo "===================================="