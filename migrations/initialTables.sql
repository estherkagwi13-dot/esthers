
CREATE EXTENSIONS IF NOT EXISTS pgcrypto;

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
