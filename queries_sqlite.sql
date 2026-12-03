-- Practice queries (SQLite)
-- Run schema first, then run these one by one and read the output.

-- 1. All open tickets (WHERE)
SELECT ticket_id, title, priority FROM tickets WHERE status = 'Open';

-- 2. All P1 tickets, newest first (WHERE + ORDER BY)
SELECT ticket_id, title, status FROM tickets WHERE priority = 'P1' ORDER BY created_at DESC;

-- 3. Tickets not resolved or closed (IN / NOT IN)
SELECT ticket_id, title, status FROM tickets WHERE status NOT IN ('Resolved','Closed') ORDER BY priority;

-- 4. Ticket count by priority (GROUP BY)
SELECT priority, COUNT(*) AS total FROM tickets GROUP BY priority ORDER BY priority;

-- 5. Ticket count by status (GROUP BY)
SELECT status, COUNT(*) AS total FROM tickets GROUP BY status ORDER BY total DESC;

-- 6. Statuses that have more than 2 tickets (HAVING)
SELECT status, COUNT(*) AS total FROM tickets GROUP BY status HAVING COUNT(*) > 2;

-- 7. Tickets with engineer name (INNER JOIN)
SELECT t.ticket_id, t.title, e.name AS engineer, e.support_level
FROM tickets t
INNER JOIN engineers e ON t.assigned_to = e.engineer_id
ORDER BY t.ticket_id;

-- 8. All tickets, including unassigned ones (LEFT JOIN)
SELECT t.ticket_id, t.title, e.name AS engineer
FROM tickets t
LEFT JOIN engineers e ON t.assigned_to = e.engineer_id
ORDER BY t.ticket_id;

-- 9. Unassigned tickets (IS NULL)
SELECT ticket_id, title, priority FROM tickets WHERE assigned_to IS NULL;

-- 10. Tickets handled per engineer, including engineers with zero (LEFT JOIN + GROUP BY)
SELECT e.name, e.support_level, COUNT(t.ticket_id) AS tickets
FROM engineers e
LEFT JOIN tickets t ON e.engineer_id = t.assigned_to
GROUP BY e.engineer_id, e.name, e.support_level
ORDER BY tickets DESC, e.name;

-- 11. Engineers with more than 2 tickets (JOIN + GROUP BY + HAVING)
SELECT e.name, COUNT(*) AS tickets
FROM tickets t
INNER JOIN engineers e ON t.assigned_to = e.engineer_id
GROUP BY e.engineer_id, e.name
HAVING COUNT(*) > 2;

-- 12. Open P1/P2 tickets that need attention first
SELECT ticket_id, title, priority, status FROM tickets WHERE priority IN ('P1','P2') AND status IN ('Open','In Progress') ORDER BY priority, created_at;

-- 13. Average resolution time in minutes (SQLite)
SELECT ROUND(AVG((julianday(resolved_at) - julianday(created_at)) * 24 * 60), 1) AS avg_resolution_minutes
FROM tickets WHERE resolved_at IS NOT NULL;

-- 14. Update a ticket (always use WHERE)
UPDATE tickets SET status = 'In Progress', assigned_to = 2 WHERE ticket_id = 106;
SELECT ticket_id, status, assigned_to FROM tickets WHERE ticket_id = 106;

