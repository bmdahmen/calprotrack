-- Split the single signed target_adjustment (0029, same day) into two
-- non-negative fields: target_adjust_up adds to the day's budget,
-- target_adjust_down subtracts from it. Carries over the one row that used
-- 0029 (2026-11-29, +300) into target_adjust_up, then drops the old column.
-- Run with: wrangler d1 execute calorie --remote --file=migrations/0030_add_target_up_down.sql
ALTER TABLE history ADD COLUMN target_adjust_up INTEGER;
ALTER TABLE history ADD COLUMN target_adjust_down INTEGER;
UPDATE history SET target_adjust_up = target_adjustment WHERE target_adjustment > 0;
UPDATE history SET target_adjust_down = -target_adjustment WHERE target_adjustment < 0;
ALTER TABLE history DROP COLUMN target_adjustment;
