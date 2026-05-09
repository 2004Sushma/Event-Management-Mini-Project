
CREATE TRIGGER trg_UpdateSeats
ON Bookings
AFTER INSERT
AS
BEGIN
    UPDATE Events
    SET AvailableSeats = AvailableSeats - I.Quantity
    FROM Events E
    INNER JOIN inserted I
    ON E.EventID = I.EventID;
END;
GO
