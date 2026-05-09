
CREATE DATABASE EventManagementDB;
GO

USE EventManagementDB;
GO

CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) UNIQUE
);

CREATE TABLE Venues (
    VenueID INT PRIMARY KEY IDENTITY(1,1),
    VenueName VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    Capacity INT CHECK (Capacity > 0)
);

CREATE TABLE Events (
    EventID INT PRIMARY KEY IDENTITY(1,1),
    EventName VARCHAR(100) NOT NULL,
    EventDate DATE NOT NULL,
    VenueID INT,
    AvailableSeats INT CHECK (AvailableSeats >= 0),
    TicketPrice DECIMAL(10,2),
    FOREIGN KEY (VenueID) REFERENCES Venues(VenueID)
);

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    EventID INT,
    BookingDate DATE DEFAULT GETDATE(),
    Quantity INT CHECK (Quantity > 0),
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (EventID) REFERENCES Events(EventID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    BookingID INT,
    PaymentDate DATE DEFAULT GETDATE(),
    AmountPaid DECIMAL(10,2),
    PaymentStatus VARCHAR(20)
    CHECK (PaymentStatus IN ('Paid','Pending')),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);

CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY IDENTITY(1,1),
    BookingID INT,
    SeatNumber VARCHAR(10),
    TicketStatus VARCHAR(20)
    CHECK (TicketStatus IN ('Booked','Cancelled')),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);
