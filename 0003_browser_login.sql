CREATE TABLE IF NOT EXISTS stockline_enrollment (
  id INTEGER PRIMARY KEY CHECK(id=1),
  salt TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS stockline_owner_auth (
  id INTEGER PRIMARY KEY CHECK(id=1),
  salt TEXT NOT NULL,
  pepper TEXT NOT NULL,
  verifier TEXT NOT NULL,
  session_key TEXT NOT NULL
);
