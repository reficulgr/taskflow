-- Migration: lifecycle status on collections (initiatives & projects).
-- Run once on the live DB via phpMyAdmin.
-- Values: active | paused | completed | abandoned. Existing rows default to 'active'.
-- A non-active collection (or any non-active ancestor) excludes its tasks from next-up.

ALTER TABLE collections ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'active' AFTER type;
