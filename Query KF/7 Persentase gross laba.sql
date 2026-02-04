SELECT
  transaction_id,
  price AS actual_price,
  CASE
    WHEN price <= 50000 THEN 0.10
    WHEN price > 50000 AND price <= 100000 THEN 0.15
    WHEN price > 100000 AND price <= 300000 THEN 0.20
    WHEN price > 300000 AND price <= 500000 THEN 0.25
    ELSE 0.30
  END AS persentase_gross_laba
FROM `rakamin-kf-analytics-486401.kimia_farma.kf_final_transaction`;
