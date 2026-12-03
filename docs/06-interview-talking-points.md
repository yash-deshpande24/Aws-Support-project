# Interview Talking Points for This Project

## 30-second explanation
"I built a small cloud project on AWS. I hosted a web application on an EC2 Linux server, restricted access with a Security Group, and used an IAM role so the server could back up logs to S3 securely. I monitored it with CloudWatch alarms and SNS email alerts and wrote shell scripts for health checks. Then I simulated four production incidents, like service down, security group blocking traffic, disk full, and high CPU, and documented each one with a ticket, root cause and prevention."

## Likely questions and answers

**Why did you use an IAM role instead of access keys?**
Roles give temporary credentials automatically, so no keys are stored on the server. It is safer and follows least privilege.

**The site works on the server but not from your browser. What do you check?**
Security Group inbound rules, then NACL and route table, and whether the instance has a public IP.

**How did you monitor the server?**
CloudWatch metrics and alarms on CPU and status checks, with SNS email alerts, plus a cron-based shell script that checks service, port, HTTP code, disk and memory.

**What does your health check script do?**
Checks that httpd is running, port 80 is listening, the HTTP response is 200, disk and memory are under limits, and counts errors in the log. It exits with an error code on failure so it can be used in automation.

**What was the hardest issue?**
Pick a real one from your own run (for example, SNS email not arriving until the subscription was confirmed, or SSH failing because of key permissions) and explain how you solved it.

**What will you do if disk is full?**
Find the folder with `df -h` and `du`, back up or compress logs, remove safely, and set up log rotation and an alarm.

**What would you improve?**
Add the CloudWatch agent for memory/disk metrics, log rotation, a load balancer with two instances, and automation using CloudFormation or Terraform.

## Be honest
Only claim what you actually built and tested. Keep your screenshots and be ready to explain every command.
