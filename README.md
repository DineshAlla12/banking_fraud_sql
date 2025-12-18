# Banking Fraud Detection (SQL + SQLite)

A real-world SQL project that simulates banking transactions and generates fraud alerts using rule-based detection in SQLite.

## Files
- `01_schema.sql` — tables + relationships (customers, accounts, merchants, transactions, fraud_alerts)
- `02_seed.sql` — demo data
- `03_fraud_rules.sql` — fraud detection rules (alerts inserted into `fraud_alerts`)
- `04_banking_analytics.sql` — analysis queries and KPIs

## How to run (Terminal)
```bash
cd ~/Desktop/banking_fraud_sql
sqlite3 banking.db
.read 01_schema.sql
.read 02_seed.sql
.read 03_fraud_rules.sql
.read 04_banking_analytics.sql
.quit
