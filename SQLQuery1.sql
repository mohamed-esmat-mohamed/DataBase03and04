Create DataBase Ass3


--Hotel Reservation Management System


Create Table Payments(
PaymentsId int primary key,
Method Varchar(50),
[Date] Date,
Amount decimal(10,2),
ConfirmationNumber varchar(20)
)

Create Table Reservations(
ReservationId int primary key,
BookingDate Date,
CheckInDate Date ,
CheckOutDate Date,
ReservationStatus varchar(20),
TotlaPrice decimal(10,2),
[NumbarOAdults] int ,
NumberOfChildren int
)

Create Table Guests(
GuestId int primary key,
FullNmae varchar(50)not null,
Nationality varchar(20),
PassportNumber varchar(20),
DateOfBrith Date
)
Create Table Reservations_Payments(
ReservationId int references Reservations(ReservationId),
PaymentId int references Payments(PaymentsId),
primary key(ReservationId,PaymentId)
)
Create Table Guestes_Contact_Details(
GuestId int references Guests(GuestId),
Detail varchar(5)not null,
primary key(GuestId,Detail)
)
Create Table Reservations_Guest(
ReservationId int references Reservations(ReservationId),
GuestId int references Guests(GuestId),
primary key(ReservationId,GuestId)
)
Create Table Hotels(
HotelId int primary key,
Name varchar(50)not null,
Address varchar(200)not null,
City varchar(20)not null,
StarRating decimal(10,2),
ContactNumber varchar(15)
)
Create Table Staff(
StaffId int primary key,
FullName varchar(50)not null,
Position varchar(20),
Salary decimal(10,2),
HotelId int references Hotels(HotelId)
)

Create Table Servics(
ServicId int primary key identity,
ServicName varchar(50)not Null,
Charge decimal(10,2),
RequestDate Date,
StaffId int references Staff(StaffId)
)
Create Table Rooms(
RoomNumber int primary key,
RoomType varchar(20)not null,
Capacity decimal(10,2),
DaliyRate decimal(10,2),
Availability varchar(20),
HotelId int references Hotels(HotelId)
)
Create Table Amenities(
RoomNumber int references Rooms(RoomNumber),
Amenity varchar(20),
primary key (RoomNumber,Amenity)
)

Create Table ReservationService(
ReservationId int references Reservations(ReservationId),
ServicId int references Servics(ServicId),
primary key(ReservationId,ServicId)
)

Create Table Reservations_Rooms(
ReservationId int references Reservations(ReservationId),
GuestId int references Guests(GuestId),
primary key (ReservationId,GuestId)
)

ALTER TABLE Hotels
ADD ManageId INT;

ALTER TABLE Hotels
ADD CONSTRAINT FK_ManageId
FOREIGN KEY (ManageId)
REFERENCES Staff(StaffId),

CONSTRAINT UQ_ManageId
UNIQUE (ManageId);


--Ass 4

-- 1-InsertGuest
INSERT INTO Guests
(GuestId, FullNmae, Nationality, PassportNumber, DateOfBrith)
VALUES
(1, 'Mohamed Esmat', 'Egyptian', 'A123456', '2003-05-15');


-- 2-Insert multiple
INSERT INTO Guests
(GuestId, FullNmae, Nationality, PassportNumber, DateOfBrith)
VALUES
(2, 'Ahmed Ali', 'Egyptian', 'B123456', '2000-03-10'),
(3, 'Omar Hassan', 'Saudi', 'C123456', '1998-07-20'),
(4, 'John Smith', 'American', 'D123456', '1995-11-25');


-- 2-- Updata
-- 1-Increase DailyRate by 15% for all suites

UPDATE Rooms
SET DaliyRate = DaliyRate * 1.15
WHERE RoomType = 'Suite';


-- 2-ReservationStatus

UPDATE Reservations
SET ReservationStatus =
    CASE
        WHEN CheckOutDate < GETDATE() THEN 'Completed'
        WHEN CheckInDate > GETDATE() THEN 'Upcoming'
        ELSE 'Active'
    END;




--SELECT * FROM Guests;

--SELECT * FROM Rooms;

--SELECT * FROM Reservations;





--Online Retail Store Management System

-- 1) Suppliers
CREATE TABLE Suppliers(
    SupplierId int primary key,
    Name varchar(50) not null,
    Country varchar(30),
    Email varchar(100),
    Address varchar(200),
    ContactNumber varchar(15)
)

-- 2) Categories
CREATE TABLE Categories(
    CategoryId int primary key,
    Name varchar(50) not null,
    Description varchar(200),
    MainCategory int references Categories(CategoryId)
)

