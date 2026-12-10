
#!/bin/bash

echo "Starting Nginx installation..."

# Update packages
sudo apt update -y

# Install Nginx
sudo apt install nginx -y

# Enable Nginx
sudo systemctl enable nginx

# Start Nginx
sudo systemctl start nginx

# Check Nginx status
if systemctl is-active --quiet nginx
then
    echo "Nginx installed and running successfully"
else
    echo "Nginx installation failed or service is not running"
    exit 1
fi

echo "Nginx installation completed"
