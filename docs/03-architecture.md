# Architecture

```
                 Internet
                    |
             (HTTP 80 / SSH 22)
                    |
          +---------------------+
          |   Security Group    |   web-sg: 22 from My IP, 80 from anywhere
          +---------------------+
                    |
          +---------------------+          +---------------------+
          |  EC2 (Amazon Linux) |--------->|  RDS MySQL (opt.)   |
          |  Apache web server  |  3306    |  db-sg: 3306 from   |
          |  health_check.sh    |          |  web-sg only        |
          +---------------------+          +---------------------+
              |            |
   metrics/logs|            | daily backup (IAM role)
              v            v
        +------------+  +-----------+
        | CloudWatch |  |    S3     |
        | Dashboard  |  | log backup|
        | Alarms     |  +-----------+
        +------------+
              |
              v
        +-----------+
        |    SNS    |---> Email alert to support engineer
        +-----------+
```

## Request flow
1. User opens the public IP in the browser.
2. The request passes the Security Group (port 80 allowed).
3. Apache on EC2 serves the page (and talks to RDS if used).
4. CloudWatch collects metrics; if a threshold is crossed, SNS emails the engineer.
5. Logs are compressed and uploaded to S3 daily.
