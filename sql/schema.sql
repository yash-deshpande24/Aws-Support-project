-- Sample support database (MySQL / RDS)
CREATE DATABASE IF NOT EXISTS support_db;
USE support_db;

CREATE TABLE engineers (
  engineer_id   INT PRIMARY KEY,
  name          VARCHAR(50) NOT NULL,
  support_level VARCHAR(5) NOT NULL   -- L1, L2, L3
);

CREATE TABLE tickets (
  ticket_id    INT PRIMARY KEY,
  title        VARCHAR(120) NOT NULL,
  priority     VARCHAR(5) NOT NULL,    -- P1, P2, P3, P4
  status       VARCHAR(20) NOT NULL,   -- Open, In Progress, Resolved, Closed
  assigned_to  INT,
  created_at   DATETIME NOT NULL,
  resolved_at  DATETIME,
  FOREIGN KEY (assigned_to) REFERENCES engineers(engineer_id)
);

INSERT INTO engineers VALUES (1,'Amit','L1'),(2,'Neha','L1'),(3,'Rahul','L2'),(4,'Sneha','L3');

INSERT INTO tickets VALUES
(101,'Website not opening','P1','Resolved',1,'2026-01-05 09:10:00','2026-01-05 09:55:00'),
(102,'Slow response on login page','P2','Resolved',2,'2026-01-05 11:00:00','2026-01-05 14:00:00'),
(103,'Disk usage above 90%','P2','Resolved',1,'2026-01-06 10:30:00','2026-01-06 11:15:00'),
(104,'Database connection timeout','P1','In Progress',3,'2026-01-07 08:45:00',NULL),
(105,'Password reset request','P4','Closed',2,'2026-01-07 12:00:00','2026-01-07 12:10:00'),
(106,'500 Internal Server Error','P2','Open',NULL,'2026-01-08 09:00:00',NULL),
(107,'Cannot SSH to server','P3','Open',1,'2026-01-08 10:20:00',NULL);
