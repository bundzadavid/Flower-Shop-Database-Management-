--2. časť vytvorim sekvenciu ktora mi bude generovat IDčka pre payment zacne od 101 a bude sa generovat po jednom
CREATE SEQUENCE Payment_method_ID_seq
START WITH 101
INCREMENT BY 1
NOCACHE
NOCYCLE;



--1. časť vytvorenie tabulky mesto
CREATE TABLE City(
    City_ID INT PRIMARY KEY,
    City_name VARCHAR(30) UNIQUE,
    Postal_code VARCHAR(10) UNIQUE
);

--1.časť vytvorenie tabulky metoda platby
CREATE TABLE PaymentMethod (
    ID_of_payment_method INT PRIMARY KEY,
    Payment_Name VARCHAR(20) UNIQUE
);
--1. časť vytvorenie tabulky dodavatel
CREATE TABLE Supplier (
    Supplier_ID NUMBER(7) PRIMARY KEY,
    Supplier_Name VARCHAR(20) UNIQUE,
    Supplier_Email VARCHAR(30) UNIQUE,
    Supplier_Phone VARCHAR(20)UNIQUE,
    Supplier_info VARCHAR(50) NOT NULL
);
--1. časť vytvorenie tabulky príležitosti
CREATE TABLE Occasions(
    Occasions_ID  NUMBER(7) PRIMARY KEY,
    Type_of_holiday VARCHAR(20) UNIQUE
 
);
--1.časť vytvorenie tabulky zakaznik
CREATE TABLE Customer(
    Customer_ID NUMBER(7) PRIMARY KEY,
    Name VARCHAR(10) NOT NULL,
    Surname VARCHAR(10) UNIQUE,
    Email VARCHAR(30) UNIQUE,
    Phone_number VARCHAR(20) UNIQUE,
    City_ID INT,
    CONSTRAINT FK_city_id FOREIGN KEY (City_ID) REFERENCES City(City_ID)
);
--1.časť vytvorenie tabulky miesto v sklade
CREATE TABLE Storage_Slot(
    Storage_Slot_ID NUMBER(7) PRIMARY KEY,
    Supplier_ID NUMBER(7) NOT NULL,
    Storage_status INT NOT NULL,
    Date_of_arrival DATE NOT NULL,
    CONSTRAINT FK_supplier_delivery FOREIGN KEY (Supplier_ID) REFERENCES Supplier(Supplier_ID)
);

--1. časť vytvorenie tabulky kvety
CREATE TABLE Flower (
    Flower_ID NUMBER(7) PRIMARY KEY,
    Flower_Name VARCHAR(20) UNIQUE,
    Price INT NOT NULL,
    Flower_color VARCHAR(10) NOT NULL,
    Lasting_time VARCHAR(30) NOT NULL,
    Storage_Slot_ID NUMBER(7),
    Occasions_ID NUMBER(7),
    CONSTRAINT FK_occasions_id FOREIGN KEY (Occasions_ID) REFERENCES Occasions(Occasions_ID),
    CONSTRAINT FK_storage_slot_id FOREIGN KEY (Storage_Slot_ID) REFERENCES Storage_Slot(Storage_Slot_ID)
);
--1. časť vytvorenie tabulky objednávky
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID NUMBER(7),
    ID_of_payment_method NUMBER(7),
    Date_of_order DATE NOT NULL,
    Date_of_delivery DATE NOT NULL,
    CONSTRAINT FK_customer_id FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    CONSTRAINT FK_payment_id FOREIGN KEY (ID_of_payment_method ) REFERENCES PaymentMethod(ID_of_payment_method )
);
--1. čast vytvorenie medzi tabulky k tabulke flower a orders
CREATE TABLE Flowers_Orders(
	Order_ID INT,
    Flower_ID  NUMBER(7),
    Number_of_flowers NUMBER(10),
    PRIMARY KEY (Order_ID, Flower_ID),
    FOREIGN KEY (Flower_ID) REFERENCES Flower (Flower_ID),
    FOREIGN KEY (Order_ID) REFERENCES Orders (Order_ID)
    
);
--2.časť vytvorim trigger ktory bude pirdavat payment IDčka priamo do tabulky payment_method
CREATE  TRIGGER Payment_method_ID_trigger
BEFORE INSERT ON PaymentMethod
FOR EACH ROW
BEGIN
    SELECT Payment_method_ID_seq.NEXTVAL INTO :NEW.ID_of_payment_method FROM DUAL;
