-- Manual per-day calorie-target adjustment (signed kcal; negative lowers
-- the day's budget, positive raises it). The mirror image of the cardio
-- eat-back column (0027): stored on the history row, read by calBudgetFor.
-- Run with: wrangler d1 execute calorie --remote --file=migrations/0029_add_target_adjustment.sql
ALTER TABLE history ADD COLUMN target_adjustment INTEGER;
