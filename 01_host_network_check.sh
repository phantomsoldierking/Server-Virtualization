#!/bin/bash
echo "=== Host Network Information ==="
nmcli connection show
echo
ip a
echo
echo "Bridge and NAT interfaces listed above"
