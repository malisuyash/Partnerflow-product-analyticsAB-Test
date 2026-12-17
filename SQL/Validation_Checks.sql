-- 1. Confirming if the duplicates are removed. Should return 0.
SELECT event_id from events_deduplicate 
GROUP BY event_id
Having COUNT(event_id) > 1


-- 2. No NULL partner_id left on rows that should have one? Should be 0.
SELECT COUNT(*) FROM events_stitched
WHERE partner_id IS NULL AND event_name <> 'registration_started';


-- select * from events_stitched
-- where anonymous_id ='anon_016271'
								-- Here we can see the difference that the null values are for those who never completed the step.
-- select * from events_deduplicate
-- where anonymous_id ='anon_016271'

-- 3. Starters before and after removing test accounts
SELECT COUNT(DISTINCT anonymous_id) FROM events_stitched
 WHERE event_name = 'registration_started';              -- 20,000
SELECT COUNT(DISTINCT anonymous_id) FROM events_clean
 WHERE event_name = 'registration_started';              -- ~gave 19,708 (20,000 minus ~292 test accounts)
