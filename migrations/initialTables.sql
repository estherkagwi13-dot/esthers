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
notificationId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
userId UUID,
eventId UUID,
isRead BOOLEAN DEFAULT FALSE,
message VARCHAR(255),
createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(userId) REFERENCES users (userId),
FOREIGN KEY(eventId) REFERENCES events(eventId)
);
//DUMMY_DATA
-- seeds/seed.sql
-- Dummy data matched to YOUR table and column names.

-- Safe to re-run: empties every table first. LOCAL DEV DATABASE ONLY.
TRUNCATE TABLE notifications, checkins, tickets, payments, bookings,
               ticketTypes, events, users CASCADE;

-- 1. USERS
INSERT INTO users (fullname, email, phoneNumber, passwordHash, role) VALUES
('Jane Mwangi',   'jane@example.com',    '254712000001', 'jane123', 'organiser'),
('Brian Otieno',  'brian@example.com',   '254712000002', 'brian123', 'organiser'),
('Amina Hassan',  'amina@example.com',   '254722000003', 'amina123', 'attendee'),
('Kevin Kamau',   'kevin@example.com',   '254722000004', 'kevin123', 'attendee'),
('Wanjiru Njeri', 'wanjiru@example.com', '254722000005', 'njeri123', 'attendee');

-- 2. EVENTS (ticketPrice here = the cheapest ticket type for that event)
INSERT INTO events (eventName, description, organiserId, location, eventDate, capacity, ticketPrice) VALUES
('Nairobi Tech Meetup',
 'Monthly meetup for developers, designers and founders.',
 (SELECT userId FROM users WHERE email = 'jane@example.com'),
 'iHub, Nairobi', '2027-01-20 18:00', 200, 500.00),
('Nyeri Food Festival',
 'A weekend of local food, live music and cooking demos.',
 (SELECT userId FROM users WHERE email = 'jane@example.com'),
 'Dedan Kimathi Grounds, Nyeri', '2027-02-06 11:00', 500, 300.00),
('Comedy Night Live',
 'An evening of stand-up with Kenya''s funniest comedians.',
 (SELECT userId FROM users WHERE email = 'brian@example.com'),
 'Kenya National Theatre, Nairobi', '2027-02-14 19:30', 300, 1000.00);

-- 3. TICKET TYPES
INSERT INTO ticketTypes (eventId, typeName, ticketPrice, quantityAvailable) VALUES
((SELECT eventId FROM events WHERE eventName = 'Nairobi Tech Meetup'), 'Regular',    500.00, 150),
((SELECT eventId FROM events WHERE eventName = 'Nairobi Tech Meetup'), 'VIP',       1500.00,  50),
((SELECT eventId FROM events WHERE eventName = 'Nyeri Food Festival'), 'Early Bird', 300.00, 100),
((SELECT eventId FROM events WHERE eventName = 'Nyeri Food Festival'), 'Regular',    500.00, 300),
((SELECT eventId FROM events WHERE eventName = 'Nyeri Food Festival'), 'VIP',       2000.00, 100),
((SELECT eventId FROM events WHERE eventName = 'Comedy Night Live'),   'Regular',   1000.00, 220),
((SELECT eventId FROM events WHERE eventName = 'Comedy Night Live'),   'VIP',       3000.00,  80);

-- 4. BOOKINGS
-- Amina: 2 Regular tickets to the Tech Meetup (paid, confirmed)
INSERT INTO bookings (userId, eventId, ticketTypeId, quantity, totalAmount, status)
SELECT u.userId, e.eventId, t.ticketTypeId, 2, 2 * t.ticketPrice, 'confirmed'
FROM users u, events e, ticketTypes t
WHERE u.email = 'amina@example.com' AND e.eventName = 'Nairobi Tech Meetup'
  AND t.eventId = e.eventId AND t.typeName = 'Regular';

-- Kevin: 1 VIP to Comedy Night (still waiting for payment)
INSERT INTO bookings (userId, eventId, ticketTypeId, quantity, totalAmount, status)
SELECT u.userId, e.eventId, t.ticketTypeId, 1, t.ticketPrice, 'pending'
FROM users u, events e, ticketTypes t
WHERE u.email = 'kevin@example.com' AND e.eventName = 'Comedy Night Live'
  AND t.eventId = e.eventId AND t.typeName = 'VIP';

-- 5. PAYMENTS
-- checkOutRequestId is left empty on purpose: Daraja fills it in when you
-- start a real STK push.
INSERT INTO payments (bookingId, userId, eventId, amount, paymentsMethod,
                      paymentsStatus, transactionCode, payedAt)
SELECT b.bookingId, b.userId, b.eventId, b.totalAmount, 'M-Pesa',
       'successful', 'SANDBOX123ABC', NOW()
FROM bookings b JOIN users u ON u.userId = b.userId
WHERE u.email = 'amina@example.com';

INSERT INTO payments (bookingId, userId, eventId, amount, paymentsMethod,
                      paymentsStatus, payedAt)
SELECT b.bookingId, b.userId, b.eventId, b.totalAmount, 'M-Pesa',
       'pending', NULL
FROM bookings b JOIN users u ON u.userId = b.userId
WHERE u.email = 'kevin@example.com';

-- 6. TICKETS (only Amina's paid booking: 2 tickets)
INSERT INTO tickets (bookingId, ticketCode, qrCode, status)
SELECT b.bookingId, 'TKT-SEED-0001', 'qr-placeholder-1', 'valid'
FROM bookings b JOIN users u ON u.userId = b.userId WHERE u.email = 'amina@example.com';

INSERT INTO tickets (bookingId, ticketCode, qrCode, status)
SELECT b.bookingId, 'TKT-SEED-0002', 'qr-placeholder-2', 'valid'
FROM bookings b JOIN users u ON u.userId = b.userId WHERE u.email = 'amina@example.com';

-- 7. NOTIFICATIONS
INSERT INTO notifications (userId, eventId, message)
SELECT u.userId, e.eventId, 'Your tickets for Nairobi Tech Meetup are confirmed.'
FROM users u, events e
WHERE u.email = 'amina@example.com' AND e.eventName = 'Nairobi Tech Meetup';

-- checkins left empty on purpose so you can test check-in yourself.