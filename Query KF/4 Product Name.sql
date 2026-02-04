SELECT
  ft.transaction_id,
  ft.product_id,
  p.product_name
FROM `rakamin-kf-analytics-486401.kimia_farma.kf_final_transaction` ft
JOIN `rakamin-kf-analytics-486401.kimia_farma.kf_product` p
  ON ft.product_id = p.product_id;
