#!/bin/bash
DATE=$(date +%Y-%m-%d_%H-%M)
BACKUP_DIR="/home/ubuntu/backups"
mkdir -p $BACKUP_DIR

echo "Starting backup - $DATE"

sudo docker exec sitesafe_db_1 mysqldump -u root -psitesafe123 sitesafe > $BACKUP_DIR/backup_$DATE.sql

echo "Uploading to S3..."
aws s3 cp $BACKUP_DIR/backup_$DATE.sql s3://sitesafe-documents-sarthak/

echo "Backup uploaded to S3 successfully!"
echo "Done - $DATE"


