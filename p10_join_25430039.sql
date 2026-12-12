
-- =====================================================
-- MODUL 10: MENGHUBUNGKAN TABEL DENGAN JOIN
-- Nama    : Fadillah Doni Saputra
-- NPM     : 25430039
-- Database: klinik_039
-- Proyek  : Klinik DS Sehat
-- =====================================================

USE klinik_039;

-- =====================================================
-- QUERY 1: DATA PEMERIKSAAN PASIEN DAN DOKTER
-- KI-01, KI-02, KI-03
-- Jenis JOIN: INNER JOIN
-- Jalur ERD:
-- pasien -> pemeriksaan -> dokter
-- =====================================================

SELECT
    p.id_pasien,
    p.nama_pasien,
    pm.tanggal_pemeriksaan,
    d.nama_dokter,
    d.spesialisasi,
    pm.diagnosis
FROM pasien p
INNER JOIN pemeriksaan pm
    ON p.id_pasien = pm.id_pasien
INNER JOIN dokter d
    ON pm.id_dokter = d.id_dokter
ORDER BY pm.tanggal_pemeriksaan;


-- =====================================================
-- QUERY 2: RIWAYAT PEMBAYARAN PASIEN
-- KI-01, KI-03, KI-05
-- Jenis JOIN: INNER JOIN
-- Jalur ERD:
-- pasien -> pembayaran -> pemeriksaan
-- =====================================================

SELECT
    p.nama_pasien,
    pm.tanggal_pemeriksaan,
    byn.tanggal_pembayaran,
    byn.total_bayar,
    byn.metode_pembayaran
FROM pasien p
INNER JOIN pembayaran byn
    ON p.id_pasien = byn.id_pasien
INNER JOIN pemeriksaan pm
    ON byn.id_pemeriksaan = pm.id_pemeriksaan
ORDER BY byn.tanggal_pembayaran;


-- =====================================================
-- QUERY 3: CONTOH LEFT JOIN TANPA PASANGAN
-- KI-04
-- Jenis JOIN: LEFT JOIN
-- Data OBAT-UJI merupakan data simulasi sementara,
-- bukan data asli dalam tabel obat.
-- =====================================================

SELECT
    u.id_obat,
    u.nama_obat,
    dr.id_detail_resep,
    dr.jumlah
FROM (
    SELECT
        'OBAT-UJI' AS id_obat,
        'Obat Contoh Tanpa Resep' AS nama_obat
) AS u
LEFT JOIN detail_resep dr
    ON u.id_obat = dr.id_obat;


-- =====================================================
-- QUERY 4: JUMLAH OBAT YANG DIRESEPKAN
-- KI-04
-- Jenis JOIN: INNER JOIN dan AGREGASI
-- Jalur ERD:
-- obat -> detail_resep -> resep
-- Menggunakan SUM, COUNT, dan GROUP BY.
-- =====================================================

SELECT
    o.id_obat,
    o.nama_obat,
    SUM(dr.jumlah) AS total_obat_diresepkan,
    COUNT(DISTINCT dr.id_resep) AS jumlah_resep
FROM obat o
INNER JOIN detail_resep dr
    ON o.id_obat = dr.id_obat
INNER JOIN resep r
    ON dr.id_resep = r.id_resep
GROUP BY
    o.id_obat,
    o.nama_obat
ORDER BY total_obat_diresepkan DESC;


-- =====================================================
-- QUERY 5: TOTAL PEMBAYARAN BERDASARKAN DOKTER
-- KI-02, KI-05
-- Jenis JOIN: INNER JOIN dan AGREGASI
-- Jalur ERD:
-- dokter -> pemeriksaan -> pembayaran
-- Menggunakan COUNT, SUM, dan GROUP BY.
-- =====================================================

SELECT
    d.id_dokter,
    d.nama_dokter,
    COUNT(byn.id_pembayaran) AS jumlah_transaksi,
    SUM(byn.total_bayar) AS total_pendapatan
FROM dokter d
INNER JOIN pemeriksaan pm
    ON d.id_dokter = pm.id_dokter
INNER JOIN pembayaran byn
    ON pm.id_pemeriksaan = byn.id_pemeriksaan
GROUP BY
    d.id_dokter,
    d.nama_dokter
ORDER BY total_pendapatan DESC;


-- =====================================================
-- SELESAI MODUL 10
-- =====================================================
