-- FleetOps sample data backup
-- PostgreSQL data-only seed/restore script for the Prisma schema supplied.
-- Run this AFTER applying the Prisma migration that creates the tables and enum types.
-- Example:
--   psql -d fleetops -f backup.sql
--
-- The script uses fixed UUIDs so the relationships are reproducible.
-- It clears existing FleetOps rows in dependency-safe order before inserting.

BEGIN;

TRUNCATE TABLE
  "Notification",
  "TrackingRecord",
  "Delivery",
  "Customer",
  "Vehicle",
  "Driver",
  "User"
RESTART IDENTITY CASCADE;

-- USERS
INSERT INTO "User"
  ("id", "firstName", "lastName", "email", "passwordHash", "phone", "role", "status", "createdAt", "updatedAt")
VALUES
  ('10000000-0000-4000-8000-000000000001', 'Amelia', 'Fomusoh', 'amelia.fomusoh@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100001', 'ADMIN', 'ACTIVE', NOW() - INTERVAL '120 days', NOW()),
  ('10000000-0000-4000-8000-000000000002', 'Daniel', 'Tambe', 'daniel.tambe@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100002', 'FLEET_MANAGER', 'ACTIVE', NOW() - INTERVAL '110 days', NOW()),
  ('10000000-0000-4000-8000-000000000003', 'Grace', 'Neba', 'grace.neba@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100003', 'DISPATCHER', 'ACTIVE', NOW() - INTERVAL '100 days', NOW()),
  ('10000000-0000-4000-8000-000000000004', 'Patrick', 'Manka', 'patrick.manka@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100004', 'DRIVER', 'ACTIVE', NOW() - INTERVAL '95 days', NOW()),
  ('10000000-0000-4000-8000-000000000005', 'Ruth', 'Tita', 'ruth.tita@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100005', 'DRIVER', 'ACTIVE', NOW() - INTERVAL '90 days', NOW()),
  ('10000000-0000-4000-8000-000000000006', 'Samuel', 'Etta', 'samuel.etta@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100006', 'DRIVER', 'ACTIVE', NOW() - INTERVAL '85 days', NOW()),
  ('10000000-0000-4000-8000-000000000007', 'Esther', 'Nfor', 'esther.nfor@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100007', 'DRIVER', 'ACTIVE', NOW() - INTERVAL '80 days', NOW()),
  ('10000000-0000-4000-8000-000000000008', 'Michael', 'Tanyi', 'michael.tanyi@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100008', 'DRIVER', 'ACTIVE', NOW() - INTERVAL '75 days', NOW()),
  ('10000000-0000-4000-8000-000000000009', 'Linda', 'Awoh', 'linda.awoh@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100009', 'DISPATCHER', 'INACTIVE', NOW() - INTERVAL '70 days', NOW()),
  ('10000000-0000-4000-8000-000000000010', 'Brian', 'Fai', 'brian.fai@fleetops.test', '$2b$12$sampleHashForDevelopmentOnly000000000000000000000000000', '+237670100010', 'FLEET_MANAGER', 'SUSPENDED', NOW() - INTERVAL '60 days', NOW());

-- DRIVERS: five users have optional one-to-one driver profiles; one driver is not linked to a user.
INSERT INTO "Driver"
  ("id", "userId", "licenseNumber", "licenseExpiry", "status", "createdAt", "updatedAt")
VALUES
  ('20000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000004', 'CM-DL-2024-001', NOW() + INTERVAL '2 years', 'AVAILABLE', NOW() - INTERVAL '90 days', NOW()),
  ('20000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000005', 'CM-DL-2024-002', NOW() + INTERVAL '18 months', 'ASSIGNED', NOW() - INTERVAL '85 days', NOW()),
  ('20000000-0000-4000-8000-000000000003', '10000000-0000-4000-8000-000000000006', 'CM-DL-2024-003', NOW() + INTERVAL '3 years', 'AVAILABLE', NOW() - INTERVAL '80 days', NOW()),
  ('20000000-0000-4000-8000-000000000004', '10000000-0000-4000-8000-000000000007', 'CM-DL-2024-004', NOW() + INTERVAL '1 year', 'ASSIGNED', NOW() - INTERVAL '75 days', NOW()),
  ('20000000-0000-4000-8000-000000000005', '10000000-0000-4000-8000-000000000008', 'CM-DL-2024-005', NOW() - INTERVAL '10 days', 'INACTIVE', NOW() - INTERVAL '70 days', NOW()),
  ('20000000-0000-4000-8000-000000000006', NULL, 'CM-DL-2024-006', NOW() + INTERVAL '2 years', 'ON_LEAVE', NOW() - INTERVAL '40 days', NOW());

