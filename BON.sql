use Test

Create table Branch
(
    BranchID  int identity primary key,
    Name      varchar(100) not null,
    Street    varchar(200),
    District  varchar(100),
    City      varchar(100),
    Phone     varchar(20),
    OpenTime  time,
    CloseTime time,
)

Create table Employee
(
    EmployeeID int identity primary key,
    FirstName  varchar(50) not null,
    LastName   varchar(50) not null,
    Phone      varchar(20),
    Email      varchar(100),
    HireDate   date,
    Role       varchar(20) check (Role in ('manager', 'waiter', 'cook')),
    branchID   int         not null,
    foreign key (BranchID) references Branch (BranchID)
)

Create table Customer
(
    CustomerID int identity primary key,
    FirstName  varchar(50) not null,
    LastName   varchar(50) not null,
    Phone      varchar(20),
    Email      varchar(100),
    Street     varchar(200),
    District   varchar(100),
    City       varchar(100),
)


Create table RestTable
(
    TableID     int identity primary key,
    BranchID    int not null,
    TableNumber int not null,
    Seats       int check (Seats > 0),
    foreign key (BranchID) references Branch (BranchID),
    unique (BranchID, TableNumber)
)

Create table Reservation
(
    ReservationID int identity primary key,
    CustomerID    int  not null,
    BranchID      int  not null,
    TableID       int  not null,
    ReserveDate   date not null,
    ReserveTime   time not null,
    Guests        int check (Guests > 0),
    Status        varchar(20)
        foreign key (BranchID) references Branch (BranchID),
    foreign key (CustomerID) references Customer (CustomerID),
    foreign key (TableID) references RestTable (TableID)
)

Create table MenuCategory
(
    CategoryID   int identity primary key,
    CategoryName varchar(100) not null,
)

Create table MenuItem
(
    ItemID      int identity primary key,
    CategoryID  int          not null,
    Name        varchar(100) not null,
    Description varchar(300),
    Price       decimal(10, 2) check (price > 0),
    PrepTimeMin int,
    IsAvailable bit,
    Foreign key (CategoryID) references MenuCategory (CategoryID)
)

Create table Ingredient
(
    IngredientID int identity primary key,
    Name         varchar(100) not null,
    Unit         varchar(20),
    ReorderLevel int
)

create table MenuItemIngredient
(
    MenuItemIngredientID int identity primary key,
    ItemID               int not null,
    IngredientID         int not null,
    Description          varchar(300),
    QtyPerServing        decimal(10, 3),
    foreign key (ItemID) references MenuItem (ItemID),
    foreign key (IngredientID) references Ingredient (IngredientID)
)

create table Orders
(
    OrderID       int identity primary key,
    BranchID      int      not null,
    EmployeeID    int      not null,
    TableID       int,
    CustomerID    int,
    OrderDateTime datetime not null,
    OrderType     varchar(20) check (OrderType in ('dineIn', 'takeaway')),
    Status        varchar(20),
    foreign key (BranchID) references Branch (BranchID),
    foreign key (EmployeeID) references Employee (EmployeeID),
    foreign key (TableID) references RestTable (TableID),
    foreign key (CustomerID) references Customer (CustomerID)
)

create table OrderItem
(
    OrderItemID int identity primary key,
    OrderID     int not null,
    ItemID      int not null,
    Quantity    int check (Quantity > 0),
    UnitPrice   decimal(10, 2),
    foreign key (OrderID) references Orders (OrderID),
    foreign key (ItemID) references MenuItem (ItemID)
)

create table Payment
(
    PaymentID       int identity primary key,
    OrderID         int unique not null,
    Amount          decimal(10, 2) check (Amount >= 0),
    Method          varchar(20),
    PaymentDateTime datetime,
    foreign key (OrderID) references Orders (OrderID)
)
create table Supplier
(
    SupplierID int identity primary key,
    Name       varchar(100),
    Phone      varchar(20),
    Email      varchar(100),
    Address    varchar(200)
)

create table IngredientDelivery
(
    DeliveryID   int identity primary key,
    SupplierID   int not null,
    BranchID     int not null,
    DeliveryDate date,
    InvoiceNo    varchar(50),
    foreign key (SupplierID) references Supplier (SupplierID),
    foreign key (BranchID) references Branch (BranchID)
)

create table DeliveryItem
(
    DeliveryItemID int identity primary key,
    DeliveryID     int not null,
    IngredientID   int not null,
    Quantity       decimal(10, 2),
    foreign key (DeliveryID) references IngredientDelivery (DeliveryID),
    foreign key (IngredientID) references Ingredient (IngredientiD)
)

