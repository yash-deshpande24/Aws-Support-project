# AWS Web Application Hosting, Monitoring and L1 Support Project

A hands-on project that simulates what an L1 / Application Support engineer does on a cloud-hosted application: deploy it, monitor it, break it, troubleshoot it, escalate it, and document it.

## Project goal

Host a small web application on AWS, monitor its health with CloudWatch and shell scripts, back up logs to S3, and handle 4 simulated production incidents using a ticket and RCA format.

## AWS services used

| Service | Purpose in this project |
|---------|-------------------------|
| EC2 | Linux server (Amazon Linux 2023) that hosts the application |
| VPC + Security Group | Network and firewall rules (ports 22, 80) |
| IAM | Role for EC2 to write to S3 and CloudWatch, with least privilege |
| S3 | Log backup storage |
| CloudWatch | Metrics, logs, dashboard and alarms (CPU, disk, status check) |
| SNS | Email notification when an alarm triggers |
| RDS MySQL (optional) | Database for SQL practice and DB connection troubleshooting |

## Skills demonstrated

Linux commands, shell scripting, log analysis, SQL, networking (ports, security groups, DNS), AWS core services, monitoring and alerting, incident handling (P1 to P4), RCA and documentation.

## Folder structure

```
aws-support-project/
  README.md
  app/index.html                  Sample web page
  scripts/user_data.sh            EC2 bootstrap (installs and starts the web server)
  scripts/health_check.sh         Service, port, HTTP, disk, memory, log error check
  scripts/log_error_report.sh     Counts and shows recent errors in logs
  scripts/backup_logs_to_s3.sh    Compresses and uploads logs to S3
  sql/schema.sql                  Sample support tickets database
  sql/support_queries.sql         Practice queries (SELECT, JOIN, GROUP BY)
  templates/incident_ticket_template.md
  docs/01-aws-services-explained.md
  docs/02-step-by-step-setup.md
  docs/03-architecture.md
  docs/04-incident-simulations.md
  docs/05-troubleshooting-runbook.md
  docs/06-interview-talking-points.md
  docs/07-resume-bullets.md
```

## How to use

1. Read `docs/02-step-by-step-setup.md` and build the project yourself in your own AWS account.
2. Take your own screenshots as proof (EC2, dashboard, alarm, S3 bucket).
3. Run all 4 incidents in `docs/04-incident-simulations.md` and fill in the ticket template.
4. Upload the project to GitHub (scripts, docs, screenshots) and link it on your resume.

## Cost and safety

- Use Free Tier eligible resources (t2.micro or t3.micro). Check current Free Tier terms in your account.
- Set a **billing alarm** before starting.
- **Delete everything** when done (EC2, RDS, S3 bucket, alarms) to avoid charges.
- Never upload your `.pem` key, access keys, or passwords to GitHub.
