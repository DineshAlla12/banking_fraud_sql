PRAGMA foreign_keys = ON;

-- Clean old demo data (safe order because of foreign keys)
DELETE FROM fraud_alerts;
DELETE FROM transactions;
DELETE FROM merchants;
DELETE FROM accounts;
DELETE FROM customers;

-- 1) Customers
INSERT INTO customers (customer_id, full_name, email, phone, created_at) VALUES
(1,'Ava Johnson','ava@mail.com','+1-555-101','2025-01-05'),
(2,'Noah Patel','noah@mail.com','+1-555-102','2025-02-11'),
(3,'Mia Chen','mia@mail.com','+1-555-103','2025-03-09');

-- 2) Accounts (customer_id must exist in customers)
INSERT INTO accounts (account_id, customer_id, account_type, opened_at, status) VALUES
(1,1,'checking','2025-01-06','active'),
(2,1,'credit','2025-01-07','active'),
(3,2,'checking','2025-02-12','active'),
(4,3,'checking','2025-03-10','active');

-- 3) Merchants
INSERT INTO merchants (merchant_id, merchant_name, category, risk_level) VALUES
(1,'FreshMart','groceries','low'),
(2,'SkyTravel','travel','medium'),
(3,'QuickCash ATM','atm','medium'),
(4,'CoinX','crypto','high'),
(5,'NightOwl Electronics','electronics','high');

-- 4) Transactions (account_id must exist; merchant_id can be NULL but we are using real merchants)
INSERT INTO transactions (txn_id, account_id, merchant_id, txn_ts, txn_type, direction, amount, status, city, country, device_id) VALUES
(1,1,1,'2025-12-01 09:10:00','card','debit',32.40,'approved','New York','US','dev_a1'),
(2,1,1,'2025-12-01 09:15:00','card','debit',28.10,'approved','New York','US','dev_a1'),
(3,1,4,'2025-12-01 09:18:00','card','debit',950.00,'approved','New York','US','dev_a1'),
(4,2,2,'2025-12-02 18:05:00','card','debit',420.00,'approved','Boston','US','dev_a2'),
(5,2,5,'2025-12-02 18:10:00','card','debit',1100.00,'approved','Boston','US','dev_a2'),
(6,3,1,'2025-12-03 08:05:00','card','debit',15.00,'approved','Chicago','US','dev_b1'),
(7,3,3,'2025-12-03 08:40:00','atm','debit',300.00,'approved','Chicago','US','dev_b1'),
(8,3,3,'2025-12-03 08:43:00','atm','debit',300.00,'approved','Chicago','US','dev_b1'),
(9,4,1,'2025-12-04 12:10:00','card','debit',12.00,'approved','San Jose','US','dev_c1'),
(10,4,4,'2025-12-04 12:12:00','card','debit',1200.00,'approved','San Jose','US','dev_c1');

-- Quick check counts (you SHOULD see numbers > 0)
SELECT 'customers' AS table_name, COUNT(*) AS rows FROM customers
UNION ALL SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL SELECT 'merchants', COUNT(*) FROM merchants
UNION ALL SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL SELECT 'fraud_alerts', COUNT(*) FROM fraud_alerts;

