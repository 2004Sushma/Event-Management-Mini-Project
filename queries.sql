
SELECT U.FullName, E.EventName, B.Quantity, B.TotalAmount
FROM Users U
INNER JOIN Bookings B ON U.UserID = B.UserID
INNER JOIN Events E ON B.EventID = E.EventID;

SELECT U.FullName, B.BookingID
FROM Users U
LEFT JOIN Bookings B ON U.UserID = B.UserID;

SELECT E.EventName, SUM(B.Quantity) AS TotalTickets
FROM Events E
INNER JOIN Bookings B ON E.EventID = B.EventID
GROUP BY E.EventName
HAVING SUM(B.Quantity) > 1;

SELECT *
FROM Events
ORDER BY TicketPrice DESC;

SELECT FullName
FROM Users
WHERE UserID IN
(
    SELECT UserID
    FROM Bookings
    WHERE Quantity > 1
);
