SELECT
  transaction_id,
  price AS actual_price,
  discount_percentage,
  price * (1 - discount_percentage / 100) AS nett_sales
FROM `rakamin-kf-analytics-486401.kimia_farma.kf_final_transaction`;