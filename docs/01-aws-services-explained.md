# AWS Services Used and Why

| Service | What it is | Why it is used here | Interview one-liner |
|---------|-----------|---------------------|---------------------|
| EC2 | Virtual server | Hosts the web application | "Virtual servers in the cloud where I choose OS, CPU and memory." |
| Security Group | Virtual firewall for EC2 | Allows only port 22 (SSH) and 80 (HTTP) | "Controls inbound and outbound traffic by port and IP." |
| VPC | Private network in AWS | EC2 runs in the default VPC and public subnet | "My isolated network with subnets and route tables." |
| IAM Role | Permissions for AWS resources | Lets EC2 write to S3 and CloudWatch without storing keys | "Least privilege access without hard-coded credentials." |
| S3 | Object storage | Stores log backups | "Durable storage for files, backups and logs." |
| CloudWatch | Monitoring and logging | Metrics, dashboard, alarms | "Monitors CPU, disk, status checks and triggers alarms." |
| SNS | Notification service | Emails me when an alarm fires | "Sends alerts by email or SMS." |
| RDS (optional) | Managed database | MySQL for SQL practice and DB troubleshooting | "Managed relational database; AWS handles patching and backups." |

## Why these and not others?

An L1 support engineer mostly **monitors, checks logs, restarts services, and escalates**. EC2, CloudWatch, S3, IAM and Security Groups are the services you will touch most. Advanced services (EKS, Lambda, CloudFormation) are not needed at fresher level.