-- VEHICLES
INSERT INTO "Vehicle"
  ("id", "registrationNumber", "make", "model", "year", "type", "status", "capacity", "color", "createdAt", "updatedAt")
VALUES
  ('30000000-0000-4000-8000-000000000001', 'CE-001-AA', 'Toyota', 'Hiace', 2021, 'VAN', 'ASSIGNED', 1200, 'White', NOW() - INTERVAL '100 days', NOW()),
  ('30000000-0000-4000-8000-000000000002', 'CE-002-AA', 'Mitsubishi', 'Canter', 2020, 'TRUCK', 'ASSIGNED', 3500, 'Blue', NOW() - INTERVAL '95 days', NOW()),
  ('30000000-0000-4000-8000-000000000003', 'SW-003-BB', 'Toyota', 'Hilux', 2022, 'CAR', 'AVAILABLE', 850, 'Silver', NOW() - INTERVAL '90 days', NOW()),
  ('30000000-0000-4000-8000-000000000004', 'CE-004-CC', 'Nissan', 'NV200', 2019, 'VAN', 'IN_MAINTENANCE', 900, 'Grey', NOW() - INTERVAL '85 days', NOW()),
  ('30000000-0000-4000-8000-000000000005', 'SW-005-DD', 'Honda', 'CB125', 2023, 'MOTORCYCLE', 'AVAILABLE', 35, 'Red', NOW() - INTERVAL '80 days', NOW()),
  ('30000000-0000-4000-8000-000000000006', 'CE-006-EE', 'Ford', 'Ranger', 2021, 'CAR', 'OUT_OF_SERVICE', 1000, 'Black', NOW() - INTERVAL '75 days', NOW()),
  ('30000000-0000-4000-8000-000000000007', 'NW-007-FF', 'Mercedes-Benz', 'Sprinter', 2022, 'VAN', 'AVAILABLE', 1500, 'White', NOW() - INTERVAL '70 days', NOW()),
  ('30000000-0000-4000-8000-000000000008', 'CE-008-GG', 'Isuzu', 'NQR', 2018, 'TRUCK', 'ASSIGNED', 5000, 'Yellow', NOW() - INTERVAL '65 days', NOW());

-- CUSTOMERS
INSERT INTO "Customer"
  ("id", "firstName", "lastName", "email", "phone", "createdAt", "updatedAt")
VALUES
  ('40000000-0000-4000-8000-000000000001', 'Carine', 'Moyo', 'carine.moyo@example.test', '+237681200001', NOW() - INTERVAL '50 days', NOW()),
  ('40000000-0000-4000-8000-000000000002', 'Kevin', 'Ndi', 'kevin.ndi@example.test', '+237681200002', NOW() - INTERVAL '48 days', NOW()),
  ('40000000-0000-4000-8000-000000000003', 'Brenda', 'Tabe', 'brenda.tabe@example.test', '+237681200003', NOW() - INTERVAL '45 days', NOW()),
  ('40000000-0000-4000-8000-000000000004', 'George', 'Mbah', NULL, '+237681200004', NOW() - INTERVAL '42 days', NOW()),
  ('40000000-0000-4000-8000-000000000005', 'Irene', 'Fru', 'irene.fru@example.test', '+237681200005', NOW() - INTERVAL '40 days', NOW()),
  ('40000000-0000-4000-8000-000000000006', 'Nelson', 'Atem', 'nelson.atem@example.test', '+237681200006', NOW() - INTERVAL '35 days', NOW()),
  ('40000000-0000-4000-8000-000000000007', 'Sandra', 'Luma', NULL, '+237681200007', NOW() - INTERVAL '30 days', NOW()),
  ('40000000-0000-4000-8000-000000000008', 'Frank', 'Che', 'frank.che@example.test', '+237681200008', NOW() - INTERVAL '25 days', NOW()),
  ('40000000-0000-4000-8000-000000000009', 'Martha', 'Ngan', 'martha.ngan@example.test', '+237681200009', NOW() - INTERVAL '20 days', NOW()),
  ('40000000-0000-4000-8000-000000000010', 'Joseph', 'Ako', 'joseph.ako@example.test', '+237681200010', NOW() - INTERVAL '15 days', NOW());

