SELECT
  ft.branch_id,
  kc.branch_name,
  ROUND(AVG(ft.rating), 2) AS rating_cabang
FROM `rakamin-kf-analytics-486401.kimia_farma.kf_final_transaction` ft
JOIN `rakamin-kf-analytics-486401.kimia_farma.kf_kantor_cabang` kc
  ON ft.branch_id = kc.branch_id
GROUP BY
  ft.branch_id,
  kc.branch_name
ORDER BY rating_cabang DESC;
