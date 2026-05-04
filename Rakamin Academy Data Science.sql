-- ============================================================
-- KIMIA FARMA - BIG DATA ANALYTICS FINAL TASK
-- Project   : Rakamin_KF_Analytics
-- Dataset   : kimia_farma
-- Author    : Big Data Analytics Intern
-- Deskripsi : Analisis Kinerja Bisnis Kimia Farma 2020-2023
-- ============================================================


-- ============================================================
-- STEP 1: IMPORT DATASET
-- (Dilakukan melalui BigQuery UI - Upload CSV ke dataset kimia_farma)
-- Tabel yang diimport:
--   1. kf_final_transaction
--   2. kf_inventory
--   3. kf_kantor_cabang
--   4. kf_product
-- ============================================================


-- ============================================================
-- STEP 2: MEMBUAT TABEL ANALISA
-- Tabel: kimia_farma.kf_analisa
-- Menggabungkan 4 tabel dengan kolom mandatory sesuai ketentuan
-- ============================================================

CREATE OR REPLACE TABLE `light-processor-492910-n7.kimia_farma.kf_analisa` AS
SELECT
    ft.transaction_id,
    ft.date,
    ft.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating AS rating_cabang,
    ft.customer_name,
    ft.product_id,
    p.product_name,
    p.price AS actual_price,
    ft.discount_percentage,
    CASE
        WHEN p.price <= 50000 THEN 0.10
        WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
        WHEN p.price > 100000 AND p.price <= 300000 THEN 0.20
        WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
        WHEN p.price > 500000 THEN 0.30
        ELSE 0.10
    END AS persentase_gross_laba,
    ROUND(p.price * (1 - ft.discount_percentage / 100), 2) AS nett_sales,
    ROUND(p.price * (1 - ft.discount_percentage / 100) *
        CASE
            WHEN p.price <= 50000 THEN 0.10
            WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
            WHEN p.price > 100000 AND p.price <= 300000 THEN 0.20
            WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
            WHEN p.price > 500000 THEN 0.30
            ELSE 0.10
        END, 2) AS nett_profit,
    ft.rating AS rating_transaksi
FROM `light-processor-492910-n7.kimia_farma.kf_final_transaction` AS ft
LEFT JOIN `light-processor-492910-n7.kimia_farma.kf_product` AS p
    ON ft.product_id = p.product_id
LEFT JOIN `light-processor-492910-n7.kimia_farma.kf_kantor_cabang` AS kc
    ON ft.branch_id = kc.branch_id
ORDER BY ft.date, ft.transaction_id;

CREATE OR REPLACE TABLE `light-processor-492910-n7.kimia_farma.kf_analisa` AS
SELECT *,
  CASE provinsi
    WHEN 'Aceh' THEN 'ID-AC'
    WHEN 'Sumatera Utara' THEN 'ID-SU'
    WHEN 'Sumatera Barat' THEN 'ID-SB'
    WHEN 'Riau' THEN 'ID-RI'
    WHEN 'Kepulauan Riau' THEN 'ID-KR'
    WHEN 'Jambi' THEN 'ID-JA'
    WHEN 'Sumatera Selatan' THEN 'ID-SS'
    WHEN 'Bangka Belitung' THEN 'ID-BB'
    WHEN 'Bengkulu' THEN 'ID-BE'
    WHEN 'Lampung' THEN 'ID-LA'
    WHEN 'DKI Jakarta' THEN 'ID-JK'
    WHEN 'Jawa Barat' THEN 'ID-JB'
    WHEN 'Banten' THEN 'ID-BT'
    WHEN 'Jawa Tengah' THEN 'ID-JT'
    WHEN 'DI Yogyakarta' THEN 'ID-YO'
    WHEN 'Jawa Timur' THEN 'ID-JI'
    WHEN 'Bali' THEN 'ID-BA'
    WHEN 'Nusa Tenggara Barat' THEN 'ID-NB'
    WHEN 'Nusa Tenggara Timur' THEN 'ID-NT'
    WHEN 'Kalimantan Barat' THEN 'ID-KB'
    WHEN 'Kalimantan Tengah' THEN 'ID-KT'
    WHEN 'Kalimantan Selatan' THEN 'ID-KS'
    WHEN 'Kalimantan Timur' THEN 'ID-KI'
    WHEN 'Kalimantan Utara' THEN 'ID-KU'
    WHEN 'Sulawesi Utara' THEN 'ID-SA'
    WHEN 'Gorontalo' THEN 'ID-GO'
    WHEN 'Sulawesi Tengah' THEN 'ID-ST'
    WHEN 'Sulawesi Barat' THEN 'ID-SR'
    WHEN 'Sulawesi Selatan' THEN 'ID-SN'
    WHEN 'Sulawesi Tenggara' THEN 'ID-SG'
    WHEN 'Maluku' THEN 'ID-MA'
    WHEN 'Maluku Utara' THEN 'ID-MU'
    WHEN 'Papua' THEN 'ID-PA'
    WHEN 'Papua Barat' THEN 'ID-PB'
    ELSE provinsi
  END AS provinsi_geo
FROM `light-processor-492910-n7.kimia_farma.kf_analisa`;