-- DELIVERIES
INSERT INTO "Delivery"
  ("id", "reference", "description", "status", "customerId", "driverId", "vehicleId",
   "pickupAddress", "pickupLatitude", "pickupLongitude",
   "deliveryAddress", "deliveryLatitude", "deliveryLongitude",
   "scheduledAt", "pickedUpAt", "deliveredAt", "createdAt", "updatedAt")
VALUES
  ('50000000-0000-4000-8000-000000000001', 'FL-2026-0001', 'Office equipment delivery', 'DELIVERED', '40000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 'Molyko, Buea', 4.1530, 9.2920, 'Great Soppo, Buea', 4.1590, 9.3000, NOW() - INTERVAL '12 days', NOW() - INTERVAL '12 days' + INTERVAL '20 minutes', NOW() - INTERVAL '12 days' + INTERVAL '2 hours', NOW() - INTERVAL '14 days', NOW()),
  ('50000000-0000-4000-8000-000000000002', 'FL-2026-0002', 'Medical supplies', 'IN_TRANSIT', '40000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002', 'Mile 17, Buea', 4.1600, 9.3100, 'Mutengene, South-West', 4.0910, 9.3060, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '90 minutes', NULL, NOW() - INTERVAL '1 day', NOW()),
  ('50000000-0000-4000-8000-000000000003', 'FL-2026-0003', 'Household appliances', 'PENDING', '40000000-0000-4000-8000-000000000003', NULL, NULL, 'Molyko, Buea', 4.1530, 9.2920, 'Limbe Town', 4.0200, 9.2000, NOW() + INTERVAL '1 day', NULL, NULL, NOW() - INTERVAL '3 hours', NOW()),
  ('50000000-0000-4000-8000-000000000004', 'FL-2026-0004', 'Furniture shipment', 'ASSIGNED', '40000000-0000-4000-8000-000000000004', '20000000-0000-4000-8000-000000000004', '30000000-0000-4000-8000-000000000008', 'Buea Central', 4.1550, 9.2950, 'Tiko, South-West', 4.0750, 9.3600, NOW() + INTERVAL '3 hours', NULL, NULL, NOW() - INTERVAL '5 hours', NOW()),
  ('50000000-0000-4000-8000-000000000005', 'FL-2026-0005', 'Retail stock replenishment', 'PICKED_UP', '40000000-0000-4000-8000-000000000005', '20000000-0000-4000-8000-000000000003', '30000000-0000-4000-8000-000000000003', 'Buea Market', 4.1540, 9.2960, 'Muea, Buea', 4.1400, 9.2850, NOW() - INTERVAL '45 minutes', NOW() - INTERVAL '30 minutes', NULL, NOW() - INTERVAL '1 day', NOW()),
  ('50000000-0000-4000-8000-000000000006', 'FL-2026-0006', 'Electronics parcel', 'OUT_FOR_DELIVERY', '40000000-0000-4000-8000-000000000006', '20000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002', 'Buea Town', 4.1550, 9.2950, 'Limbe Mile 4', 4.0300, 9.2100, NOW() - INTERVAL '4 hours', NOW() - INTERVAL '3 hours', NULL, NOW() - INTERVAL '2 days', NOW()),
  ('50000000-0000-4000-8000-000000000007', 'FL-2026-0007', 'Restaurant supplies', 'FAILED', '40000000-0000-4000-8000-000000000007', '20000000-0000-4000-8000-000000000004', '30000000-0000-4000-8000-000000000008', 'Molyko, Buea', 4.1530, 9.2920, 'Bokwaongo, Buea', 4.1450, 9.3100, NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days' + INTERVAL '25 minutes', NULL, NOW() - INTERVAL '7 days', NOW()),
  ('50000000-0000-4000-8000-000000000008', 'FL-2026-0008', 'Personal package', 'CANCELLED', '40000000-0000-4000-8000-000000000008', NULL, NULL, 'Buea Central', 4.1550, 9.2950, 'Limbe Town', 4.0200, 9.2000, NOW() - INTERVAL '2 days', NULL, NULL, NOW() - INTERVAL '4 days', NOW()),
  ('50000000-0000-4000-8000-000000000009', 'FL-2026-0009', 'Construction materials', 'DELIVERED', '40000000-0000-4000-8000-000000000009', '20000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 'Buea Industrial Area', 4.1600, 9.3050, 'Mutengene, South-West', 4.0910, 9.3060, NOW() - INTERVAL '8 days', NOW() - INTERVAL '8 days' + INTERVAL '15 minutes', NOW() - INTERVAL '8 days' + INTERVAL '3 hours', NOW() - INTERVAL '10 days', NOW()),
  ('50000000-0000-4000-8000-000000000010', 'FL-2026-0010', 'Documents and stationery', 'PENDING', '40000000-0000-4000-8000-000000000010', NULL, NULL, 'Molyko, Buea', 4.1530, 9.2920, 'Great Soppo, Buea', 4.1590, 9.3000, NOW() + INTERVAL '2 days', NULL, NULL, NOW() - INTERVAL '1 hour', NOW()),
  ('50000000-0000-4000-8000-000000000011', 'FL-2026-0011', 'Food distribution', 'ASSIGNED', '40000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000003', '30000000-0000-4000-8000-000000000007', 'Buea Market', 4.1540, 9.2960, 'Mile 16, Buea', 4.1650, 9.3150, NOW() + INTERVAL '6 hours', NULL, NULL, NOW() - INTERVAL '2 hours', NOW()),
  ('50000000-0000-4000-8000-000000000012', 'FL-2026-0012', 'Pharmacy order', 'DELIVERED', '40000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002', 'Buea Town', 4.1550, 9.2950, 'Tiko, South-West', 4.0750, 9.3600, NOW() - INTERVAL '20 days', NOW() - INTERVAL '20 days' + INTERVAL '30 minutes', NOW() - INTERVAL '20 days' + INTERVAL '4 hours', NOW() - INTERVAL '22 days', NOW());

-- TRACKING HISTORY
INSERT INTO "TrackingRecord"
  ("id", "deliveryId", "eventType", "latitude", "longitude", "location", "notes", "recordedAt")
VALUES
  ('60000000-0000-4000-8000-000000000001', '50000000-0000-4000-8000-000000000001', 'PICKED_UP', 4.1530, 9.2920, 'Molyko, Buea', 'Package collected from sender', NOW() - INTERVAL '12 days' + INTERVAL '20 minutes'),
  ('60000000-0000-4000-8000-000000000002', '50000000-0000-4000-8000-000000000001', 'IN_TRANSIT', 4.1560, 9.2960, 'Buea Town', 'Driver is on the way', NOW() - INTERVAL '12 days' + INTERVAL '1 hour'),
  ('60000000-0000-4000-8000-000000000003', '50000000-0000-4000-8000-000000000001', 'DELIVERED', 4.1590, 9.3000, 'Great Soppo, Buea', 'Delivered to recipient', NOW() - INTERVAL '12 days' + INTERVAL '2 hours'),
  ('60000000-0000-4000-8000-000000000004', '50000000-0000-4000-8000-000000000002', 'PICKED_UP', 4.1600, 9.3100, 'Mile 17, Buea', 'Medical supplies collected', NOW() - INTERVAL '90 minutes'),
  ('60000000-0000-4000-8000-000000000005', '50000000-0000-4000-8000-000000000002', 'IN_TRANSIT', 4.1300, 9.3080, 'Buea - Mutengene Road', 'Shipment is moving towards destination', NOW() - INTERVAL '30 minutes'),
  ('60000000-0000-4000-8000-000000000006', '50000000-0000-4000-8000-000000000005', 'PICKED_UP', 4.1540, 9.2960, 'Buea Market', 'Stock collected', NOW() - INTERVAL '30 minutes'),
  ('60000000-0000-4000-8000-000000000007', '50000000-0000-4000-8000-000000000006', 'OUT_FOR_DELIVERY', 4.0300, 9.2100, 'Limbe Mile 4', 'Courier is approaching destination', NOW() - INTERVAL '15 minutes'),
  ('60000000-0000-4000-8000-000000000008', '50000000-0000-4000-8000-000000000007', 'EXCEPTION', 4.1450, 9.3100, 'Bokwaongo, Buea', 'Recipient unavailable; delivery attempt failed', NOW() - INTERVAL '5 days'),
  ('60000000-0000-4000-8000-000000000009', '50000000-0000-4000-8000-000000000009', 'PICKED_UP', 4.1600, 9.3050, 'Buea Industrial Area', 'Materials loaded', NOW() - INTERVAL '8 days' + INTERVAL '15 minutes'),
  ('60000000-0000-4000-8000-000000000010', '50000000-0000-4000-8000-000000000009', 'DELIVERED', 4.0910, 9.3060, 'Mutengene, South-West', 'Delivery completed successfully', NOW() - INTERVAL '8 days' + INTERVAL '3 hours'),
  ('60000000-0000-4000-8000-000000000011', '50000000-0000-4000-8000-000000000012', 'PICKED_UP', 4.1550, 9.2950, 'Buea Town', 'Pharmacy order collected', NOW() - INTERVAL '20 days' + INTERVAL '30 minutes'),
  ('60000000-0000-4000-8000-000000000012', '50000000-0000-4000-8000-000000000012', 'DELIVERED', 4.0750, 9.3600, 'Tiko, South-West', 'Order delivered', NOW() - INTERVAL '20 days' + INTERVAL '4 hours');

-- NOTIFICATIONS
INSERT INTO "Notification"
  ("id", "userId", "deliveryId", "title", "message", "type", "channel", "status", "readAt", "createdAt", "updatedAt")
VALUES
  ('70000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000004', '50000000-0000-4000-8000-000000000001', 'Delivery completed', 'Delivery FL-2026-0001 was completed successfully.', 'DELIVERY_UPDATE', 'IN_APP', 'READ', NOW() - INTERVAL '11 days', NOW() - INTERVAL '12 days', NOW()),
  ('70000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000005', '50000000-0000-4000-8000-000000000002', 'New delivery assigned', 'You have been assigned delivery FL-2026-0002.', 'ASSIGNMENT', 'IN_APP', 'SENT', NULL, NOW() - INTERVAL '1 day', NOW()),
  ('70000000-0000-4000-8000-000000000003', '10000000-0000-4000-8000-000000000003', '50000000-0000-4000-8000-000000000003', 'New delivery request', 'A new delivery request FL-2026-0003 is awaiting assignment.', 'ALERT', 'EMAIL', 'PENDING', NULL, NOW() - INTERVAL '3 hours', NOW()),
  ('70000000-0000-4000-8000-000000000004', '10000000-0000-4000-8000-000000000002', '50000000-0000-4000-8000-000000000004', 'Delivery assigned', 'Delivery FL-2026-0004 has been assigned to a driver and vehicle.', 'ASSIGNMENT', 'IN_APP', 'READ', NOW() - INTERVAL '4 hours', NOW() - INTERVAL '5 hours', NOW()),
  ('70000000-0000-4000-8000-000000000005', '10000000-0000-4000-8000-000000000006', '50000000-0000-4000-8000-000000000006', 'Delivery update', 'Delivery FL-2026-0006 is now out for delivery.', 'DELIVERY_UPDATE', 'SMS', 'SENT', NULL, NOW() - INTERVAL '15 minutes', NOW()),
  ('70000000-0000-4000-8000-000000000006', '10000000-0000-4000-8000-000000000001', NULL, 'Welcome to FleetOps', 'Your FleetOps administration account is ready.', 'SYSTEM', 'IN_APP', 'READ', NOW() - INTERVAL '100 days', NOW() - INTERVAL '120 days', NOW()),
  ('70000000-0000-4000-8000-000000000007', '10000000-0000-4000-8000-000000000007', '50000000-0000-4000-8000-000000000007', 'Delivery exception', 'Delivery FL-2026-0007 could not be completed. Review the tracking history.', 'ALERT', 'EMAIL', 'FAILED', NULL, NOW() - INTERVAL '5 days', NOW()),
  ('70000000-0000-4000-8000-000000000008', '10000000-0000-4000-8000-000000000008', NULL, 'System maintenance', 'A scheduled maintenance window is planned for this weekend.', 'SYSTEM', 'IN_APP', 'PENDING', NULL, NOW() - INTERVAL '2 hours', NOW()),
  ('70000000-0000-4000-8000-000000000009', '10000000-0000-4000-8000-000000000003', '50000000-0000-4000-8000-000000000009', 'Delivery completed', 'Delivery FL-2026-0009 has been marked as delivered.', 'DELIVERY_UPDATE', 'IN_APP', 'SENT', NULL, NOW() - INTERVAL '8 days', NOW()),
  ('70000000-0000-4000-8000-000000000010', '10000000-0000-4000-8000-000000000002', NULL, 'Fleet status alert', 'One vehicle is currently marked out of service.', 'ALERT', 'IN_APP', 'PENDING', NULL, NOW() - INTERVAL '1 hour', NOW());

COMMIT;
