CREATE OR REPLACE TABLE kimia_farma.kf_analytics AS
SELECT
  ft.transaction_id,
  ft.date,
  ft.branch_id,
  kc.branch_name,
  kc.kota,
  kc.provinsi,

  -- rating cabang (rata-rata rating transaksi per cabang)
  ROUND(AVG(ft.rating) OVER (PARTITION BY ft.branch_id), 2) AS rating_cabang,

  ft.customer_name,
  ft.product_id,
  p.product_name,

  ft.price AS actual_price,
  ft.discount_percentage,

  -- persentase gross laba
  CASE
    WHEN ft.price <= 50000 THEN 0.10
    WHEN ft.price <= 100000 THEN 0.15
    WHEN ft.price <= 300000 THEN 0.20
    WHEN ft.price <= 500000 THEN 0.25
    ELSE 0.30
  END AS persentase_gross_laba,

  -- nett sales
  ft.price * (1 - ft.discount_percentage / 100) AS nett_sales,

  -- nett profit
  (ft.price * (1 - ft.discount_percentage / 100)) *
  CASE
    WHEN ft.price <= 50000 THEN 0.10
    WHEN ft.price <= 100000 THEN 0.15
    WHEN ft.price <= 300000 THEN 0.20
    WHEN ft.price <= 500000 THEN 0.25
    ELSE 0.30
  END AS nett_profit,

  -- rating transaksi
  ft.rating AS rating_transaksi

FROM kimia_farma.kf_final_transaction ft
JOIN kimia_farma.kf_product p
  ON ft.product_id = p.product_id
JOIN kimia_farma.kf_kantor_cabang kc
  ON ft.branch_id = kc.branch_id;