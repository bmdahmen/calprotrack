-- Inserted rest days: one-off rest days made from the Day tab. Each row
-- pauses the training cycle for that date; the cycle resumes the next day.
-- Run with: wrangler d1 execute calorie --remote --file=migrations/0028_add_rest_day_inserts.sql
CREATE TABLE IF NOT EXISTS rest_day_inserts (
  date TEXT NOT NULL,
  user_id TEXT NOT NULL,
  created_at TEXT,
  PRIMARY KEY(date, user_id)
);
