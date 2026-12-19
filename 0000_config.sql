CREATE TABLE IF NOT EXISTS stockline_config (
  owner_id TEXT PRIMARY KEY,
  token TEXT NOT NULL,
  generation TEXT NOT NULL,
  updated_at INTEGER NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS stockline_rate (
  owner_id TEXT PRIMARY KEY,
  minute INTEGER NOT NULL,
  used INTEGER NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS stockline_settings (
  owner_id TEXT PRIMARY KEY,
  data TEXT NOT NULL,
  rev INTEGER NOT NULL
);
