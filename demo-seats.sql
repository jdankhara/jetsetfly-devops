INSERT INTO class (cname,noofseats,fno) VALUES
('Economy',90,101),('Business',20,101),('First',10,101),
('Economy',110,202),('Business',30,202),('First',10,202);
INSERT INTO flight_availabality (seatsofeco,seatsofbsn,seatsoffrt,seq_no)
SELECT IF(fno=101,90,110), IF(fno=101,20,30), 10, seq_no FROM flight_schedule;
INSERT INTO seat_cost (price,date,class_id,seq_no,classname)
SELECT CASE c.cname WHEN 'Economy' THEN 4000 WHEN 'Business' THEN 9000 ELSE 15000 END,
DATE(s.ddatetime), c.class_id, s.seq_no, c.cname
FROM flight_schedule s JOIN class c ON c.fno=s.fno;
