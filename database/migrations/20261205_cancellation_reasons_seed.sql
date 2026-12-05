-- =====================================================================
-- PERFECT SMILE MAKER (PSM)
-- Seed: cancellation reasons used by the Manage status screen (SCRUM-62)
--
-- The app offers these reasons when cancelling an appointment. The
-- database schema requires a cancellation_reason_id for every cancelled
-- appointment, so each reason must exist in cancellation_reason.
-- Safe to run more than once (reason_name is unique).
-- =====================================================================

USE `psm_db`;   -- change to your Azure database name if different

INSERT INTO `cancellation_reason`
    (`reason_name`, `is_active`, `is_no_show`, `sort_order`)
VALUES
    ('Patient requested cancellation', 1, 0, 2),
    ('Clinic rescheduled',             1, 0, 3),
    ('Other',                          1, 0, 4)
ON DUPLICATE KEY UPDATE
    `is_active` = VALUES(`is_active`);
