/**
Roles: organiser and attendee.
Bookings: pending and confirmed.
Payments: pending and successful.
ticket TYpes: VIP, Regular, Early Bird.
Tickets: valid.
*/

CREATE TABLE ticketTypes(
ticketTypeId UUID PRIMARY KEY DEFAULT gen_random_uuid(),
eventId UUID,
typeName VARCHAR(255) NOT NULL,
ticketPrice NUMERIC(10,2)DEFAULT 0,
quantityAvailable INT,
FOREIGN KEY (eventId) REFERENCES events(eventId) ON DELETE CASCADE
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
