
INSERT INTO Users (FullName, Email, Phone)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210'),
('Sneha Reddy', 'sneha@gmail.com', '9876501234'),
('Arjun Kumar', 'arjun@gmail.com', '9123456780');

INSERT INTO Venues (VenueName, Location, Capacity)
VALUES
('Grand Hall', 'Hyderabad', 500),
('City Arena', 'Bangalore', 800),
('Open Stage', 'Chennai', 300);

INSERT INTO Events (EventName, EventDate, VenueID, AvailableSeats, TicketPrice)
VALUES
('Music Fest', '2026-06-15', 1, 200, 1500),
('Tech Conference', '2026-07-10', 2, 400, 2500),
('Dance Show', '2026-08-05', 3, 150, 1000);

INSERT INTO Bookings (UserID, EventID, Quantity, TotalAmount)
VALUES
(1, 1, 2, 3000),
(2, 2, 1, 2500),
(3, 3, 3, 3000);

INSERT INTO Payments (BookingID, AmountPaid, PaymentStatus)
VALUES
(1, 3000, 'Paid'),
(2, 2500, 'Pending'),
(3, 3000, 'Paid');

INSERT INTO Tickets (BookingID, SeatNumber, TicketStatus)
VALUES
(1, 'A101', 'Booked'),
(2, 'B205', 'Booked'),
(3, 'C301', 'Booked');
