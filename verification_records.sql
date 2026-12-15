-- Self-contained table for query_sql_db (Insurance Fraud use case, synthetic data)
DROP TABLE IF EXISTS verification_records;
CREATE TABLE verification_records (
    claim_id TEXT PRIMARY KEY,
    customer_exists INTEGER DEFAULT 1,
    provider_verified INTEGER DEFAULT 1,
    policy_active INTEGER DEFAULT 1,
    previous_claims INTEGER DEFAULT 0,
    previous_fraud INTEGER DEFAULT 0,
    bank_account_verified INTEGER DEFAULT 1,
    device_reuse_count INTEGER DEFAULT 0,
    shared_bank_count INTEGER DEFAULT 0,
    shared_address_count INTEGER DEFAULT 0,
    provider_risk TEXT DEFAULT 'Low',
    verification_summary TEXT
);
INSERT INTO verification_records VALUES ('CLM0001', 1, 1, 1, 5, 1, 1, 3, 3, 3, 'High', 'Device DEV001 reused across 3 claims; bank BANK001 shared by 3 policyholders; address ADDR001 shared by 3 claims; provider PROV002 flagged.');
INSERT INTO verification_records VALUES ('CLM0002', 1, 1, 1, 7, 2, 1, 2, 3, 3, 'High', 'Provider PROV001 appears in 4 claims; bank BANK002 shared by 3 policyholders; address ADDR002 shared by 3 claims.');
INSERT INTO verification_records VALUES ('CLM0003', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Unique device, bank account, and address. No prior fraud history.');
INSERT INTO verification_records VALUES ('CLM0004', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'Device DEV001 reused across 3 claims; bank BANK001 shared; address ADDR001 shared; 8 prior claims, 3 fraud cases on record.');
INSERT INTO verification_records VALUES ('CLM0005', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record. No shared entities detected.');
INSERT INTO verification_records VALUES ('CLM0006', 1, 1, 1, 9, 2, 1, 2, 3, 3, 'High', 'Provider PROV001 appears in 4 claims; bank BANK002 shared; address ADDR002 shared; 9 prior claims, 2 fraud cases.');
INSERT INTO verification_records VALUES ('CLM0007', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record. Unique device and bank account.');
INSERT INTO verification_records VALUES ('CLM0008', 1, 1, 1, 6, 1, 1, 3, 3, 3, 'Medium', 'Device DEV001 shared; bank BANK001 shared; address ADDR001 shared; 6 prior claims, 1 fraud case.');
INSERT INTO verification_records VALUES ('CLM0009', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record. No shared entities.');
INSERT INTO verification_records VALUES ('CLM0010', 1, 1, 1, 10, 4, 1, 2, 3, 3, 'High', 'Provider PROV001 appears in 4 claims; bank BANK002 shared; address ADDR002 shared; 10 prior claims, 4 fraud cases — highest risk in dataset.');
INSERT INTO verification_records VALUES ('CLM0011', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record. No shared entities.');
INSERT INTO verification_records VALUES ('CLM0012', 1, 1, 1, 6, 2, 1, 3, 3, 3, 'High', 'Device DEV001 reused; bank BANK001 shared; address ADDR001 shared.');
INSERT INTO verification_records VALUES ('CLM0013', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record. Unique device.');
INSERT INTO verification_records VALUES ('CLM0014', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record. Unique bank account.');
INSERT INTO verification_records VALUES ('CLM0015', 1, 1, 1, 5, 1, 1, 2, 3, 3, 'High', 'Provider PROV001 appears in multiple claims; shared bank account.');
INSERT INTO verification_records VALUES ('CLM0016', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0017', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0018', 1, 1, 1, 7, 3, 1, 3, 3, 3, 'High', 'Device DEV001 reused; bank BANK001 shared.');
INSERT INTO verification_records VALUES ('CLM0019', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0020', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0021', 1, 1, 1, 8, 2, 1, 2, 3, 3, 'High', 'Provider PROV001 billing anomaly.');
INSERT INTO verification_records VALUES ('CLM0022', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0023', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0024', 1, 1, 1, 9, 4, 1, 3, 3, 3, 'High', 'Shared bank account payout flag.');
INSERT INTO verification_records VALUES ('CLM0025', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0026', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0027', 1, 1, 1, 6, 2, 1, 2, 3, 3, 'High', 'Inflated medical invoices.');
INSERT INTO verification_records VALUES ('CLM0028', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0029', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0030', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'High risk provider network link.');
INSERT INTO verification_records VALUES ('CLM0031', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0032', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0033', 1, 1, 1, 5, 1, 1, 2, 3, 3, 'High', 'Staged accident pattern match.');
INSERT INTO verification_records VALUES ('CLM0034', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0035', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0036', 1, 1, 1, 7, 2, 1, 3, 3, 3, 'High', 'Organized syndicate device reuse.');
INSERT INTO verification_records VALUES ('CLM0037', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0038', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0039', 1, 1, 1, 9, 3, 1, 2, 3, 3, 'High', 'Inflated surgical fees.');
INSERT INTO verification_records VALUES ('CLM0040', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0041', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0042', 1, 1, 1, 10, 4, 1, 3, 3, 3, 'High', 'High frequency claim submitter.');
INSERT INTO verification_records VALUES ('CLM0043', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0044', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0045', 1, 1, 1, 6, 1, 1, 2, 3, 3, 'High', 'Multiple claims connected to PROV001.');
INSERT INTO verification_records VALUES ('CLM0046', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0047', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0048', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'Syndicate banking address link.');
INSERT INTO verification_records VALUES ('CLM0049', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0050', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0051', 1, 1, 1, 7, 2, 1, 2, 3, 3, 'High', 'Phantom billing ring suspect.');
INSERT INTO verification_records VALUES ('CLM0052', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0053', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0054', 1, 1, 1, 9, 3, 1, 3, 3, 3, 'High', 'Suspicious bodily injury repeat.');
INSERT INTO verification_records VALUES ('CLM0055', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0056', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0057', 1, 1, 1, 6, 1, 1, 2, 3, 3, 'High', 'Shared bank account payout flag.');
INSERT INTO verification_records VALUES ('CLM0058', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0059', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0060', 1, 1, 1, 10, 4, 1, 3, 3, 3, 'High', 'Total loss claim staged incident.');
INSERT INTO verification_records VALUES ('CLM0061', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0062', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0063', 1, 1, 1, 5, 1, 1, 2, 3, 3, 'High', 'Duplicate clinic bill submission.');
INSERT INTO verification_records VALUES ('CLM0064', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0065', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0066', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'Cross-policy shared device match.');
INSERT INTO verification_records VALUES ('CLM0067', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0068', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0069', 1, 1, 1, 7, 2, 1, 2, 3, 3, 'High', 'High risk provider network link.');
INSERT INTO verification_records VALUES ('CLM0070', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0071', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0072', 1, 1, 1, 9, 4, 1, 3, 3, 3, 'High', 'Recycled bank account fraud pattern.');
INSERT INTO verification_records VALUES ('CLM0073', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0074', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0075', 1, 1, 1, 6, 1, 1, 2, 3, 3, 'High', 'Inflated medical invoices.');
INSERT INTO verification_records VALUES ('CLM0076', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0077', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0078', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'Organized fraud ring cluster.');
INSERT INTO verification_records VALUES ('CLM0079', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0080', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0081', 1, 1, 1, 7, 2, 1, 2, 3, 3, 'High', 'Repeated provider billing anomaly.');
INSERT INTO verification_records VALUES ('CLM0082', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0083', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0084', 1, 1, 1, 9, 3, 1, 3, 3, 3, 'High', 'Device reuse velocity alert.');
INSERT INTO verification_records VALUES ('CLM0085', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0086', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0087', 1, 1, 1, 6, 1, 1, 2, 3, 3, 'High', 'Staged medical claim ring.');
INSERT INTO verification_records VALUES ('CLM0088', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0089', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0090', 1, 1, 1, 10, 4, 1, 3, 3, 3, 'High', 'Shared address and bank account link.');
INSERT INTO verification_records VALUES ('CLM0091', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0092', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0093', 1, 1, 1, 5, 1, 1, 2, 3, 3, 'High', 'Multiple claims connected to PROV001.');
INSERT INTO verification_records VALUES ('CLM0094', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0095', 1, 1, 1, 2, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0096', 1, 1, 1, 8, 3, 1, 3, 3, 3, 'High', 'Syndicate network ring match.');
INSERT INTO verification_records VALUES ('CLM0097', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0098', 1, 1, 1, 1, 0, 1, 0, 0, 0, 'Low', 'Clean record.');
INSERT INTO verification_records VALUES ('CLM0099', 1, 1, 1, 7, 2, 1, 2, 3, 3, 'High', 'Phantom treatment invoice suspect.');
INSERT INTO verification_records VALUES ('CLM0100', 1, 1, 1, 0, 0, 1, 0, 0, 0, 'Low', 'Clean record minor fender repair.');
