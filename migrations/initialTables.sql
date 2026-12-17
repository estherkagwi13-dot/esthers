--USERS TABLE
--EVENTS TABLES
--TICKET_TYPES TABLES-wambo
--BOOKINGS TABLES
--PAYMENTS TABLES
--TICKETS TABLES-wambo
--CHECKINS TABLES
--NOTIFICATIONS TABLES

/*
CREATE TABLE ticketTypes(
ticketTypeId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
eventId UUID
typeName VARCHAR(255)
price
quantityAvailable int
);
CREATE TABLE tickets(
ticketId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
bookingId UUID
ticketCode
qrCode
status VARCHAR(20)
isssuedAt TIMESTAMP
);
*/