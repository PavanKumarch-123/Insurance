-- Self-contained table for query_sql_db (Insurance Fraud use case, synthetic data)
DROP TABLE IF EXISTS historical_fraud_patterns;
CREATE TABLE historical_fraud_patterns (
    pattern_id TEXT PRIMARY KEY,
    fraud_type TEXT,
    embedding_text TEXT,
    risk_level TEXT
);
INSERT INTO historical_fraud_patterns VALUES ('PAT001', 'Staged Accident', 'Multiple policyholders used the same repair garage, identical accident descriptions, and shared device fingerprints.', 'HIGH');
INSERT INTO historical_fraud_patterns VALUES ('PAT002', 'Medical Billing Fraud', 'Claims contain duplicate hospital invoices, inflated treatment costs, and repeated providers.', 'HIGH');
INSERT INTO historical_fraud_patterns VALUES ('PAT003', 'Identity Fraud', 'Different customers submitted claims from the same mobile device and bank account.', 'HIGH');
INSERT INTO historical_fraud_patterns VALUES ('PAT004', 'Organized Fraud Ring', 'Several claims share provider, payout account, witness names, and filing location.', 'CRITICAL');
INSERT INTO historical_fraud_patterns VALUES ('PAT005', 'Low Risk Claim', 'Small claim with unique provider, device, and no prior fraud history.', 'LOW');
INSERT INTO historical_fraud_patterns VALUES ('PAT006', 'Phantom Medical Treatment', 'Billing for treatments or diagnostic scans that were never rendered by the provider facility.', 'HIGH');
INSERT INTO historical_fraud_patterns VALUES ('PAT007', 'Device Velocity Anomaly', 'Multiple claims submitted within minutes using identical hardware fingerprints and IP subnets.', 'CRITICAL');
INSERT INTO historical_fraud_patterns VALUES ('PAT008', 'Recycled Bank Account Payout', 'Different policyholder names routing settlement payouts into identical bank account numbers.', 'CRITICAL');
INSERT INTO historical_fraud_patterns VALUES ('PAT009', 'Inflated Property Loss', 'Exaggerated inventory replacement claims backed by fabricated purchase receipts.', 'MEDIUM');
INSERT INTO historical_fraud_patterns VALUES ('PAT010', 'Syndicate Towing Ring', 'Unreasonable towing and vehicle storage fees charged by affiliated collusion garages.', 'HIGH');
