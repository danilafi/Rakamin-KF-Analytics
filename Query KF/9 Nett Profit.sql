SELECT
  transaction_id,
  price AS actual_price,
  discount_percentage,

  -- persentase gross laba
  CASE
    WHEN price <= 50000 THEN 0.10
    WHEN price <= 100000 THEN 0.15
    WHEN price <= 300000 THEN 0.20
    WHEN price <= 500000 THEN 0.25
    ELSE 0.30
  END AS persentase_gross_laba,

  -- nett sales
  price * (1 - discount_percentage / 100) AS nett_sales,

  -- nett profit
  (price * (1 - discount_percentage / 100)) *
  CASE
    WHEN price <= 50000 THEN 0.10
    WHEN price <= 100000 THEN 0.15
    WHEN price <= 300000 THEN 0.20
    WHEN price <= 500000 THEN 0.25
    ELSE 0.30
  END AS nett_profit

FROM `rakamin-kf-analytics-486401.kimia_farma.kf_final_transaction`;