INSERT INTO Branch (Name, Street, District, City, Phone, OpenTime, CloseTime)
VALUES ('BON Café Chilonzor', 'Chilonzor 10', 'Chilonzor', 'Tashkent', '998901112233', '09:00', '23:00'),
       ('BON Café Yunusabad', 'Yunusabad 4', 'Yunusabad', 'Tashkent', '998909998877', '09:00', '23:00'),
       ('BON Café Sergeli', 'Sergeli 7', 'Sergeli', 'Tashkent', '998909334455', '09:00', '23:00'),
       ('BON Café Downtown', 'Amir Temur Avenue', 'Mirabad', 'Tashkent', '998908887766', '08:00', '00:00'),
       ('BON Café Sebzor', 'Sebzor Street', 'Shayxontohur', 'Tashkent', '998907771100', '08:00', '23:00');

INSERT INTO Customer (FirstName, LastName, Phone, Email, Street, District, City)
VALUES ('Ali', 'Karimov', '998901111111', 'ali@gmail.com', 'Chilonzor 12', 'Chilonzor', 'Tashkent'),
       ('Malika', 'Yusupova', '998902222222', 'malika@gmail.com', 'Buyuk Ipak Yo''li', 'Yunusabad', 'Tashkent'),
       ('Aziz', 'Rustamov', '998903333333', 'aziz@gmail.com', 'Sebzor 5', 'Shayxontohur', 'Tashkent'),
       ('Laylo', 'Saidova', '998904444444', 'laylo@gmail.com', 'Sergeli 8', 'Sergeli', 'Tashkent'),
       ('Timur', 'Khaydarov', '998905555555', 'timur@gmail.com', 'Bodomzor', 'Yunusabad', 'Tashkent');

INSERT INTO Employee (FirstName, LastName, Phone, Email, HireDate, Role, BranchID)
VALUES ('Jasur', 'Rasulov', '998909111111', 'jasur@bon.uz', '2021-03-10', 'Manager', 1),
       ('Nargiza', 'Amirxojaeva', '998909222222', 'nargiza@bon.uz', '2022-01-18', 'Waiter', 1),
       ('Sherzod', 'Umarov', '998909333333', 'sherzod@bon.uz', '2020-09-05', 'Cook', 1),
       ('Dilshod', 'Karimov', '998909444444', 'dilshod@bon.uz', '2023-04-11', 'Waiter', 2),
       ('Olim', 'Muminov', '998909555555', 'olim@bon.uz', '2021-11-27', 'Cook', 2);

INSERT INTO RestTable (BranchID, TableNumber, Seats)
VALUES (1, 1, 4),
       (1, 2, 2),
       (2, 1, 4),
       (2, 2, 6),
       (3, 1, 4);

INSERT INTO Reservation (CustomerID, BranchID, TableID, ReserveDate, ReserveTime, Guests, Status)
VALUES (1, 1, 1, '2025-01-10', '18:00', 2, 'Booked'),
       (2, 1, 2, '2025-01-11', '19:30', 2, 'Booked'),
       (3, 2, 3, '2025-01-12', '17:15', 4, 'Completed'),
       (4, 2, 4, '2025-01-12', '20:00', 3, 'Cancelled'),
       (5, 3, 5, '2025-01-13', '16:00', 2, 'Booked');

INSERT INTO MenuCategory (CategoryName)
VALUES ('Hot Drinks'),
       ('Cold Drinks'),
       ('Pastries'),
       ('Salads'),
       ('French Meals');

INSERT INTO MenuItem (CategoryID, Name, Description, Price, PrepTimeMin, IsAvailable)
VALUES (1, 'Cappuccino', 'Classic Italian-style coffee', 22000, 5, 1),
       (1, 'Latte', 'Milk-based espresso drink', 23000, 6, 1),
       (2, 'Iced Tea', 'Refreshing cold tea', 15000, 2, 1),
       (3, 'Croissant', 'Freshly baked French croissant', 17000, 10, 1),
       (5, 'Chicken Ratatouille', 'French-style chicken with vegetables', 55000, 20, 1);

INSERT INTO Ingredient (Name, Unit, ReorderLevel)
VALUES ('Milk', 'Litre', 10),
       ('Coffee Beans', 'Kg', 2),
       ('Tea Leaves', 'Kg', 1),
       ('Butter', 'Kg', 3),
       ('Chicken Breast', 'Kg', 5);

INSERT INTO MenuItemIngredient (ItemID, IngredientID, QtyPerServing)
VALUES (1, 1, 0.2),
       (1, 2, 0.05),
       (2, 1, 0.25),
       (3, 3, 0.02),
       (4, 4, 0.1);


