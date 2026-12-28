USE hospital_db;
INSERT INTO department VALUES
(1,'Cardiology'),
(2,'Orthopaedics');
INSERT INTO doctor VALUES
(1,'Dr. Kumar',1),
(2,'Dr. Devi',2);
INSERT INTO patient VALUES
(1,'Arun','Coimbatore'),
(2,'Priya','Erode'),
(3,'Ravi','Salem');
INSERT INTO visit(visit_id,patient_id,doctor_id,visit_date,diagnosis,prescription) VALUES
(1,1,1,'2026-11-05','BP','Tablet A'),
(2,2,2,'2026-11-18','Sprain','Gel'),
(3,3,1,'2026-12-02','Check-up','None');
INSERT INTO billing VALUES
(1,1,800),
(2,2,600),
(3,3,500);
