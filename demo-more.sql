INSERT INTO flight_schedule (source,destination,ddatetime,adatetime,fno) VALUES
('Pune','Delhi','2027-01-20 07:00:00','2027-01-20 09:10:00',101),
('Mumbai','Bengaluru','2027-01-22 14:00:00','2027-01-22 15:45:00',202);
INSERT INTO flight_availabality (seatsofeco,seatsofbsn,seatsoffrt,seq_no)
SELECT 90,20,10,seq_no FROM flight_schedule WHERE seq_no NOT IN (SELECT seq_no FROM flight_availabality);
INSERT INTO seat_cost (price,date,class_id,seq_no,classname)
SELECT CASE c.cname WHEN 'Economy' THEN 4500 WHEN 'Business' THEN 9500 ELSE 15500 END,
DATE(s.ddatetime),c.class_id,s.seq_no,c.cname FROM flight_schedule s JOIN class c ON c.fno=s.fno
WHERE s.seq_no NOT IN (SELECT seq_no FROM seat_cost);