END;
/

--2. časť vytvorim trigger ktory bude zlacnovat o 10% vsetky rastliny ktorých hodnota presiahne 20 a prepiše ich v tabulke    
CREATE OR REPLACE TRIGGER Discount_over_20
BEFORE INSERT OR UPDATE ON Flower
FOR EACH ROW
BEGIN
    IF :NEW.Price > 20 THEN
        :NEW.Price := :NEW.Price * (90/100); 
    END IF;
END;
/


    
--1. časť zapišem hodnoty do tabulky city
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (1, 'Bratislava', '811 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (2, 'Košice', '040 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (3, 'Prešov', '080 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (4, 'Žilina', '010 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (5, 'Nitra', '949 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (6, 'Banská Bystrica', '974 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (7, 'Trnava', '917 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (8, 'Trenčín', '911 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (9, 'Martin', '036 01');
INSERT INTO City (City_ID, City_name, Postal_code) VALUES (10, 'Poprad', '058 01');

--1.časť zapišem hodnoty do tabulky metody platby 2. časť automaticke zapisovanie id
INSERT INTO PaymentMethod ( Payment_Name) VALUES ( 'Cash');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Credit Card');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('PayPal');
INSERT INTO PaymentMethod (Payment_Name) VALUES ('Bank Transfer');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Check');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Cryptocurrency');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Mobile Payment');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Gift Card');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Apple Pay');
INSERT INTO PaymentMethod ( Payment_Name) VALUES ('Google Pay');


--1. časť zapisovanie hodnot do tabulky dodavatela
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (1, 'Flower Paradise', 'info@flowerparadise.com', '090123456', 'Premium supplier of tulips');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (2, 'Bloom Blossom', 'contact@bloomblossom.com', '090987654', 'Specializes in seasonal roses');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (3, 'Rose Garden', 'sales@rosegarden.com', '090456789', 'Large scale supplier of orchids');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (4, 'Tropical Flora', 'support@tropicalflora.com', '090321654', 'Imported tropical flowers lily');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (5, 'Lily Land', 'info@lilyland.com', '090789123', 'Supplier of Carnation flower');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (6, 'Sunflower Fields', 'orders@sunflowerfields.com', '090654321', 'Specializes in peony flowers');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (7, 'Petals & Posies', 'enquiries@petalsposies.com', '090159263', 'Local supplier of Calla lily flower');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (8, 'Springtime Blooms', 'info@springtimeblooms.com', '090369258', 'Provider of sunflower');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (9, 'Floral Express', 'sales@floralexpress.com', '090258147', 'Offers same-day delivery Chrysanthemum');
INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Email, Supplier_Phone, Supplier_info) 
VALUES (10, 'Blossom Boutique', 'support@blossomboutique.com', '090147258', 'Daisy supplier');

--1. čast zapisovanie  hodnot do tabulky príležitoisti
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (1, 'Name Day');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (2, 'Valentine');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (3, 'Easter');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (4, 'Mother''s Day');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (5, 'Birthday');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (6, 'Anniversary');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (7, 'Wedding');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (8, 'Graduation');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (9, 'Funeral');
INSERT INTO Occasions (Occasions_ID, Type_of_holiday) 
VALUES (10, 'Thanksgiving');
     
--1. čast zapisovanie hodnot do tabulky zákaznik
INSERT INTO Customer (Customer_ID, Name,Surname,  Email, Phone_number, City_ID) 
VALUES (1, 'John', NULL, 'john.doe@example.com', '0901234567', 1);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (2, 'Alice', 'Smith', 'alice.smith@example.com', '0909876543', 2);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', '0904567891', 3);
INSERT INTO Customer (Customer_ID, Name,Surname, Email, Phone_number, City_ID) 
VALUES (4, 'Emily',NULL,  'emily.brown@example.com', '0903216549', 4);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (5, 'Michael', 'Wilson', 'michael.wilson@example.com', '0907891234', 5);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (6, 'Emma', 'Jones', 'emma.jones@example.com', '0906543218', 6);
INSERT INTO Customer (Customer_ID, Name,Surname , Email, Phone_number, City_ID) 
VALUES (7, 'William',NULL,  'william.davis@example.com', '0901592634', 7);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (8, 'Olivia', 'Martinez', 'olivia.martinez@example.com', '0903692581', 8);
INSERT INTO Customer (Customer_ID, Name, Surname, Email, Phone_number, City_ID) 
VALUES (9, 'James', 'Garcia', 'james.garcia@example.com', '0902581473', 9);
INSERT INTO Customer (Customer_ID, Name,Surname,  Email, Phone_number, City_ID) 
VALUES (10, 'Sophia', NULL, 'sophia.lopez@example.com', '0901472583', 10);

 

--1.časť zapisovanie hodnot do tabulky storage slot 
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (1, 1, 34, TO_DATE('2024-04-01', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (2, 2, 22, TO_DATE('2024-04-02', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (3, 3, 16, TO_DATE('2024-04-03', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (4, 4, 52, TO_DATE('2024-04-04', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (5, 5, 45, TO_DATE('2024-04-05', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (6, 6, 32, TO_DATE('2024-04-06', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (7, 7, 45, TO_DATE('2024-04-07', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (8, 8, 54, TO_DATE('2024-04-08', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (9, 9, 15, TO_DATE('2024-04-09', 'YYYY-MM-DD'));
INSERT INTO Storage_Slot (Storage_Slot_ID, Supplier_ID, Storage_status, Date_of_arrival) 
VALUES (10, 10, 56, TO_DATE('2024-04-10', 'YYYY-MM-DD'));

--1.časť zapisovanie hodnot do tabulky kvety
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (1, 'Tulip', 10, 'Red', '3-5 days', 1, 1);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (2, 'Rose', 15, 'Pink', '4-6 days', 2, 2);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (3, 'Orchid', 20, 'Purple', '6-8 days', 3, 3);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (4, 'Lily', 12, 'White', '7-9 days', 4, 4);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (5, 'Carnation', 8, 'Yellow', '3-5 days', 5, 5);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (6, 'Peony', 18, 'Pink', '6-8 days', 6, 6);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (7, 'Calla Lily', 22, 'White', '7-9 days', 7, 7);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (8, 'Sunflower', 14, 'Yellow', '5-7 days', 8, 8);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (9, 'Chrysanthemum', 10, 'Orange', '4-6 days', 9, 9);
INSERT INTO Flower (Flower_ID, Flower_Name, Price, Flower_color, Lasting_time, Storage_Slot_ID, Occasions_ID) 
VALUES (10, 'Daisy', 9, 'White', '3-5 days', 10, 10);

 
--1.časť zapisovanie hodnot do tabluky objednávky
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1001 , 1, 101, TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-12', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1002, 2, 102, TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-12', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1003, 3, 103, TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-12', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1004, 4, 104, TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-12', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1005, 5, 105, TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-12', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1006, 6, 106, TO_DATE('2024-04-06', 'YYYY-MM-DD'), TO_DATE('2024-04-13', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1007, 7, 107, TO_DATE('2024-04-06', 'YYYY-MM-DD'), TO_DATE('2024-04-13', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1008, 8, 108, TO_DATE('2024-04-06', 'YYYY-MM-DD'), TO_DATE('2024-04-13', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1009, 9, 109, TO_DATE('2024-04-09', 'YYYY-MM-DD'), TO_DATE('2024-04-16', 'YYYY-MM-DD'));
INSERT INTO Orders (Order_ID, Customer_ID, ID_of_payment_method, Date_of_order, Date_of_delivery) 
VALUES (1010, 10, 110, TO_DATE('2024-04-10', 'YYYY-MM-DD'), TO_DATE('2024-04-17', 'YYYY-MM-DD'));


--1.časť zapisovanie hodnot do medzitabulky kvety-objednávky
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1001, 1, 10);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1001, 2, 15);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1001, 3, 12);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1002, 2, 18);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1002, 3, 20);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1002, 5, 7);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1003, 8, 11);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1003, 9, 16);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1004, 4, 9);
INSERT INTO Flowers_Orders (Order_ID, Flower_ID, Number_of_flowers) 
VALUES (1004, 7, 14);


/*2. časť Vytvorim pohlad pre všetky kvety ktroe maju hodnotu pod 10 eur*/
CREATE VIEW Flower_price_0_10 AS SELECT Flower_ID, Flower_Name, Price 
FROM Flower WHERE Price <10;

/*2. časť vytvorim pohlad pre všetky kvety ktroe maju hodnotu od 10 do 20 eur*/
CREATE VIEW Flower_price_10_20 AS SELECT Flower_ID, Flower_Name, Price 
FROM Flower WHERE Price >10 AND Price<20;

/*2. časť vytvorim pohlad ktora spočíta všetky zasoby kvetov v mojom sklade*/
CREATE VIEW Number_of_flowers_in_storage AS SELECT SUM(Storage_status) AS Number_of_flowers_in_storage  
FROM Storage_Slot;

/*2. časť vytvorim pohlad ktory poskytne vsetky doležite udaje pre Customera z 3 tabuliek*/
CREATE VIEW Show_to_Customer AS SELECT Orders.Order_ID, Customer.Name , Customer.Surname, Orders.Date_of_order ,Orders.Date_of_delivery, PaymentMethod.Payment_Name
FROM Orders
INNER JOIN Customer ON Orders.Customer_ID=Customer.Customer_ID
INNER JOIN PaymentMethod ON Orders.ID_of_payment_method = PaymentMethod.ID_of_payment_method;

/*2. časť Vytvorim pohlad ktory ukaže pre každu kvetinu sviatok pre ktory je najlepšie kupit danu kvetinu*/
CREATE VIEW Flower_for_occasions AS SELECT Flower.Flower_ID,Flower.Flower_Name,Occasions.Type_of_holiday
From Flower
INNER JOIN Occasions ON Flower.Flower_ID = Occasions.Occasions_ID;

/*2. časť vytvorim pohlad ktory vypíše adresu zakaznika*/
CREATE VIEW Customer_Adress AS SELECT Customer.Name,Customer.Surname, City.City_name,City.Postal_code
FROM Customer
FULL OUTER JOIN City ON Customer.City_ID=City.City_ID
ORDER BY Customer.Name;

/*2. časť vytvorím pohlad pre počet urobenych objednavok*/
CREATE VIEW Number_of_orders AS SELECT COUNT(Order_ID) 
AS Number_of_orders FROM Orders;

--2. časť vytvorim pohlad ktorý bude ukazovat vsetky telefonne čisla odkazane na email  
CREATE VIEW phone_numbers AS
SELECT Phone_number,Email FROM Customer
UNION
SELECT Supplier_phone,Supplier_Email FROM Supplier
ORDER BY Email;
--2.časť vytvorim pohlad ktorý vsetky príchody supplierov 
CREATE VIEW Flower_Supplier_Delivery AS
SELECT Supplier.Supplier_ID, Supplier.Supplier_Name, 
    (SELECT  Date_of_arrival
     FROM Storage_Slot 
     WHERE Supplier_ID = Supplier.Supplier_ID) AS Date_of_arrival
FROM Supplier;


--1. časť vypis všetkych tabuliek 
SELECT * FROM Flowers_Orders;
SELECT * FROM Orders;   
SELECT * FROM Flower;  
SELECT * FROM Storage_Slot; 
SELECT * FROM Customer;  
SELECT * FROM Occasions;
SELECT * FROM Supplier;
SELECT * FROM PaymentMethod;
SELECT * FROM City;
--2.časť vypis vsetkych pohladov
SELECT * FROM Flower_for_occasions;
SELECT * FROM Show_to_Customer;
SELECT * FROM Flower_price_0_10;
SELECT * FROM Flower_price_10_20;
SELECT * FROM Customer_Adress;
SELECT * FROM Number_of_flowers_in_storage;
SELECT* FROM Number_of_orders;
SELECT* FROM phone_numbers;
SELECT * FROM Flower_Supplier_Delivery;