-- 3) Customers
CREATE TABLE Customers(
    CustomerId int primary key,
    FullName varchar(50) not null,
    PhoneNumber varchar(15),
    Email varchar(100),
    ShippingAddress varchar(200),
    RegistrationDate Date
)

-- 4) Products
CREATE TABLE Products(
    ProductId int primary key,
    StockQuantity int,
    Name varchar(50) not null,
    AddedDate Date,
    Description varchar(500),
    UnitPrice decimal(10,2),
    CategoryId int references Categories(CategoryId)
)

-- 5) Products_Suppliers
CREATE TABLE Products_Suppliers(
    SupplierId int references Suppliers(SupplierId),
    ProductId int references Products(ProductId),
    primary key(SupplierId,ProductId)
)

-- 6) Orders
CREATE TABLE Orders(
    OrderId int primary key,
    Status varchar(20),
    TotalAmount decimal(10,2),
    OrderDate Date,
    CustomerId int references Customers(CustomerId)
)

-- 7) OrderItems
CREATE TABLE OrderItems(
    OrderItemId int primary key,
    Quantity int,
    UnitPrice decimal(10,2),
    ProductId int references Products(ProductId),
    OrderId int references Orders(OrderId)
)

-- 8) Payments
CREATE TABLE Payment(
    PaymentId int primary key,
    PaymentDate Date,
    Amount decimal(10,2),
    Status varchar(20),
    Method varchar(30)
)

-- 9) Orders_Payments
CREATE TABLE Orders_Payment(
    OrderId int references Orders(OrderId),
    PaymentId int references Payment(PaymentId),
    primary key(OrderId,PaymentId)
)

-- 10) Shipments
CREATE TABLE Shipments(
    ShipmentId int primary key,
    ShipmentDate Date,
    Status varchar(20),
    DeliveryDate Date,
    CarrierName varchar(50),
    TrackingNumber varchar(50),
    OrderId int references Orders(OrderId)
)

-- 11) Reviews
CREATE TABLE Reviews(
    ReviewId int primary key,
    Rating int,
    Date Date,
    Comment varchar(500),
    ProductId int references Products(ProductId),
    CustomerId int references Customers(CustomerId)
)

-- 12) StockTransactions
CREATE TABLE StockTransactions(
    TranId int primary key,
    TranDate Date,
    QuantityChange int,
    Type varchar(20),
    Reference varchar(100),
    ProductId int references Products(ProductId)
)





-- 1-Insert Customer
INSERT INTO Customers
(CustomerId, FullName, PhoneNumber, Email, ShippingAddress, RegistrationDate)
VALUES
(1, 'Mohamed Esmat', '01203967626', 'mohamed@gmail.com', 'Qalyubia', GETDATE());


-- 2-Insert 3 new Suppliers
INSERT INTO Suppliers
(SupplierId, Name, Country, Email, Address, ContactNumber)
VALUES
(1, 'Ahmed Company', 'Egypt', 'ahmed@gmail.com', 'Cairo', '01011111111'),
(2, 'Ali Company', 'Egypt', 'ali@gmail.com', 'Giza', '01022222222'),
(3, 'Omar Company', 'USA', 'omar@gmail.com', 'New York', '01033333333');


-- 3-Insert 2 Categories
INSERT INTO Categories
(CategoryId, Name, Description, MainCategory)
VALUES
(1, 'Electronics', 'Electronic Products', NULL),
(2, 'Mobiles', 'Mobile Phones', 1);


-- 4-Insert a Product (Name, UnitPrice)
INSERT INTO Products (ProductId, Name, UnitPrice)
VALUES (1, 'Samsung Mobile', 15000);


-- 5-Create ArchivedStock Table
CREATE TABLE ArchivedStock(
    TranId int,
    ProductId int,
    QuantityChange int,
    TranDate Date
);

--Ass 04

-- 6-Insert StockTransactions
INSERT INTO ArchivedStock
(TranId, ProductId, QuantityChange, TranDate)
SELECT
    TranId,
    ProductId, 
    QuantityChange,
    TranDate
FROM StockTransactions
WHERE TranDate < '2023-01-01';


-- 2) Updata
UPDATE Products
SET UnitPrice = UnitPrice * 1.10
WHERE UnitPrice < 100;


-- 2. Update Order 
UPDATE Orders
SET Status =
    CASE
        WHEN TotalAmount > 5000 THEN 'Premium'
        ELSE 'Standard'
    END;


--SELECT * FROM Customers;
--SELECT * FROM Suppliers;
--SELECT * FROM Categories;
--SELECT * FROM Products;
--SELECT * FROM ArchivedStock;
--SELECT * FROM Orders;
