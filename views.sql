
CREATE VIEW EventDetailsView AS
SELECT
    EventName,
    EventDate,
    AvailableSeats,
    TicketPrice
FROM Events;
GO

CREATE VIEW BookingSummaryView AS
SELECT
    U.FullName,
    E.EventName,
    B.Quantity,
    B.TotalAmount
FROM Users U
INNER JOIN Bookings B
ON U.UserID = B.UserID
INNER JOIN Events E
ON B.EventID = E.EventID;
GO
