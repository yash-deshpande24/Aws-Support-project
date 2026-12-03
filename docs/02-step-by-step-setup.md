# Step-by-Step Setup Guide

Region: choose one close to you (for example Asia Pacific, Mumbai). Use the same region for everything.

## Step 0: Safety first
1. Sign in to the AWS console. Do not use the root account for daily work; create an IAM user with MFA if possible.
2. Open **Billing > Budgets** and create a small budget alert (for example 5 USD).

## Step 1: Create an S3 bucket (for log backups)
1. S3 > **Create bucket**, name it globally unique (for example `yourname-support-logs-2026`).
2. Keep **Block all public access** ON.
3. Create the bucket.

## Step 2: Create an IAM role for EC2
1. IAM > Roles > **Create role** > AWS service > EC2.
2. Attach **CloudWatchAgentServerPolicy**.
3. Create a custom inline policy limited to your bucket:
```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Action": ["s3:PutObject", "s3:ListBucket"],
    "Resource": [
      "arn:aws:s3:::YOUR-BUCKET-NAME",
      "arn:aws:s3:::YOUR-BUCKET-NAME/*"
    ]
  }]
}
```
4. Name the role `ec2-support-role`.

## Step 3: Create a Security Group
1. EC2 > Security Groups > **Create**: `web-sg`.
2. Inbound rules:
   - SSH (22) from **My IP** only
   - HTTP (80) from Anywhere (0.0.0.0/0)
3. Leave outbound as default.

## Step 4: Launch the EC2 instance
1. EC2 > **Launch instance**. Name: `support-web-01`.
2. AMI: **Amazon Linux 2023**. Type: **t2.micro / t3.micro** (Free Tier eligible).
3. Key pair: create `support-key.pem` and save it safely.
4. Network: default VPC, **Auto-assign public IP: enable**, select `web-sg`.
5. Advanced details: IAM instance profile = `ec2-support-role`. Paste `scripts/user_data.sh` in **User data**.
6. Launch, wait for **2/2 status checks passed**.
7. Open `http://<public-ip>` in the browser. You should see the demo page. Take a screenshot.

## Step 5: Connect with SSH and copy scripts
```bash
chmod 400 support-key.pem
ssh -i support-key.pem ec2-user@<public-ip>
```
On the server:
```bash
sudo mkdir -p /opt/support-scripts /var/log/support
sudo chown -R ec2-user:ec2-user /opt/support-scripts /var/log/support
```
From your laptop, copy the scripts:
```bash
scp -i support-key.pem scripts/*.sh ec2-user@<public-ip>:/opt/support-scripts/
```
Back on the server:
```bash
chmod +x /opt/support-scripts/*.sh
/opt/support-scripts/health_check.sh httpd 80
/opt/support-scripts/log_error_report.sh
```

## Step 6: Schedule the health check with cron
```bash
sudo dnf install -y cronie && sudo systemctl enable --now crond
crontab -e
```
Add:
```
*/5 * * * * /opt/support-scripts/health_check.sh >> /var/log/support/health.log 2>&1
0 1 * * * /opt/support-scripts/backup_logs_to_s3.sh YOUR-BUCKET-NAME >> /var/log/support/backup.log 2>&1
```
Test the backup once manually and confirm the file appears in S3.

## Step 7: Set up CloudWatch monitoring
1. EC2 > select instance > **Monitoring** tab to view CPU and network graphs.
2. CloudWatch > Alarms > **Create alarm**:
   - Metric: EC2 > Per-Instance > **CPUUtilization**, threshold > 70% for 5 minutes
   - Another alarm: **StatusCheckFailed** >= 1
3. Notification: create an **SNS topic** `support-alerts`, add your email, and **confirm the subscription email**.
4. Create a **Dashboard** `support-dashboard` with CPU, network in/out and status check widgets. Screenshot it.
5. (Optional) Configure the CloudWatch agent to ship `/var/log/httpd/error_log` and memory/disk metrics to CloudWatch Logs.

## Step 8: (Optional) RDS MySQL
1. RDS > Create database > MySQL > **Free tier** template, `db.t3.micro` or `db.t4g.micro`.
2. Public access: **No**. Create a security group `db-sg` allowing port **3306 only from `web-sg`**.
3. From EC2:
```bash
sudo dnf install -y mariadb105
mysql -h <rds-endpoint> -u admin -p < sql/schema.sql
mysql -h <rds-endpoint> -u admin -p support_db < sql/support_queries.sql
```

## Step 9: Run the 4 incidents
Follow `04-incident-simulations.md`. Fill one ticket per incident using `templates/incident_ticket_template.md`.

## Step 10: Clean up (important)
Terminate EC2, delete RDS (skip final snapshot if not needed), empty and delete the S3 bucket, delete alarms and the SNS topic. Check Billing the next day.
