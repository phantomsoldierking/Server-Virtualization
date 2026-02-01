#!/bin/bash

SERVER_IP="192.168.122.251"

echo "=== Pinging Server VM ==="
ping -c 4 $SERVER_IP

echo
echo "=== Accessing Web Server ==="
curl http://$SERVER_IP
