/**
Roles: organiser and attendee.
Bookings: pending and confirmed.
Payments: pending and successful.
ticket TYpes: VIP, Regular, Early Bird.
Tickets: valid.
*/
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users (
userId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
fullname VARCHAR(120),
email VARCHAR(150),
passwordHash TEXT,
role VARCHAR(20),
createdAt TIMESTAMP 
);

CREATE TABLE events(
eventId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
organiserId UUID,
eventName VARCHAR(150),
description TEXT,
location VARCHAR(255),
eventDate TIMESTAMP,
capacity UUID,
ticketPrice NUMERIC(10,2)DEFAULT 0,
createdAt TIMESTAMP,
FOREIGN KEY (organiserId) REFERENCES users (userId)
);

CREATE TABLE ticketTypes(
ticketTypeId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
eventId UUID,
typeName VARCHAR(255) NOT NULL,
ticketPrice NUMERIC(10,2)DEFAULT 0,
quantityAvailable INT,
FOREIGN KEY (eventId) REFERENCES events (eventId) 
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
FOREIGN KEY (userId) REFERENCES users (userId),
FOREIGN KEY (eventId) REFERENCES events (eventId),
FOREIGN KEY (ticketTypeId) REFERENCES ticketTypes (ticketTypeId)
);

CREATE TABLE payments(
paymentsId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
paymentsStatus VARCHAR(20),
paymentsMethod VARCHAR(20),
eventId UUID,
userId UUID,
bookingId UUID,
amount NUMERIC(10,2) DEFAULT 0,
transactionCode VARCHAR(100),
checkoutRequestId VARCHAR(100),
createdAt TIMESTAMP,
FOREIGN KEY (userId) REFERENCES users (userId),
FOREIGN KEY (bookingId) REFERENCES bookings (bookingId),
FOREIGN KEY (eventId) REFERENCES events (eventId)	
);

CREATE TABLE tickets(
ticketId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
bookingId UUID,
ticketCode VARCHAR(100)UNIQUE NOT NULL,
qrCode VARCHAR(255),
status VARCHAR(20),
issuedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(bookingId) REFERENCES bookings(bookingId)
);

CREATE TABLE checkins (
checkInId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
ticketId UUID,
organiserId UUID,
checkedInAt TIMESTAMP,
FOREIGN KEY (ticketId) REFERENCES tickets (ticketId),
FOREIGN KEY (organiserId) REFERENCES users (userId)
);

CREATE TABLE notifications(
notificationId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
userId UUID,
ticketId UUID,
eventId UUID,
isRead BOOLEAN DEFAULT FALSE,
message TEXT,
createdAt TIMESTAMP,
FOREIGN KEY (userId) REFERENCES users (userId),
FOREIGN KEY (ticketId) REFERENCES tickets (ticketId),
FOREIGN KEY (eventId) REFERENCES events (eventId)
);
