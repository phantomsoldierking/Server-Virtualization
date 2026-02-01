#!/bin/bash

SERVER_IP=$(hostname -I | awk '{print $1}')

sudo tee /var/www/html/index.html > /dev/null <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>VM Web Server</title>
</head>
<body>
    <h1>This is a Web Server from VM</h1>
    <p>Served from Apache running inside a Virtual Machine</p>
    <p>IP Address: $SERVER_IP</p>
</body>
</html>
EOF

echo "Web page updated successfully."
