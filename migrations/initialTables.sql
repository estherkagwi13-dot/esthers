/**
Roles: organiser and attendee.
Bookings: pending and confirmed.
Payments: pending and successful.
ticket TYpes: VIP, Regular, Early Bird.
Tickets: valid.
*/
CREATE TABLE users (
userId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
fullname VARCHAR(120) NOT NULL,
email VARCHAR(150) UNIQUE NOT NULL,
phoneNumber VARCHAR(12),
passwordHash VARCHAR(255),
role VARCHAR(20),
resetToken TEXT,
resetTokenExpires TIMESTAMP,
createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE events(
eventId UUID primary key default gen_random_uuid(),
eventName VARCHAR(255),
description VARCHAR(255),
organiserId UUID,
location VARCHAR(255),
eventDate TIMESTAMP NOT NULL,
capacity INT,
ticketPrice NUMERIC(10,2)DEFAULT 0,
createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (organiserId) REFERENCES users(userId)
);

CREATE TABLE ticketTypes(
ticketTypeId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
eventId UUID,
typeName VARCHAR(255) NOT NULL,
ticketPrice NUMERIC(10,2)DEFAULT 0,
quantityAvailable INT,
FOREIGN KEY (eventId) REFERENCES events(eventId) ON DELETE CASCADE
);

CREATE TABLE bookings (
bookingId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
userId UUID,
eventId UUID,
ticketTypeId UUID,
quantity INT,
totalAmount NUMERIC(10,2) DEFAULT 0,
status VARCHAR(20),
bookingDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(userId) REFERENCES users (userId),
FOREIGN KEY(eventId) REFERENCES events(eventId),
FOREIGN KEY(ticketTypeId)REFERENCES ticketTypes(ticketTypeId)
);

CREATE TABLE payments(
paymentsId UUID primary key default gen_random_uuid(),
paymentsStatus VARCHAR(20) DEFAULT 'pending',
paymentsMethod VARCHAR(20),
amount NUMERIC(10,2),
transactionCode VARCHAR(50),
checkOutRequestId VARCHAR(100),
payedAt TIMESTAMP,
eventId UUID,
userId UUID,
bookingId UUID,
FOREIGN KEY(bookingId) REFERENCES bookings(bookingId),
FOREIGN KEY(userId) REFERENCES users (userId),
FOREIGN KEY(eventId) REFERENCES events (eventId)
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
ticketId UUID UNIQUE,
organiserId UUID,
checkedInAt TIMESTAMP DEFAULT NOW(),
FOREIGN KEY(ticketId) REFERENCES tickets(ticketId),
FOREIGN KEY(organiserId) REFERENCES users(userId)
);

CREATE TABLE notifications(
notificationId UUID primary key default gen_random_uuid(),
userId UUID,
eventId UUID,
isRead BOOLEAN DEFAULT FALSE,
message VARCHAR(255),
createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(userId) REFERENCES users (userId),
FOREIGN KEY(eventId) REFERENCES events(eventId)
);
SELECT column_name FROM information_schema.columns WHERE table_name = 'users';
INSERT INTO users (fullname, email, phoneNumber, passwordHash, role) VALUES
('Hiram Kiam','hiram@gmail.com','0712447988','kiama@123','organiser');
SELECT * FROM users;