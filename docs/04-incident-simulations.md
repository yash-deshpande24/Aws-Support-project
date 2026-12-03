# Incident Simulations

Run each incident on your own EC2 instance. For each one: reproduce it, troubleshoot with the steps below, fix it, and fill in `templates/incident_ticket_template.md`. Take a screenshot of the failure and of the fix.

Use the framework: **Understand, Check, Isolate, Fix or Escalate, Document.**

---

## Incident 1 (P1): Website is down because the web service stopped

**Simulate:** `sudo systemctl stop httpd`

**Symptom:** The browser shows "connection refused" or times out. CloudWatch/health check shows FAIL.

**Troubleshoot:**
```bash
/opt/support-scripts/health_check.sh        # shows service and port FAIL
systemctl status httpd                      # inactive (dead)
sudo tail -50 /var/log/httpd/error_log      # look for the last messages
ss -ltn | grep :80                          # port not listening
```
**Fix:** `sudo systemctl start httpd`, then verify with `curl -I http://localhost`.
**Root cause (example):** Service was stopped manually / crashed.
**Prevention:** Enable the service at boot (`systemctl enable httpd`), alarm on health check failure.

---

## Incident 2 (P2): Website not reachable from outside, but works on the server

**Simulate:** In the Security Group `web-sg`, delete the inbound HTTP (80) rule.

**Symptom:** Browser times out. On the server, `curl localhost` returns 200.

**Troubleshoot:**
```bash
systemctl status httpd          # running
curl -I http://localhost        # 200 OK
ss -ltn | grep :80              # listening
```
Since the service is healthy locally, the problem is **network**: check the Security Group inbound rules, then NACL and route table.
**Fix:** Add back the inbound rule HTTP 80 from 0.0.0.0/0.
**Root cause:** Security Group rule removed.
**Prevention:** Change control for security group edits.

---

## Incident 3 (P2): Disk space almost full

**Simulate:**
```bash
sudo fallocate -l 3G /var/log/support/bigfile.log   # adjust size to your disk (8 GB default)
```
**Symptom:** `health_check.sh` reports disk WARN; writes may fail if full.

**Troubleshoot:**
```bash
df -h
sudo du -sh /var/log/* | sort -rh | head
sudo du -ah /var | sort -rh | head -10
```
**Fix:** Back up and remove the large file:
```bash
/opt/support-scripts/backup_logs_to_s3.sh YOUR-BUCKET-NAME
sudo rm /var/log/support/bigfile.log
df -h
```
**Root cause:** Large log file filled the disk.
**Prevention:** Log rotation (`logrotate`), CloudWatch disk alarm, daily S3 backup.

---

## Incident 4 (P3): High CPU usage

**Simulate:**
```bash
yes > /dev/null &     # starts a CPU-heavy process; note the PID shown
```
Run 2 or 3 copies on a t2.micro to push CPU up.

**Symptom:** CloudWatch CPUUtilization alarm goes to ALARM and you receive an SNS email.

**Troubleshoot:**
```bash
top                       # find the process using high CPU (press q to quit)
ps -ef | grep yes
uptime                    # load average
```
**Fix:** `kill <PID>` (or `pkill yes`), confirm CPU drops in `top` and the alarm returns to OK.
**Root cause:** Runaway process.
**Prevention:** Alarms, identify the owner of the process, escalate if it is a business application.

---

## Bonus Incident 5 (optional, if RDS is used): Database connection timeout

**Simulate:** Remove the inbound 3306 rule from `db-sg`.
**Troubleshoot:** `mysql -h <endpoint> -u admin -p` times out; check RDS status is Available; check `db-sg` inbound rule and that the source is `web-sg`; test `nc -zv <endpoint> 3306`.
**Fix:** Re-add the rule (3306 from `web-sg`).
**Escalate to the DBA** if the RDS instance itself is not Available.
