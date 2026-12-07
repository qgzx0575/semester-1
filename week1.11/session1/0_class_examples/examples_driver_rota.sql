-- ======================================================================
--
-- Run one query at a time. The anomaly queries change data, so use the copy!
-- ======================================================================

PRAGMA foreign_keys = ON;
.headers on
.mode column


-- ======================================================================
-- NORMALISATION
-- ======================================================================

-- ----------------------------------------------------------------------
-- Slide 15: Break the rota
-- Look at the table first. Key: (driver_id, shift_date).
-- What do you notice is repeated?
-- ----------------------------------------------------------------------

SELECT * FROM driver_rota;


-- These change data. Rebuild copy_for_breaking.db afterwards to reset it.

-- Update anomaly: change Dan's number on one row only...
UPDATE driver_rota
SET mgr_phone = '0113 496 0999'
WHERE driver_id = 3 AND shift_date = '2026-12-01';

-- ...then ask the table for Dan's number. Two answers.
SELECT DISTINCT mgr_phone
FROM driver_rota
WHERE zone_manager = 'Dan Okafor';

-- Insert anomaly: a new driver with no shifts yet.
-- Fails: NOT NULL constraint failed: driver_rota.shift_date
INSERT INTO driver_rota (driver_id, driver_name)
VALUES (9, 'Leo Grant');

-- Delete anomaly: cancel Amira's only shift...
DELETE FROM driver_rota
WHERE driver_id = 7;

-- ...and her phone and vehicle are gone too. No rows.
SELECT driver_phone, vehicle_reg
FROM driver_rota
WHERE driver_name = 'Amira Haddad';


-- ----------------------------------------------------------------------
-- Slide 19: First normal form
-- zones_covered holds a list, so searching it needs LIKE, which is fragile:
-- "Hyde Park North" would match too.
-- ----------------------------------------------------------------------

SELECT DISTINCT driver_name
FROM driver_rota
WHERE zones_covered LIKE '%Hyde Park%';


-- ----------------------------------------------------------------------
-- Slides 22 and 23: Normalise it together (optional live build)
-- The six tables from the model answer (slide 23). They can go in the
-- same database: none of the names clash with driver_rota. Each anomaly is gone:
--   * Dan's phone is stored once, in zone_managers
--   * Leo can go in drivers with no shift
--   * deleting Amira's shift leaves her in drivers
-- ----------------------------------------------------------------------

CREATE TABLE zone_managers (
    manager_id  INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    phone       TEXT
);

CREATE TABLE zones (
    zone        TEXT PRIMARY KEY,
    manager_id  INTEGER NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES zone_managers(manager_id)
);

CREATE TABLE vehicles (
    vehicle_reg   TEXT PRIMARY KEY,
    vehicle_type  TEXT NOT NULL
);

CREATE TABLE drivers (
    driver_id     INTEGER PRIMARY KEY,
    driver_name   TEXT NOT NULL,
    driver_phone  TEXT,
    vehicle_reg   TEXT,
    FOREIGN KEY (vehicle_reg) REFERENCES vehicles(vehicle_reg)
);

-- One row per shift: the only facts that need the whole key
CREATE TABLE shifts (
    driver_id   INTEGER NOT NULL,
    shift_date  TEXT NOT NULL,
    zone        TEXT NOT NULL,
    PRIMARY KEY (driver_id, shift_date),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
    FOREIGN KEY (zone)      REFERENCES zones(zone)
);

-- Replaces the zones_covered list: one row per driver and zone (1NF)
CREATE TABLE driver_zones (
    driver_id  INTEGER NOT NULL,
    zone       TEXT NOT NULL,
    PRIMARY KEY (driver_id, zone),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
    FOREIGN KEY (zone)      REFERENCES zones(zone)
);

-- Leo can now be added with no shift
INSERT INTO drivers (driver_id, driver_name) VALUES (9, 'Leo Grant');
