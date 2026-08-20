/* Create the Customer table */
proc sql;
create table LIB1645.Customer1645 (
    CustomerID1645 int primary key,
    FName varchar(255),
    FLName varchar(255),
    Address varchar(255),
    Phone varchar(20),
    EmailAddress varchar(255)
);
quit;

/* Create the Employee table */
proc sql;
create table LIB1645.Employee1645 (
    EmployeeID1645 int primary key,
    FName varchar(255),
    LName varchar(255),
    Address varchar(255),
    Phone varchar(20),
    EmailAddress varchar(255)
    
);
quit;

/* Create the Rental Location table */
PROC SQL;
CREATE TABLE LIB1645.RentalLocation1645 (
    LocationID1645 INT PRIMARY KEY,
    Name VARCHAR(100),
	Street INT,
	SUBURB VARCHAR(25),
	POSTCODE VARCHAR(5),
	PhoneNo VARCHAR(20),
	CONTACTINFO Varchar(100)
);
QUIT;


/* Create the Vehicle table */
proc sql;
create table LIB1645.Vehicle1645 (
    VehicleID1645 int primary key,
    Model varchar(255),
    Make varchar(255),
    Year int,
    Color varchar(50),
    RentalPricePerDay int
    
);
quit;

/* Create the VehicleAvailability table */
proc sql;
create table LIB1645.VehicleAvailability1645 (
    AvailabilityID1645 int primary key,
    LocationID1645 int, /* Foreign key referencing RentalLocation1645 table */
    VehicleID1645 int, /* Foreign key referencing Vehicle1645 table */
    RentalDate date,
    AvailibilityStatus VARCHAR(50)
   
);
quit;
/* Creating RentalTransaction Table*/
proc sql;
CREATE TABLE LIB1645.RentalTransaction1645 (
    TransactionID1645 INT PRIMARY KEY,
    VehicleID1645 INT,
    LocationID1645 INT,
    EmployeeID1645 INT,
    CustomerID1645 INT,
    RentalDate DATE,
    ReturnDate DATE,
    RentalPrice INT,
    CONSTRAINT FK_VehicleID1645 FOREIGN KEY (VehicleID1645) REFERENCES LIB1645.Vehicle1645(VehicleID1645),
    CONSTRAINT FK_LocationID1645 FOREIGN KEY (LocationID1645) REFERENCES LIB1645.RentalLocation1645(LocationID1645),
    CONSTRAINT FK_EmployeeID1645 FOREIGN KEY (EmployeeID1645) REFERENCES LIB1645.Employee1645(EmployeeID1645),
    CONSTRAINT FK_CustomerID1645 FOREIGN KEY (CustomerID1645) REFERENCES LIB1645.Customer1645(CustomerID1645)
);
quit;

/* Creating Reservation Table */
proc sql;
CREATE TABLE LIB1645.Reservation1645 (
    ReservationID1645 INT PRIMARY KEY,
    CustomerID1645 INT,
    VehicleID1645 INT,
    PickupLocation VARCHAR(100),
    DropoffLocation VARCHAR(100),
    PickupDate DATE,
    DropoffDate DATE,
    ReservationDate DATE,
    CONSTRAINT FK_CustomerID1645 FOREIGN KEY (CustomerID1645) REFERENCES LIB1645.Customer1645(CustomerID1645),
    CONSTRAINT FK_VehicleID1645 FOREIGN KEY (VehicleID1645) REFERENCES LIB1645.Vehicle1645(VehicleID1645)
);
quit;

proc sql;
describe table LIB1645.Customer1645;
describe table LIB1645.RentalTransaction1645;
quit;
