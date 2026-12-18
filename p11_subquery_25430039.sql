
USE klinik_039;

-- 1. Scalar Subquery
SELECT
    id_obat,
    nama_obat,
    harga
FROM obat
WHERE harga > (
    SELECT AVG(harga)
    FROM obat
)
ORDER BY harga DESC;


-- 2. Correlated Subquery EXISTS
SELECT
    p.id_pasien,
    p.nama_pasien
FROM pasien AS p
WHERE EXISTS (
    SELECT 1
    FROM pemeriksaan AS pm
    WHERE pm.id_pasien = p.id_pasien
)
ORDER BY p.id_pasien;


-- 3. Derived Table
SELECT
    AVG(total_per_pasien) AS rata_rata_pembayaran
FROM (
    SELECT
        id_pasien,
        SUM(total_bayar) AS total_per_pasien
    FROM pembayaran
    GROUP BY id_pasien
) AS ringkasan_pasien;


-- 4. Operasi INTERSECT
SELECT id_obat
FROM obat
INTERSECT
SELECT id_obat
FROM detail_resep;


-- 5. Operasi EXCEPT
SELECT id_obat
FROM obat
EXCEPT
SELECT id_obat
FROM detail_resep;


-- 6. Pengujian NOT IN dan NULL
SELECT
    'P-UJI' NOT IN ('P001', NULL) AS hasil_not_in,
    'P-UJI' NOT IN (
        SELECT NULL
    ) AS hasil_null;


-- 7. Penggunaan NOT EXISTS
SELECT
    'P-UJI' AS id_pasien
WHERE NOT EXISTS (
    SELECT 1
    FROM pembayaran
    WHERE id_pasien = 'P-UJI'
);


-- 8. Perbandingan menggunakan IN
SELECT DISTINCT
    o.id_obat
FROM obat AS o
WHERE o.id_obat IN (
    SELECT dr.id_obat
    FROM detail_resep AS dr
)
ORDER BY o.id_obat;


-- 9. Perbandingan menggunakan EXISTS
SELECT DISTINCT
    o.id_obat
FROM obat AS o
WHERE EXISTS (
    SELECT 1
    FROM detail_resep AS dr
    WHERE dr.id_obat = o.id_obat
)
ORDER BY o.id_obat;


-- 10. Perbandingan menggunakan JOIN
SELECT DISTINCT
    o.id_obat
FROM obat AS o
INNER JOIN detail_resep AS dr
    ON o.id_obat = dr.id_obat
ORDER BY o.id_obat;


-- 11. Operasi UNION ALL
SELECT
    nama_pasien AS nama,
    no_telepon AS nomor_telepon
FROM pasien

UNION ALL

SELECT
    nama_dokter AS nama,
    no_telepon AS nomor_telepon
FROM dokter;
