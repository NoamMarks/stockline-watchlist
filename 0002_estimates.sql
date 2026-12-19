CREATE TABLE IF NOT EXISTS stockline_estimates (
  owner_id TEXT NOT NULL,
  symbol TEXT NOT NULL,
  year INTEGER NOT NULL,
  data TEXT NOT NULL,
  fetched_at INTEGER NOT NULL,
  PRIMARY KEY (owner_id, symbol)
);
