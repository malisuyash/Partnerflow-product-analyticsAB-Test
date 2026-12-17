-- 1. Duplicates removed? Should return 0 rows.
SELECT event_id FROM events_deduplicate GROUP BY event_id HAVING COUNT(*) > 1;

-- Checking if we have duplicates: If total_rows is bigger than unique_events, some events are stored more than once.
SELECT count(*) AS total_rows,
	count(Distinct event_id) AS unique_events
FROM partner_events

--Checking duplicates
SELECT event_id, event_name,
COUNT(*) AS Occurances
From partner_events
Group by event_id, event_name
Having Count(*) > 1
-- Finding: We are having 2 duplicates as per event_id as it was planted intentionally in the code.

SELECT *
FROM partner_events
WHERE event_id = 37898;


-- Identifying all test restaurants and their associated events
SELECT pm.partner_id,
    pm.business_name,
    p.event_id,
    p.event_name,
    p.event_ts
from partner_events p
left join partners pm On p.partner_id = pm.partner_id
Where pm.business_name = 'TEST Restaurant'

-- Mario's first click has partner_id = NULL, because he had no account yet. 
-- His later clicks have partner_id = 1. To the database these look like unrelated rows, 
-- even though they're the same restaurant. We can check for particular anonymous_id:

SELECT * FROM events_deduplicate WHERE anonymous_id = 'anon_000004' ORDER BY event_ts;
-- Veryfying:
SELECT event_name, COUNT(*) AS rows, COUNT(partner_id) AS rows_with_partner_id
FROM events_deduplicate GROUP BY event_name;


SELECT *
FROM documents
WHERE partner_id = 9833



--Verifying if the distribution of anonymous ids (a rerstaurant events) represents single variant.
-- Also, we can see for anonymous id there should be one partner_id assigned(If all steps completed):
--Here for [p.anonymous_id = 'anon_005722'] the partner_id is "5722".
SELECT *
FROM experiment_assignments e
Join partner_events p on e.anonymous_id = p.anonymous_id
WHERE p.anonymous_id = 'anon_005722'

SELECT * FROM events_deduplicate WHERE anonymous_id = 'anon_000004' ORDER BY event_ts;

-- There will be 0 partner_id registered for event "registration started". Rest should be similar.
SELECT event_name, 
	COUNT(*) AS total_rows, 
	COUNT(partner_id) AS rows_with_partner_id
FROM events_deduplicate 
GROUP BY event_name;

-- We have internal Test accounts that too 292 in total meanwhile every real restaurant has unique name i.e., id
SELECT business_name, COUNT(*) FROM partners
GROUP BY business_name ORDER BY COUNT(*) DESC LIMIT 25;