USE air8;
-- Task 3: RANK leaves a gap after a tie, DENSE_RANK does not
SELECT flight,passenger,fare, RANK() OVER (PARTITION BY flight ORDER BY fare DESC) AS rnk, DENSE_RANK() OVER (PARTITION BY flight ORDER BY fare DESC) AS dense_rnk FROM bookings;
-- Task 4: CTE with running total
WITH r AS (SELECT id,flight,passenger,fare FROM bookings)
SELECT flight,passenger,fare, RANK() OVER (PARTITION BY flight ORDER BY fare DESC) AS rnk, SUM(fare) OVER (PARTITION BY flight ORDER BY id) AS running_total FROM r;
-- Task 5: above the flight average
SELECT flight,passenger,fare FROM bookings b WHERE fare>(SELECT AVG(fare) FROM bookings x WHERE x.flight=b.flight);
