USE logistics_db;
-- Q1 shipments delayed more than 2 days, with carrier
SELECT s.ship_id, c.carrier_name, DATEDIFF(s.delivered,s.due_date) AS days_late FROM shipments s INNER JOIN carriers c ON c.carrier_id=s.carrier_id WHERE DATEDIFF(s.delivered,s.due_date)>2;
-- Q2 hubs with no outbound shipments
SELECT h.hub_name FROM hubs h LEFT JOIN shipments s ON s.from_hub=h.hub_id WHERE s.ship_id IS NULL;
-- Q3 employees with supervisors
SELECT e.emp_name, IFNULL(m.emp_name,'No supervisor') AS supervisor FROM employees e LEFT JOIN employees m ON m.emp_id=e.supervisor_id;
-- Q4 shipments with customer and carrier names
SELECT s.ship_id, cu.cust_name, c.carrier_name FROM shipments s JOIN customers cu ON cu.cust_id=s.cust_id JOIN carriers c ON c.carrier_id=s.carrier_id;
-- Q5 customers with no shipments
SELECT cu.cust_name FROM customers cu LEFT JOIN shipments s ON s.cust_id=cu.cust_id WHERE s.ship_id IS NULL;
-- Q6 all carriers with shipment count
SELECT c.carrier_name, COUNT(s.ship_id) AS total FROM shipments s RIGHT JOIN carriers c ON c.carrier_id=s.carrier_id GROUP BY c.carrier_id, c.carrier_name;
-- Q7 route names
SELECT s.ship_id, a.hub_name AS from_hub, b.hub_name AS to_hub FROM shipments s JOIN hubs a ON a.hub_id=s.from_hub JOIN hubs b ON b.hub_id=s.to_hub;
-- Q8 shipments without any event
SELECT s.ship_id FROM shipments s LEFT JOIN events e ON e.ship_id=s.ship_id WHERE e.event_id IS NULL;
-- Q9 total cost per origin hub
SELECT h.hub_name, SUM(s.cost) AS total_cost FROM hubs h JOIN shipments s ON s.from_hub=h.hub_id GROUP BY h.hub_id, h.hub_name;
-- Q10 pairs of employees in the same hub
SELECT a.emp_name, b.emp_name AS colleague FROM employees a JOIN employees b ON a.hub_id=b.hub_id AND a.emp_id<b.emp_id;
-- T2a customers who shipped to every hub (EXISTS)
SELECT cu.cust_name FROM customers cu WHERE NOT EXISTS (SELECT 1 FROM hubs h WHERE NOT EXISTS (SELECT 1 FROM shipments s WHERE s.cust_id=cu.cust_id AND s.to_hub=h.hub_id));
-- T2b carriers with average delay above overall average
SELECT carrier_id, AVG(DATEDIFF(delivered,due_date)) AS avg_delay FROM shipments WHERE delivered IS NOT NULL GROUP BY carrier_id HAVING avg_delay > (SELECT AVG(DATEDIFF(delivered,due_date)) FROM shipments);
-- T2c IN
SELECT cust_name FROM customers WHERE cust_id IN (SELECT cust_id FROM shipments WHERE cost>300);
-- T2d ANY
SELECT ship_id, cost FROM shipments WHERE cost > ANY (SELECT cost FROM shipments WHERE carrier_id=2);
-- T2e ALL
SELECT ship_id, cost FROM shipments WHERE cost >= ALL (SELECT cost FROM shipments);
-- T3a T2c as a join
SELECT DISTINCT cu.cust_name FROM customers cu JOIN shipments s ON s.cust_id=cu.cust_id WHERE s.cost>300;
-- T3b T2d as a join
SELECT DISTINCT a.ship_id, a.cost FROM shipments a JOIN shipments b ON b.carrier_id=2 AND a.cost>b.cost;
-- T4 second highest cost per hub
SELECT from_hub, MAX(cost) AS second_cost FROM shipments s WHERE cost < (SELECT MAX(cost) FROM shipments x WHERE x.from_hub=s.from_hub) GROUP BY from_hub;
