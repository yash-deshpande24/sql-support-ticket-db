-- MySQL version
DROP DATABASE IF EXISTS support_db;
CREATE DATABASE support_db;
USE support_db;

CREATE TABLE engineers (
  engineer_id   INT PRIMARY KEY,
  name          VARCHAR(50) NOT NULL,
  support_level VARCHAR(5)  NOT NULL      -- L1, L2, L3
);

CREATE TABLE tickets (
  ticket_id    INT PRIMARY KEY,
  title        VARCHAR(120) NOT NULL,
  priority     VARCHAR(5)   NOT NULL,     -- P1, P2, P3, P4
  status       VARCHAR(20)  NOT NULL,     -- Open, In Progress, Resolved, Closed
  assigned_to  INT,                   -- NULL = not assigned yet
  created_at   DATETIME     NOT NULL,
  resolved_at  DATETIME,
  FOREIGN KEY (assigned_to) REFERENCES engineers(engineer_id)
);

INSERT INTO engineers (engineer_id, name, support_level) VALUES
(1,'Amit','L1'),
(2,'Neha','L1'),
(3,'Rahul','L2'),
(4,'Sneha','L3'),
(5,'Karan','L1');

INSERT INTO tickets (ticket_id, title, priority, status, assigned_to, created_at, resolved_at) VALUES
(101,'Website not opening','P1','Resolved',1,'2026-01-05 09:10:00','2026-01-05 09:55:00'),
(102,'Slow response on login page','P2','Resolved',2,'2026-01-05 11:00:00','2026-01-05 14:00:00'),
(103,'Disk usage above 90%','P2','Resolved',1,'2026-01-06 10:30:00','2026-01-06 11:15:00'),
(104,'Database connection timeout','P1','In Progress',3,'2026-01-07 08:45:00',NULL),
(105,'Password reset request','P4','Closed',2,'2026-01-07 12:00:00','2026-01-07 12:10:00'),
(106,'500 Internal Server Error','P2','Open',NULL,'2026-01-08 09:00:00',NULL),
(107,'Cannot SSH to server','P3','Open',1,'2026-01-08 10:20:00',NULL),
(108,'Application login failing for one user','P3','Resolved',5,'2026-01-09 09:30:00','2026-01-09 10:10:00'),
(109,'Email alert not received','P3','Open',NULL,'2026-01-09 11:45:00',NULL),
(110,'Service stopped after server reboot','P1','Resolved',3,'2026-01-10 07:50:00','2026-01-10 08:20:00'),
(111,'High CPU usage on web server','P2','In Progress',2,'2026-01-10 13:15:00',NULL),
(112,'Request for new user account','P4','Closed',5,'2026-01-11 10:00:00','2026-01-11 10:30:00');