INSERT INTO Orders (BranchID, EmployeeID, TableID, CustomerID, OrderDateTime, OrderType, Status)
VALUES (1, 2, 1, 1, '2025-01-05 18:10', 'DineIn', 'Completed'),
       (1, 3, NULL, 2, '2025-01-05 14:20', 'Takeaway', 'Completed'),
       (2, 4, 3, 3, '2025-01-06 13:15', 'DineIn', 'Preparing'),
       (3, 5, 5, 5, '2025-01-06 16:45', 'DineIn', 'Completed'),
       (1, 2, 2, 4, '2025-01-07 19:30', 'DineIn', 'Completed');


INSERT INTO OrderItem (OrderID, ItemID, Quantity, UnitPrice)
VALUES (1, 1, 2, 22000),
       (1, 4, 1, 17000),
       (2, 3, 1, 15000),
       (3, 5, 2, 55000),
       (4, 1, 1, 22000);

INSERT INTO Payment (OrderID, Amount, Method, PaymentDateTime)
VALUES (1, 61000, 'Card', '2025-01-05 18:20'),
       (2, 15000, 'Cash', '2025-01-05 14:25'),
       (3, 110000, 'Payme', '2025-01-06 13:20'),
       (4, 22000, 'Click', '2025-01-06 16:50'),
       (5, 39000, 'Card', '2025-01-07 19:40');

INSERT INTO Supplier (Name, Phone, Email, Address)
VALUES ('FreshFarm', '998909888777', 'freshfarm@gmail.com', 'Tashkent, Sergeli'),
       ('MilkCo', '998909112244', 'milkco@gmail.com', 'Tashkent, Chilonzor'),
       ('TasteWorld', '998909334422', 'tasteworld@gmail.com', 'Tashkent, Yunusabad'),
       ('BakerSupplies', '998909556677', 'baker@gmail.com', 'Tashkent, Olmazor'),
       ('AgroFoods', '998909778899', 'agrofoods@gmail.com', 'Tashkent, Mirzo Ulugbek');

INSERT INTO IngredientDelivery (SupplierID, BranchID, DeliveryDate, InvoiceNo)
VALUES (1, 1, '2025-01-02', 'INV001'),
       (2, 1, '2025-01-02', 'INV002'),
       (3, 2, '2025-01-03', 'INV003'),
       (4, 3, '2025-01-03', 'INV004'),
       (5, 1, '2025-01-04', 'INV005');

INSERT INTO DeliveryItem (DeliveryID, IngredientID, Quantity)
VALUES (2, 1, 10),
       (2, 2, 5),
       (3, 1, 8),
       (4, 3, 3),
       (5, 4, 2);

-- Deleting
/**
Begin transaction
delete
from DeliveryItem
delete
from ingredientDelivery
delete
from MenuItemIngredient
delete
from OrderItem
delete
from Payment
delete
from Orders
delete
from Ingredient
delete
from MenuItem
delete
from MenuCategory
delete
from Reservation
delete
from RestTable
delete
from Customer
delete
from Employee
delete
from Supplier
delete
from Branch
commit transaction

Begin transaction
drop table DeliveryItem
drop table ingredientDelivery
drop table MenuItemIngredient
drop table OrderItem
drop table Payment
drop table Orders
drop table Ingredient
drop table MenuItem
drop table MenuCategory
drop table Reservation
drop table RestTable
drop table Customer
drop table Employee
drop table Supplier
drop table Branch
commit transaction

DBCC CHECKIDENT ('Branch', RESEED, 0);
DBCC CHECKIDENT ('Orders', RESEED, 0);
DBCC CHECKIDENT ('Employee', RESEED, 0);
DBCC CHECKIDENT ('Customer', RESEED, 0);
DBCC CHECKIDENT ('RestTable', RESEED, 0);

**/
-- 9.1
Begin transaction
Insert into Orders (BranchID, EmployeeID, TableID, CustomerID, OrderDateTime, OrderType, Status)
Values (1, 2, 1, 1, getdate(), 'DineIn', 'Preparing')
insert into OrderItem (OrderID, ItemID, Quantity, UnitPrice)
Values (SCOPE_IDENTITY(), 1, 2, 22000)

Update Ingredient
set ReorderLevel = ReorderLevel - 1
where IngredientID = 1
Commit transaction

-- 9.2
Set transaction isolation level serializable
Begin transaction
Select * from Reservation where TableID = 1 and ReserveDate = '2025-01-10'

Update Reservation set ReserveTime = '19:00' where ReservationID = 3
Commit transaction




