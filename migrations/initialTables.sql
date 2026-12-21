--USERS TABLE
--EVENTS TABLES
--TICKET_TYPES TABLES-wambo
--BOOKINGS TABLES
--PAYMENTS TABLES
--TICKETS TABLES-wambo
--CHECKINS TABLES
--NOTIFICATIONS TABLES
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE events(
eventId UUID primary key default gen_random_uuid(),
organiserId UUID,
eventName VARCHAR(150),
description TEXT,
location VARCHAR(255),
eventDate TIMESTAMP,
capacity UUID,
ticketPrice NUMERIC(10,2)DEFAULT 0,
createdAt TIMESTAMP
);

CREATE TABLE payments(
paymentsId UUID primary key default gen_random_uuid(),
paymentsStatus VARCHAR(20),
paymentsMethod VARCHAR(20),
eventId UUID,
userId UUID,
bookingId UUID,
amount NUMERIC(10,2) DEFAULT 0,
transactionCode VARCHAR(100),
checkoutRequestId VARCHAR(100),
createdAt TIMESTAMP,
foreign key (eventId) references events (eventId)	
);

CREATE TABLE notifications(
notificationId UUID primary key default gen_random_uuid(),
userId UUID,
ticketId UUID,
eventId UUID,
isRead BOOLEAN DEFAULT FALSE,
message TEXT,
createdAt TIMESTAMP,
foreign key (eventId) references events (eventId)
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
*/
