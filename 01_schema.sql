PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS customers (
  customer_id INTEGER PRIMARY KEY,
  full_name   TEXT NOT NULL,
  email       TEXT UNIQUE,
  phone       TEXT,
  created_at  TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS accounts (
  account_id   INTEGER PRIMARY KEY,
  customer_id  INTEGER NOT NULL,
  account_type TEXT NOT NULL,
  opened_at    TEXT NOT NULL,
  status       TEXT NOT NULL DEFAULT 'active',
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS merchants (
  merchant_id   INTEGER PRIMARY KEY,
  merchant_name TEXT NOT NULL,
  category      TEXT NOT NULL,
  risk_level    TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS transactions (
  txn_id      INTEGER PRIMARY KEY,
  account_id  INTEGER NOT NULL,
  merchant_id INTEGER,
  txn_ts      TEXT NOT NULL,
  txn_type    TEXT NOT NULL,
  direction   TEXT NOT NULL,
  amount      REAL NOT NULL CHECK (amount >= 0),
  status      TEXT NOT NULL,
  city        TEXT,
  country     TEXT,
  device_id   TEXT,
  FOREIGN KEY (account_id) REFERENCES accounts(account_id),
  FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id)
);

CREATE TABLE IF NOT EXISTS fraud_alerts (
  alert_id   INTEGER PRIMARY KEY,
  txn_id     INTEGER NOT NULL,
  rule_name  TEXT NOT NULL,
  severity   TEXT NOT NULL,
  created_at TEXT NOT NULL,
  notes      TEXT,
  FOREIGN KEY (txn_id) REFERENCES transactions(txn_id)
);

SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
