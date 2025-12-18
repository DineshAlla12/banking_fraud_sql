PRAGMA foreign_keys = ON;

-- Start fresh (so you can re-run rules anytime)
DELETE FROM fraud_alerts;

------------------------------------------------------------
-- RULE 1: High-risk merchant + high amount (>= 800)
------------------------------------------------------------
INSERT INTO fraud_alerts (txn_id, rule_name, severity, created_at, notes)
SELECT t.txn_id,
       'HIGH_RISK_MERCHANT_HIGH_AMOUNT' AS rule_name,
       'high' AS severity,
       datetime('now') AS created_at,
       'High-risk merchant and large amount' AS notes
FROM transactions t
JOIN merchants m ON t.merchant_id = m.merchant_id
WHERE m.risk_level = 'high'
  AND t.amount >= 800
  AND t.status = 'approved';

------------------------------------------------------------
-- RULE 2: Velocity rule (3+ card txns within 10 minutes)
-- Same account, approved card transactions
------------------------------------------------------------
INSERT INTO fraud_alerts (txn_id, rule_name, severity, created_at, notes)
WITH card_txns AS (
  SELECT txn_id, account_id, txn_ts
  FROM transactions
  WHERE txn_type = 'card' AND status = 'approved'
),
flagged AS (
  SELECT a1.txn_id
  FROM card_txns a1
  JOIN card_txns a2
    ON a1.account_id = a2.account_id
   AND a2.txn_ts BETWEEN datetime(a1.txn_ts, '-10 minutes') AND a1.txn_ts
  GROUP BY a1.txn_id
  HAVING COUNT(*) >= 3
)
SELECT t.txn_id,
       'CARD_VELOCITY_3_IN_10_MIN' AS rule_name,
       'medium' AS severity,
       datetime('now') AS created_at,
       '3+ card txns in 10 minutes (same account)' AS notes
FROM transactions t
JOIN flagged f ON t.txn_id = f.txn_id;

------------------------------------------------------------
-- VIEW: Show alerts with transaction + merchant details
------------------------------------------------------------
SELECT a.alert_id,
       a.rule_name,
       a.severity,
       t.txn_id,
       t.txn_ts,
       t.amount,
       t.account_id,
       COALESCE(m.merchant_name, 'N/A') AS merchant_name,
       COALESCE(m.risk_level, 'N/A') AS merchant_risk
FROM fraud_alerts a
JOIN transactions t ON a.txn_id = t.txn_id
LEFT JOIN merchants m ON t.merchant_id = m.merchant_id
ORDER BY a.severity DESC, t.txn_ts;
