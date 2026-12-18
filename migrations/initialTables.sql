--USERS TABLE
--EVENTS TABLES
--TICKET_TYPES TABLES-wambo
--BOOKINGS TABLES
--PAYMENTS TABLES
--TICKETS TABLES-wambo
--CHECKINS TABLES
--NOTIFICATIONS TABLES
CREATE EXTENSIONS IF NOT EXISTS pgcrypto;

CREATE TABLE users (
    userId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    fullname VARCHAR(120),
    email VARCHAR(150),
    passwordHash TEXT,
    role VARCHAR(20),
    createdAt TIMESTAMP 
);

CREATE TABLE bookings (
    bookingId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	userId UUID,
    eventId UUID,
    ticketTypeId UUID,
    quantity INT,
    totalAmount NUMERIC(10,2) DEFAULT 0,
    status VARCHAR(20),
	bookingDate TIMESTAMP,
    createdAt TIMESTAMP,
    FOREIGN KEY(userId) REFERENCES users (userId)
);

CREATE TABLE checkins (
    checkInId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ticketId UUID,
    organiserId UUID,
    checkedInAt TIMESTAMP
);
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
*//
