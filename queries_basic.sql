
SELECT flight_id, flight_no, scheduled_departure, actual_departure, status
FROM flights
WHERE actual_departure >= now() - interval '1 day'
ORDER BY actual_departure DESC;

SELECT flight_id, flight_no, scheduled_departure, status
FROM flights
WHERE scheduled_departure::date = DATE '2024-01-15'
ORDER BY scheduled_departure ASC;

SELECT flight_id, flight_no, departure_airport, scheduled_departure
FROM flights
WHERE status = 'Cancelled'
  AND scheduled_departure BETWEEN now() - interval '30 days' AND now()
ORDER BY departure_airport, scheduled_departure;

SELECT status, COUNT(*) AS flights_count
FROM flights
GROUP BY status
ORDER BY flights_count DESC;

SELECT tf.flight_id,
       COUNT(*)              AS tickets_sold,
       SUM(tf.amount)        AS total_revenue,
       AVG(tf.amount)        AS avg_ticket_price
FROM ticket_flights tf
GROUP BY tf.flight_id
HAVING SUM(tf.amount) > 0
ORDER BY total_revenue DESC;

SELECT departure_airport,
       COUNT(*)                                              AS flights_cnt,
       AVG(actual_departure - scheduled_departure)           AS avg_delay
FROM flights
WHERE actual_departure IS NOT NULL
GROUP BY departure_airport
ORDER BY avg_delay DESC;

SELECT t.ticket_no, tf.flight_id, f.flight_no, tf.amount
FROM tickets t
INNER JOIN ticket_flights tf ON tf.ticket_no = t.ticket_no
INNER JOIN flights f         ON f.flight_id  = tf.flight_id
ORDER BY t.ticket_no
LIMIT 20;

SELECT f.flight_id, f.flight_no, COUNT(tf.ticket_no) AS tickets_sold
FROM flights f
LEFT JOIN ticket_flights tf ON tf.flight_id = f.flight_id
GROUP BY f.flight_id, f.flight_no
ORDER BY tickets_sold ASC;

SELECT a.airport_code, a.city, f.flight_id
FROM flights f
RIGHT JOIN airports a ON a.airport_code = f.departure_airport
ORDER BY a.city;

SELECT f.flight_id,
       dep.city AS departure_city,
       arr.city AS arrival_city
FROM flights f
FULL OUTER JOIN airports dep ON dep.airport_code = f.departure_airport
FULL OUTER JOIN airports arr ON arr.airport_code = f.arrival_airport
ORDER BY f.flight_id;

SELECT f1.flight_no AS flight_a, f2.flight_no AS flight_b, f1.departure_airport
FROM flights f1
JOIN flights f2
  ON f1.departure_airport = f2.departure_airport
 AND f1.flight_id < f2.flight_id
ORDER BY f1.departure_airport, f1.flight_no;