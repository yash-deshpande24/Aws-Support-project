#!/bin/bash
# backup_logs_to_s3.sh - compress web server logs and upload them to S3
# Requires: IAM role on EC2 with s3:PutObject for the bucket, AWS CLI installed.
# Usage: ./backup_logs_to_s3.sh your-bucket-name
# Cron (daily 1 AM): 0 1 * * * /opt/support-scripts/backup_logs_to_s3.sh your-bucket-name

BUCKET="$1"
if [ -z "$BUCKET" ]; then
  echo "Usage: $0 <bucket-name>"
  exit 1
fi

DATE=$(date +%F)
HOST=$(hostname)
ARCHIVE="/tmp/logs-${HOST}-${DATE}.tar.gz"

tar -czf "$ARCHIVE" /var/log/httpd /var/log/support 2>/dev/null
if aws s3 cp "$ARCHIVE" "s3://${BUCKET}/logs/${HOST}/${DATE}/"; then
  echo "$(date '+%F %T') Backup uploaded: s3://${BUCKET}/logs/${HOST}/${DATE}/"
  rm -f "$ARCHIVE"
else
  echo "$(date '+%F %T') Backup FAILED. Check IAM role and bucket name."
  exit 1
fi
