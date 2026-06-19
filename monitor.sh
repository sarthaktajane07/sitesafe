#!/bin/bash
echo "===== SiteSafe Monitor ====="
echo "Date: $(date)"
echo ""
echo "--- CPU Usage ---"
top -bn1 | grep "Cpu(s)"
echo ""
echo "--- Memory Usage ---"
free -m
echo ""
echo "--- Disk Usage ---"
df -h /
echo ""
echo "--- Docker Containers ---"
sudo docker-compose ps
echo ""
echo "--- App Logs (last 5) ---"
sudo docker logs sitesafe_web_1 --tail 5
echo "============================="
