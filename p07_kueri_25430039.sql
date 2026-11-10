
-- =====================================================
-- MODUL 7: MENJAWAB PERTANYAAN DENGAN SELECT
-- Proyek: Klinik DS Sehat
-- NPM: 25430039
-- =====================================================

USE klinik_039;

-- KI-01
-- Pertanyaan: Siapa saja pasien yang terdaftar?
-- Hasil yang diharapkan: Menampilkan identitas dan kontak pasien.

SELECT
    id_pasien,
    nama_pasien,
    alamat,
    no_telepon
FROM pasien
ORDER BY nama_pasien ASC;


-- KI-01
-- Pertanyaan: Siapa pasien yang namanya mengandung huruf a?
-- Hasil yang diharapkan: Menampilkan pasien dengan huruf a pada nama.

SELECT
    id_pasien,
    nama_pasien
FROM pasien
WHERE nama_pasien LIKE '%a%';


-- KI-01
-- Pertanyaan: Apakah ada pasien yang alamat atau nomor teleponnya kosong?
-- Hasil yang diharapkan: Menampilkan pasien dengan data NULL, jika ada.

SELECT
    id_pasien,
    nama_pasien,
    alamat,
    no_telepon
FROM pasien
WHERE alamat IS NULL
   OR no_telepon IS NULL;


-- KI-02
-- Pertanyaan: Bagaimana daftar dokter dan spesialisasinya?
-- Hasil yang diharapkan: Menampilkan identitas dan spesialisasi dokter.
-- Catatan: Jadwal dokter belum tersedia pada tabel dokter.

SELECT
    id_dokter,
    nama_dokter,
    spesialisasi
FROM dokter
ORDER BY nama_dokter ASC;


-- KI-04
-- Pertanyaan: Obat apa saja yang harganya antara Rp2.500 dan Rp6.000?
-- Hasil yang diharapkan: Menampilkan obat dalam rentang harga tersebut.

SELECT
    id_obat,
    nama_obat,
    harga
FROM obat
WHERE harga BETWEEN 2500 AND 6000
ORDER BY harga ASC;


-- KI-05
-- Pertanyaan: Transaksi apa saja yang menggunakan pembayaran Tunai atau QRIS?
-- Hasil yang diharapkan: Menampilkan transaksi dengan kedua metode tersebut.

SELECT
    id_pembayaran,
    id_pasien,
    total_bayar,
    metode_pembayaran
FROM pembayaran
WHERE metode_pembayaran IN ('Tunai', 'QRIS');


-- KI-05
-- Pertanyaan: Transaksi pembayaran apa saja yang terjadi tanggal 1 sampai 7 Oktober 2026?
-- Hasil yang diharapkan: Menampilkan transaksi dalam rentang tanggal tersebut.

SELECT
    id_pembayaran,
    id_pasien,
    tanggal_pembayaran,
    total_bayar
FROM pembayaran
WHERE tanggal_pembayaran
BETWEEN '2026-10-01' AND '2026-10-07'
ORDER BY tanggal_pembayaran ASC;


-- KI-05
-- Pertanyaan: Bagaimana kategori transaksi berdasarkan jumlah pembayaran?
-- Hasil yang diharapkan: Setiap transaksi diberi kategori berdasarkan total bayar.

SELECT
    id_pembayaran,
    total_bayar,
    CASE
        WHEN total_bayar < 50000 THEN 'Pembayaran Rendah'
        WHEN total_bayar = 50000 THEN 'Pembayaran Sedang'
        ELSE 'Pembayaran Tinggi'
    END AS kategori_pembayaran
FROM pembayaran;


-- KI-05
-- Pertanyaan: Bagaimana tanggal pembayaran ditampilkan dalam format hari-bulan-tahun?
-- Hasil yang diharapkan: Tanggal ditampilkan dengan format DD-MM-YYYY.

SELECT
    id_pembayaran,
    DATE_FORMAT(tanggal_pembayaran, '%d-%m-%Y') AS tanggal_format
FROM pembayaran;


-- KI-01
-- Pertanyaan: Bagaimana menampilkan kode dan nama pasien dalam satu kolom?
-- Hasil yang diharapkan: Kode dan nama pasien digabung, dengan nama huruf kapital.

SELECT
    CONCAT(id_pasien, ' - ', UPPER(nama_pasien)) AS identitas_pasien
FROM pasien
ORDER BY nama_pasien ASC
LIMIT 10;
