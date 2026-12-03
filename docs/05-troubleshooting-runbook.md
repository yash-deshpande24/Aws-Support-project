# L1 Troubleshooting Runbook

## Universal flow
1. **Understand:** one user or all users? What error? Since when?
2. **Check:** server reachable, service running, port listening, disk, memory.
3. **Isolate:** logs, network, database, application.
4. **Fix or escalate:** known fix or L2 with complete details.
5. **Document:** ticket, root cause, prevention.

## Quick command table

| Check | Command |
|-------|---------|
| Server reachable | `ping <ip>` |
| Service status | `systemctl status httpd` |
| Restart service | `sudo systemctl restart httpd` |
| Process running | `ps -ef \| grep httpd` |
| Port listening | `ss -ltn \| grep :80` |
| Web response | `curl -I http://localhost` |
| Live logs | `sudo tail -f /var/log/httpd/error_log` |
| Search errors | `grep -i error /var/log/httpd/error_log` |
| Disk space | `df -h` |
| Biggest folders | `sudo du -sh /var/* \| sort -rh \| head` |
| Memory | `free -m` |
| CPU / load | `top`, `uptime` |
| DNS | `nslookup <domain>` |
| Port reachability | `nc -zv <host> <port>` |

## Symptom to cause table

| Symptom | Likely causes | First checks |
|---------|---------------|--------------|
| Site times out from outside | Security group, NACL, instance stopped | EC2 state, SG rules |
| Connection refused | Service down, wrong port | `systemctl status`, `ss -ltn` |
| 403 Forbidden | File permissions, config | `ls -l /var/www/html`, error_log |
| 404 Not Found | Wrong path/URL, missing file | `ls /var/www/html` |
| 500 / 503 | App error, overload, DB issue | error_log, CPU/memory, DB |
| Slow site | High CPU/memory, DB slow, network | `top`, `free -m`, CloudWatch |
| Cannot SSH | SG port 22, wrong key, wrong IP, instance down | SG source IP, key permissions (`chmod 400`) |
| Disk full | Large logs | `df -h`, `du` |

## Escalation checklist
Include in the escalation: ticket ID, priority, impact, exact error, time started, steps already tried, relevant log lines, and what you need from the next level.
