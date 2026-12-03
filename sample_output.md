# Sample Output (from SQLite)

These results were produced by running `schema_sqlite.sql` and `queries_sqlite.sql`.

## 1. All open tickets (WHERE)

```sql
SELECT ticket_id, title, priority FROM tickets WHERE status = 'Open';
```

| ticket_id | title | priority |
|---|---|---|
| 106 | 500 Internal Server Error | P2 |
| 107 | Cannot SSH to server | P3 |
| 109 | Email alert not received | P3 |

_3 row(s)_

## 2. All P1 tickets, newest first (WHERE + ORDER BY)

```sql
SELECT ticket_id, title, status FROM tickets WHERE priority = 'P1' ORDER BY created_at DESC;
```

| ticket_id | title | status |
|---|---|---|
| 110 | Service stopped after server reboot | Resolved |
| 104 | Database connection timeout | In Progress |
| 101 | Website not opening | Resolved |

_3 row(s)_

## 3. Tickets not resolved or closed (IN / NOT IN)

```sql
SELECT ticket_id, title, status FROM tickets WHERE status NOT IN ('Resolved','Closed') ORDER BY priority;
```

| ticket_id | title | status |
|---|---|---|
| 104 | Database connection timeout | In Progress |
| 106 | 500 Internal Server Error | Open |
| 111 | High CPU usage on web server | In Progress |
| 107 | Cannot SSH to server | Open |
| 109 | Email alert not received | Open |

_5 row(s)_

## 4. Ticket count by priority (GROUP BY)

```sql
SELECT priority, COUNT(*) AS total FROM tickets GROUP BY priority ORDER BY priority;
```

| priority | total |
|---|---|
| P1 | 3 |
| P2 | 4 |
| P3 | 3 |
| P4 | 2 |

_4 row(s)_

## 5. Ticket count by status (GROUP BY)

```sql
SELECT status, COUNT(*) AS total FROM tickets GROUP BY status ORDER BY total DESC;
```

| status | total |
|---|---|
| Resolved | 5 |
| Open | 3 |
| In Progress | 2 |
| Closed | 2 |

_4 row(s)_

## 6. Statuses that have more than 2 tickets (HAVING)

```sql
SELECT status, COUNT(*) AS total FROM tickets GROUP BY status HAVING COUNT(*) > 2;
```

| status | total |
|---|---|
| Open | 3 |
| Resolved | 5 |

_2 row(s)_

## 7. Tickets with engineer name (INNER JOIN)

```sql
SELECT t.ticket_id, t.title, e.name AS engineer, e.support_level
FROM tickets t
INNER JOIN engineers e ON t.assigned_to = e.engineer_id
ORDER BY t.ticket_id;
```

| ticket_id | title | engineer | support_level |
|---|---|---|---|
| 101 | Website not opening | Amit | L1 |
| 102 | Slow response on login page | Neha | L1 |
| 103 | Disk usage above 90% | Amit | L1 |
| 104 | Database connection timeout | Rahul | L2 |
| 105 | Password reset request | Neha | L1 |
| 107 | Cannot SSH to server | Amit | L1 |
| 108 | Application login failing for one user | Karan | L1 |
| 110 | Service stopped after server reboot | Rahul | L2 |
| 111 | High CPU usage on web server | Neha | L1 |
| 112 | Request for new user account | Karan | L1 |

_10 row(s)_

## 8. All tickets, including unassigned ones (LEFT JOIN)

```sql
SELECT t.ticket_id, t.title, e.name AS engineer
FROM tickets t
LEFT JOIN engineers e ON t.assigned_to = e.engineer_id
ORDER BY t.ticket_id;
```

| ticket_id | title | engineer |
|---|---|---|
| 101 | Website not opening | Amit |
| 102 | Slow response on login page | Neha |
| 103 | Disk usage above 90% | Amit |
| 104 | Database connection timeout | Rahul |
| 105 | Password reset request | Neha |
| 106 | 500 Internal Server Error | NULL |
| 107 | Cannot SSH to server | Amit |
| 108 | Application login failing for one user | Karan |
| 109 | Email alert not received | NULL |
| 110 | Service stopped after server reboot | Rahul |
| 111 | High CPU usage on web server | Neha |
| 112 | Request for new user account | Karan |

_12 row(s)_

## 9. Unassigned tickets (IS NULL)

```sql
SELECT ticket_id, title, priority FROM tickets WHERE assigned_to IS NULL;
```

| ticket_id | title | priority |
|---|---|---|
| 106 | 500 Internal Server Error | P2 |
| 109 | Email alert not received | P3 |

_2 row(s)_

## 10. Tickets handled per engineer, including engineers with zero (LEFT JOIN + GROUP BY)

```sql
SELECT e.name, e.support_level, COUNT(t.ticket_id) AS tickets
FROM engineers e
LEFT JOIN tickets t ON e.engineer_id = t.assigned_to
GROUP BY e.engineer_id, e.name, e.support_level
ORDER BY tickets DESC, e.name;
```

| name | support_level | tickets |
|---|---|---|
| Amit | L1 | 3 |
| Neha | L1 | 3 |
| Karan | L1 | 2 |
| Rahul | L2 | 2 |
| Sneha | L3 | 0 |

_5 row(s)_

## 11. Engineers with more than 2 tickets (JOIN + GROUP BY + HAVING)

```sql
SELECT e.name, COUNT(*) AS tickets
FROM tickets t
INNER JOIN engineers e ON t.assigned_to = e.engineer_id
GROUP BY e.engineer_id, e.name
HAVING COUNT(*) > 2;
```

| name | tickets |
|---|---|
| Amit | 3 |
| Neha | 3 |

_2 row(s)_

## 12. Open P1/P2 tickets that need attention first

```sql
SELECT ticket_id, title, priority, status FROM tickets WHERE priority IN ('P1','P2') AND status IN ('Open','In Progress') ORDER BY priority, created_at;
```

| ticket_id | title | priority | status |
|---|---|---|---|
| 104 | Database connection timeout | P1 | In Progress |
| 106 | 500 Internal Server Error | P2 | Open |
| 111 | High CPU usage on web server | P2 | In Progress |

_3 row(s)_

## 13. Average resolution time in minutes (SQLite)

```sql
SELECT ROUND(AVG((julianday(resolved_at) - julianday(created_at)) * 24 * 60), 1) AS avg_resolution_minutes
FROM tickets WHERE resolved_at IS NOT NULL;
```

| avg_resolution_minutes |
|---|
| 54.3 |

_1 row(s)_

## 14. Update a ticket (always use WHERE)

```sql
UPDATE tickets SET status = 'In Progress', assigned_to = 2 WHERE ticket_id = 106;
SELECT ticket_id, status, assigned_to FROM tickets WHERE ticket_id = 106;
```

| ticket_id | status | assigned_to |
|---|---|---|
| 106 | In Progress | 2 |

_1 row(s)_

