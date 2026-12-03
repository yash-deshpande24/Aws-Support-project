-- Practice queries for the support database

-- 1. All open tickets
SELECT * FROM tickets WHERE status = 'Open';

-- 2. All P1 tickets, newest first
SELECT ticket_id, title, status FROM tickets
WHERE priority = 'P1' ORDER BY created_at DESC;

-- 3. Ticket count per priority
SELECT priority, COUNT(*) AS total FROM tickets GROUP BY priority;

-- 4. Ticket count per status, only those with more than 1 ticket
SELECT status, COUNT(*) AS total FROM tickets
GROUP BY status HAVING COUNT(*) > 1;

-- 5. Tickets with the engineer name (INNER JOIN)
SELECT t.ticket_id, t.title, e.name AS engineer
FROM tickets t INNER JOIN engineers e ON t.assigned_to = e.engineer_id;

-- 6. All tickets including unassigned ones (LEFT JOIN)
SELECT t.ticket_id, t.title, e.name AS engineer
FROM tickets t LEFT JOIN engineers e ON t.assigned_to = e.engineer_id;

-- 7. Unassigned tickets
SELECT * FROM tickets WHERE assigned_to IS NULL;

-- 8. Average resolution time in minutes (MySQL)
SELECT AVG(TIMESTAMPDIFF(MINUTE, created_at, resolved_at)) AS avg_minutes
FROM tickets WHERE resolved_at IS NOT NULL;

-- 9. Tickets per engineer
SELECT e.name, COUNT(t.ticket_id) AS tickets
FROM engineers e LEFT JOIN tickets t ON e.engineer_id = t.assigned_to
GROUP BY e.name;

-- 10. Update a ticket (always use WHERE)
UPDATE tickets SET status = 'Resolved', resolved_at = NOW() WHERE ticket_id = 104;
