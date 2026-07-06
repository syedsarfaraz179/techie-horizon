#!/bin/bash
#date: 03/07/2026
#modification: 03/07/2026
#purpose: To install and configure nginx service

echo "Updating system.."
sudo yum update -y

echo "Installing nginx.."
sudo yum install nginx -y

echo "Changing nginx port to 81.."
sudo sed -i 's/listen		80;/listen		81;/' /etc/nginx/nginx.conf

echo "creating simple index page.."
echo "<h1> welcome to sarfaraz official webpage</h1>" | sudo tee /usr/share/nginx/html/index.html

echo "starting nginx.."
sudo systemctl enable nginx
sudo systemctl start nginx 
sudo systemctl restart nginx

echo "nginx installation completed."
