#!/bin/bash
#date: 03/07/2026
#modification: 03/07/2026
#purpose: Install and setup Apache-Tomcat 

echo "updating system.."
sudo yum update -y

echo "Instslling java.."
sudo yum install java-17-amazon-corretto-devel -y

cd /tmp

echo "Downloading tomcat.."
wget https://archive.apache.org/dist/tomcat/tomcat-10/v10.1.56/bin/apache-tomcat-10.1.56.tar.gz

echo "Extrating Tomcat.."
tar -xzf apache-tomcat-10.1.56.tar.gz

echo "changing tomcat port to 8082.."
sudo sed -i 's/port="8080"/"8082"/' /tmp/apache-tomcat-10.1.56/webapps/myapp


cat <<EOF > /tmp/apache-tomcat-10.1.56/webapps/myapp/index.jsp
<html>
<head>
<title>Sample App</title>
</head>
<body>
<h1>Tomcat Deployment Successful</h1>
</body>
</html>
EOF

echo "starting tomcat.."
chmod +x /tmp/apache-tomcat-10.1.56/bin/*.sh
/tmp/apache-tomcat-10.1.56/bin/startup.sh

echo "tomcat installation complete."
