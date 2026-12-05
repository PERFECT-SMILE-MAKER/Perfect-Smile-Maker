-- =====================================================================
-- PERFECT SMILE MAKER (PSM)
-- Migration: add appointment.cancellation_notes (SCRUM-62)
-- Target: MySQL 8.0
--
-- backend/src/routes/appointments.js reads and writes
-- appointment.cancellation_notes, but the column was never created.
-- Without it GET /api/appointments, GET /api/appointments/details/:id
-- and PATCH /api/appointments/:id/status fail with
-- "Unknown column 'a.cancellation_notes'" (HTTP 500).
--
-- Apply ONCE to the existing database (local and Azure).
-- BACK UP THE DATABASE FIRST.
-- Existing rows are kept; the new column is NULL for them.
-- =====================================================================

USE `psm_db`;   -- change to your Azure database name if different

ALTER TABLE `appointment`
    ADD COLUMN `cancellation_notes` text
        CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
        AFTER `cancellation_reason_id`;

-- Verify:
-- SHOW COLUMNS FROM `appointment` LIKE 'cancellation_notes';
