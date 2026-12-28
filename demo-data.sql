INSERT INTO airline (ano, aname, no_of_flights) VALUES
(1,'Demo Air',1), (2,'Sample Jet',1);
INSERT INTO flight (fno, tnoseats, ano) VALUES
(101,120,1), (202,150,2);
INSERT INTO flight_schedule (source, destination, ddatetime, adatetime, fno) VALUES
('Pune','Chennai','2027-01-15 09:00:00','2027-01-15 10:45:00',101),
('Chennai','Pune','2027-01-16 18:00:00','2027-01-16 19:45:00',202);
