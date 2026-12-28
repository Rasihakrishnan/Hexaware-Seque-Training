USE hosp10;
INSERT INTO admissions VALUES(1,1,'Arun');
INSERT INTO admissions VALUES(2,1,'Priya'),(3,1,'Ravi'); -- third patient is over capacity
SELECT * FROM admissions; SELECT * FROM wards;
UPDATE admissions SET patient='Arun K' WHERE adm_id=1;
DELETE FROM admissions WHERE adm_id=1;
SELECT * FROM admission_audit;
