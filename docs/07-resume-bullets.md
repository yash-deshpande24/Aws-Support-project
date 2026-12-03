# Resume Content for This Project

## Project entry (copy and edit)

**AWS Web Application Hosting, Monitoring and L1 Support Simulation** | Personal Project | [Month Year]
*AWS (EC2, S3, IAM, CloudWatch, SNS, VPC/Security Groups, RDS), Linux, Shell Scripting, SQL, Apache*

- Deployed an Apache-based web application on an Amazon Linux EC2 instance in a VPC, restricting access using Security Groups (SSH from a single IP, HTTP public).
- Configured an IAM role with least-privilege permissions so the server could upload log backups to S3 without storing access keys.
- Set up CloudWatch dashboards and alarms (CPU, status checks) with SNS email notifications for proactive incident alerts.
- Wrote shell scripts to automate health checks (service, port, HTTP status, disk, memory) and daily log backups to S3 using cron.
- Simulated and resolved 4 production incidents (service down, blocked port, disk full, high CPU) using log analysis, `systemctl`, `grep`, `df`, `top`, documenting each with a ticket, RCA and preventive action.
- Practiced SQL (SELECT, JOIN, GROUP BY, HAVING) on a support-ticket database using MySQL on RDS.

## Short version (if space is limited)

- Hosted and monitored a web application on AWS EC2 with CloudWatch alarms, SNS alerts, IAM roles and S3 log backups.
- Automated health checks and backups with Linux shell scripts and cron; resolved 4 simulated incidents with documented RCA.

## Skills section

**Operating Systems:** Linux (Amazon Linux, Ubuntu basics), Windows
**Cloud:** AWS EC2, S3, IAM, VPC, Security Groups, CloudWatch, SNS, RDS (basic)
**Databases:** MySQL, SQL (SELECT, JOINs, GROUP BY, indexes)
**Networking:** TCP/IP, DNS, HTTP/HTTPS, ports, ping, traceroute, nslookup
**Tools and Support:** Shell scripting, cron, log analysis, incident management (P1-P4), ticket documentation

## Tips
- Put the GitHub link of this project in your resume.
- Replace [Month Year] with when you really completed it.
- Do not list a technology you did not use in the project.
