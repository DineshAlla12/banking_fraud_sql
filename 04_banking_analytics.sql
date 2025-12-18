PRAGMA foreign_keys = ON;

------------------------------------------------------------
-- Q1) Total transactions + total spend per customer
------------------------------------------------------------
SELECT c.customer_id,
       c.full_name,
       COUNT(t.txn_id) AS total_txns,
       ROUND(SUM(CASE WHEN t.direction='debit' THEN t.amount ELSE 0 END), 2) AS total_spend
FROM customers c
JOIN accounts a ON a.customer_id = c.customer_id
LEFT JOIN transactions t ON t.account_id = a.account_id AND t.status='approved'
GROUP BY c.customer_id, c.full_name
ORDER BY total_spend DESC;

------------------------------------------------------------
-- Q2) Top 5 merchants by total spend
------------------------------------------------------------
SELECT m.merchant_name,
       m.category,
       m.risk_level,
       ROUND(SUM(t.amount), 2) AS total_spend,
       COUNT(*) AS txn_count
FROM transactions t
JOIN merchants m ON t.merchant_id = m.merchant_id
WHERE t.status='approved' AND t.direction='debit'
GROUP BY m.merchant_id, m.merchant_name, m.category, m.risk_level
ORDER BY total_spend DESC
LIMIT 5;

------------------------------------------------------------
-- Q3) Accounts with most fraud alerts
------------------------------------------------------------
SELECT t.account_id,
       COUNT(*) AS alert_count
FROM fraud_alerts fa
JOIN transactions t ON fa.txn_id = t.txn_id
GROUP BY t.account_id
ORDER BY alert_count DESC;

------------------------------------------------------------
-- Q4) Fraud alerts by rule (how often each rule triggers)
------------------------------------------------------------
SELECT rule_name,
       severity,
       COUNT(*) AS alerts
FROM fraud_alerts
GROUP BY rule_name, severity
ORDER BY alerts DESC;

------------------------------------------------------------
-- Q5) Daily spend trend (approved debits)
------------------------------------------------------------
SELECT date(txn_ts) AS day,
       ROUND(SUM(amount), 2) AS total_spend,
       COUNT(*) AS txn_count
FROM transactions
WHERE status='approved' AND direction='debit'
GROUP BY day
ORDER BY day;

------------------------------------------------------------
-- Q6) Decline rate (approved vs declined)
------------------------------------------------------------
SELECT status,
       COUNT(*) AS txn_count
FROM transactions
GROUP BY status
ORDER BY txn_count DESC;
