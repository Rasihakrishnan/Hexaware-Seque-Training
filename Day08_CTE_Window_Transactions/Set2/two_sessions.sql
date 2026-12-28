-- Open two query windows. Run A, then B within a few seconds.
-- WINDOW A
USE air8;
START TRANSACTION;
SELECT status FROM seats WHERE flight='AI101' AND seat='1D' FOR UPDATE;
DO SLEEP(4);
INSERT INTO bookings(flight,seat,passenger,fare) VALUES('AI101','1D','Window A',4500);
UPDATE seats SET status='BOOKED' WHERE flight='AI101' AND seat='1D';
COMMIT;

-- WINDOW B
USE air8;
CALL book('AI101','1D','Window B',4500);
