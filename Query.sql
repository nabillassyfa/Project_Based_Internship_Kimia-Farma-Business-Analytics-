CREATE OR REPLACE TABLE rakaminkfanalytics-486610.kimia_farma.kimia_farma_analysis AS SELECT t.transaction_id,
t.date, 
b.branch_id,
b.branch_name,
b.kota,
b.provinsi,
t.rating AS rating_cabang,
t.customer_name,
p.product_id,
p.product_name,
p.price AS actual_price,
t.discount_percentage,
CASE
WHEN p.price <= 50000 THEN 0.1
WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
WHEN p.price > 100000 AND p.price <= 300000 THEN 0.2
WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
ELSE 0.3
END AS presentase_gross_laba,
(p.price - (p.price * t.discount_percentage /100)) as nett_sales,
(p.price - (p.price * t.discount_percentage /100) * CASE
WHEN p.price <= 50000 THEN 0.1
WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
WHEN p.price > 100000 AND p.price <= 300000 THEN 0.2
WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
ELSE 0.3
END) AS nett_profit,
t.rating as rating_transaksi,

FROM rakaminkfanalytics-486610.kimia_farma.kf_final_transaction AS t JOIN rakaminkfanalytics-486610.kimia_farma.kf_kantor_cabang AS b ON t.branch_id = b.branch_id
JOIN rakaminkfanalytics-486610.kimia_farma.kf_product AS p ON t.product_id = p.product_id;
