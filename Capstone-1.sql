CREATE TABLE Salesman(
Salesman_id int,
S_Name text,
City text,
Commission text
);
INSERT INTO Salesman(Salesman_id,S_Name,City,Commission)
VALUES 
(5001,'James','New York','0.15'),
(5002,'Nail','Paris','0.13'),
(5005,'Pit','London','0.11'),
(5006,'Paul','Rome','0.13'),
(5007,'Lyon','Paris','0.14'),
(5003,'Hen','Saint Jose','0.12');
CREATE TABLE Customer(
Customer_id int,
C_Name text,
City text,
Grade int,
Salesman_id int 
);
INSERT INTO Customer(Customer_id,C_Name,City,Grade,Salesman_id)
VALUES 
(3002,'Nick','New York',100,5001),
(3003,'Jack','Paris',95,5002),
(3004,'Max','Mumbai',80,5003),
(3005,'Emily','Lyon',94,5005),
(3006,'Peter','New York',98,5006),
(3007,'Jessica','Milan',85,5007),
(3008,'Harry','Rome',90,5001),
(3009,'Ronald','Paris',100,5005);
CREATE TABLE Orders(
Order_No int,
Purchase_Amount text,
Order_Date text,
Customer_id int,
Salesman_id int 
);
INSERT INTO Orders(Order_No,Purchase_Amount,Order_Date,Customer_id,Salesman_id)
VALUES 
(7001,'150.5','2012-10-05',3002,5001),
(7002,'165.0','2012-11-16',3003,5002),
(7003,'140.5','2012-11-30',3005,5006),
(7004,'155.5','2012-12-10',3006,5007),
(7005,'170.0','2012-12-27',3007,5003);
SELECT Customer.C_Name,Salesman.S_Name,Salesman.City FROM Customer JOIN Salesman ON Customer.City=Salesman.City;


SELECT Customer.C_Name,Salesman.S_Name FROM Customer JOIN Salesman ON Customer.Salesman_id=Salesman.Salesman_id;


SELECT Orders.Order_No,Customer.C_Name,Orders.Customer_id,Orders.Salesman_id FROM Orders 
JOIN Customer ON Orders.Customer_id=Customer.Customer_id
JOIN Salesman ON Orders.Salesman_id=Salesman.Salesman_id WHERE Customer.City <> Salesman.City;


SELECT Orders.Order_No,Customer.C_Name FROM Orders
Join Customer ON Orders.Customer_id=Customer.Customer_id;


SELECT Customer.C_Name,Customer.Grade FROM Orders 
JOIN Customer ON Orders.Customer_id=Customer.Customer_id
JOIN Salesman ON Orders.Salesman_id=Salesman.Salesman_id WHERE Customer.Grade IS NOT NULL;


SELECT * FROM Customer 
JOIN Orders ON Customer.Customer_id=Orders.Customer_id WHERE Orders.Order_Date='2012-10-05';