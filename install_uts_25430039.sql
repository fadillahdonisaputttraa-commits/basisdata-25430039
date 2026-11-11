-- =====================================================
-- INSTALASI UTS BASIS DATA
-- Proyek: Klinik DS Sehat
-- Nama: Fadillah Doni Saputra
-- NIM: 25430039
-- =====================================================


-- =====================================================
-- DDL DATABASE KLINIK DS SEHAT
-- Nama : Fadillah Doni Saputra
-- NPM  : 25430039
-- =====================================================

USE klinik_039_uji;

-- 1. Tabel PASIEN
CREATE TABLE IF NOT EXISTS pasien (
    id_pasien VARCHAR(10) PRIMARY KEY,
    nama_pasien VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_telepon VARCHAR(15)
) ENGINE=InnoDB;

-- 2. Tabel DOKTER
CREATE TABLE IF NOT EXISTS dokter (
    id_dokter VARCHAR(10) PRIMARY KEY,
    nama_dokter VARCHAR(100) NOT NULL,
    spesialisasi VARCHAR(50),
    no_telepon VARCHAR(15)
) ENGINE=InnoDB;

-- 3. Tabel PEMERIKSAAN
CREATE TABLE IF NOT EXISTS pemeriksaan (
    id_pemeriksaan VARCHAR(10) PRIMARY KEY,
    id_pasien VARCHAR(10) NOT NULL,
    id_dokter VARCHAR(10) NOT NULL,
    tanggal_pemeriksaan DATE NOT NULL,
    keluhan TEXT,
    diagnosis TEXT,
    CONSTRAINT fk_pemeriksaan_pasien
        FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    CONSTRAINT fk_pemeriksaan_dokter
        FOREIGN KEY (id_dokter) REFERENCES dokter(id_dokter)
) ENGINE=InnoDB;

-- 4. Tabel RESEP
CREATE TABLE IF NOT EXISTS resep (
    id_resep VARCHAR(10) PRIMARY KEY,
    id_pemeriksaan VARCHAR(10) NOT NULL,
    tanggal_resep DATE NOT NULL,
    CONSTRAINT fk_resep_pemeriksaan
        FOREIGN KEY (id_pemeriksaan)
        REFERENCES pemeriksaan(id_pemeriksaan)
) ENGINE=InnoDB;

-- 5. Tabel OBAT
CREATE TABLE IF NOT EXISTS obat (
    id_obat VARCHAR(10) PRIMARY KEY,
    nama_obat VARCHAR(100) NOT NULL,
    jenis_obat VARCHAR(50),
    stok INT NOT NULL DEFAULT 0,
    harga DECIMAL(12,2) NOT NULL,
    CONSTRAINT chk_obat_stok CHECK (stok >= 0),
    CONSTRAINT chk_obat_harga CHECK (harga >= 0)
) ENGINE=InnoDB;

-- 6. Tabel DETAIL_RESEP
CREATE TABLE IF NOT EXISTS detail_resep (
    id_detail_resep VARCHAR(10) PRIMARY KEY,
    id_resep VARCHAR(10) NOT NULL,
    id_obat VARCHAR(10) NOT NULL,
    jumlah INT NOT NULL,
    aturan_pakai VARCHAR(150),
    CONSTRAINT fk_detail_resep_resep
        FOREIGN KEY (id_resep) REFERENCES resep(id_resep),
    CONSTRAINT fk_detail_resep_obat
        FOREIGN KEY (id_obat) REFERENCES obat(id_obat),
    CONSTRAINT chk_detail_jumlah CHECK (jumlah > 0)
) ENGINE=InnoDB;

-- 7. Tabel PEMBAYARAN
CREATE TABLE IF NOT EXISTS pembayaran (
    id_pembayaran VARCHAR(10) PRIMARY KEY,
    id_pasien VARCHAR(10) NOT NULL,
    id_pemeriksaan VARCHAR(10) NOT NULL,
    tanggal_pembayaran DATE NOT NULL,
    total_bayar DECIMAL(12,2) NOT NULL,
    metode_pembayaran VARCHAR(30) NOT NULL,
    CONSTRAINT fk_pembayaran_pasien
        FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    CONSTRAINT fk_pembayaran_pemeriksaan
        FOREIGN KEY (id_pemeriksaan)
        REFERENCES pemeriksaan(id_pemeriksaan),
    CONSTRAINT chk_total_bayar CHECK (total_bayar >= 0)
) ENGINE=InnoDB;

-- =====================================================
-- DATA KLINIK DS SEHAT
-- Nama: Fadillah Doni Saputra
-- NPM : 25430039
-- =====================================================

USE klinik_039_uji;

-- 1. DATA PASIEN
INSERT INTO pasien VALUES
('P001','Andi Saputra','Metro','081234567801'),
('P002','Budi Santoso','Bandar Lampung','081234567802'),
('P003','Citra Lestari','Metro','081234567803'),
('P004','Dewi Anggraini','Lampung Timur','081234567804'),
('P005','Eko Pratama','Metro','081234567805');

-- 2. DATA DOKTER
INSERT INTO dokter VALUES
('D001','Dr. Ahmad','Umum','081234568001'),
('D002','Dr. Siti','Anak','081234568002'),
('D003','Dr. Budi','Gigi','081234568003'),
('D004','Dr. Rina','Penyakit Dalam','081234568004'),
('D005','Dr. Agus','Kulit','081234568005');

-- 3. DATA OBAT
INSERT INTO obat VALUES
('O001','Paracetamol','Tablet',100,5000),
('O002','Amoxicillin','Kapsul',80,10000),
('O003','Antasida','Tablet',90,4000),
('O004','Vitamin C','Tablet',120,3000),
('O005','CTM','Tablet',70,2500);

-- 4. DATA PEMERIKSAAN
INSERT INTO pemeriksaan VALUES
('PM001','P001','D001','2026-10-01','Demam','Influenza'),
('PM002','P002','D002','2026-10-01','Batuk','Infeksi saluran pernapasan'),
('PM003','P003','D003','2026-10-02','Sakit gigi','Karies gigi'),
('PM004','P004','D004','2026-10-02','Nyeri perut','Gangguan pencernaan'),
('PM005','P005','D005','2026-10-03','Gatal kulit','Dermatitis');

-- 5. DATA RESEP
INSERT INTO resep VALUES
('R001','PM001','2026-10-01'),
('R002','PM002','2026-10-01'),
('R003','PM003','2026-10-02'),
('R004','PM004','2026-10-02'),
('R005','PM005','2026-10-03');

-- 6. DATA DETAIL RESEP
INSERT INTO detail_resep VALUES
('DR001','R001','O001',10,'3 kali sehari'),
('DR002','R002','O002',10,'3 kali sehari'),
('DR003','R003','O001',5,'2 kali sehari'),
('DR004','R004','O003',10,'3 kali sehari'),
('DR005','R005','O005',5,'2 kali sehari');

-- 7. DATA PEMBAYARAN
INSERT INTO pembayaran VALUES
('BY001','P001','PM001','2026-10-01',50000,'Tunai'),
('BY002','P002','PM002','2026-10-01',75000,'Transfer'),
('BY003','P003','PM003','2026-10-02',60000,'Tunai'),
('BY004','P004','PM004','2026-10-02',45000,'QRIS'),
('BY005','P005','PM005','2026-10-03',55000,'Transfer');
USE klinik_039_uji;

-- 1. TAMBAHAN 35 DATA PEMERIKSAAN
INSERT INTO pemeriksaan VALUES
('PM006','P001','D001','2026-10-04','Sakit kepala','Migrain'),
('PM007','P002','D002','2026-10-04','Pilek','Flu ringan'),
('PM008','P003','D003','2026-10-04','Gigi sensitif','Gigi sensitif'),
('PM009','P004','D004','2026-10-04','Mual','Gangguan lambung'),
('PM010','P005','D005','2026-10-04','Ruam kulit','Alergi kulit'),

('PM011','P002','D001','2026-10-05','Demam','Demam ringan'),
('PM012','P003','D002','2026-10-05','Batuk','Batuk ringan'),
('PM013','P004','D003','2026-10-05','Nyeri gigi','Radang gusi'),
('PM014','P005','D004','2026-10-05','Perut kembung','Dispepsia'),
('PM015','P001','D005','2026-10-05','Kulit kemerahan','Iritasi kulit'),

('PM016','P003','D001','2026-10-06','Sakit tenggorokan','Faringitis'),
('PM017','P004','D002','2026-10-06','Pusing','Vertigo ringan'),
('PM018','P005','D003','2026-10-06','Gusi bengkak','Gingivitis'),
('PM019','P001','D004','2026-10-06','Mual dan muntah','Gangguan pencernaan'),
('PM020','P002','D005','2026-10-06','Gatal-gatal','Dermatitis'),

('PM021','P004','D001','2026-10-07','Demam dan lemas','Infeksi virus'),
('PM022','P005','D002','2026-10-07','Pilek','Rhinitis'),
('PM023','P001','D003','2026-10-07','Sakit gigi','Karies gigi'),
('PM024','P002','D004','2026-10-07','Nyeri ulu hati','Gastritis'),
('PM025','P003','D005','2026-10-07','Kulit kering','Dermatitis kering'),

('PM026','P005','D001','2026-10-08','Batuk dan demam','Infeksi saluran pernapasan'),
('PM027','P001','D002','2026-10-08','Sakit kepala','Sakit kepala ringan'),
('PM028','P002','D003','2026-10-08','Gigi berlubang','Karies gigi'),
('PM029','P003','D004','2026-10-08','Sakit perut','Gangguan pencernaan'),
('PM030','P004','D005','2026-10-08','Ruam merah','Alergi kulit'),

('PM031','P001','D001','2026-10-09','Badan pegal','Nyeri otot'),
('PM032','P002','D002','2026-10-09','Tenggorokan sakit','Faringitis'),
('PM033','P003','D003','2026-10-09','Gigi ngilu','Gigi sensitif'),
('PM034','P004','D004','2026-10-09','Perut perih','Gastritis'),
('PM035','P005','D005','2026-10-09','Kulit gatal','Dermatitis'),

('PM036','P002','D001','2026-10-10','Demam','Demam ringan'),
('PM037','P003','D002','2026-10-10','Batuk pilek','Flu'),
('PM038','P004','D003','2026-10-10','Sakit gigi','Karies gigi'),
('PM039','P005','D004','2026-10-10','Mual','Dispepsia'),
('PM040','P001','D005','2026-10-10','Iritasi kulit','Dermatitis');

-- 2. TAMBAHAN DATA RESEP
INSERT INTO resep VALUES
('R006','PM006','2026-10-04'),
('R007','PM007','2026-10-04'),
('R008','PM008','2026-10-04'),
('R009','PM009','2026-10-04'),
('R010','PM010','2026-10-04'),
('R011','PM011','2026-10-05'),
('R012','PM012','2026-10-05'),
('R013','PM013','2026-10-05'),
('R014','PM014','2026-10-05'),
('R015','PM015','2026-10-05'),
('R016','PM016','2026-10-06'),
('R017','PM017','2026-10-06'),
('R018','PM018','2026-10-06'),
('R019','PM019','2026-10-06'),
('R020','PM020','2026-10-06'),
('R021','PM021','2026-10-07'),
('R022','PM022','2026-10-07'),
('R023','PM023','2026-10-07'),
('R024','PM024','2026-10-07'),
('R025','PM025','2026-10-07'),
('R026','PM026','2026-10-08'),
('R027','PM027','2026-10-08'),
('R028','PM028','2026-10-08'),
('R029','PM029','2026-10-08'),
('R030','PM030','2026-10-08'),
('R031','PM031','2026-10-09'),
('R032','PM032','2026-10-09'),
('R033','PM033','2026-10-09'),
('R034','PM034','2026-10-09'),
('R035','PM035','2026-10-09'),
('R036','PM036','2026-10-10'),
('R037','PM037','2026-10-10'),
('R038','PM038','2026-10-10'),
('R039','PM039','2026-10-10'),
('R040','PM040','2026-10-10');

-- 3. TAMBAHAN DATA DETAIL RESEP
INSERT INTO detail_resep VALUES
('DR006','R006','O001',5,'Sesuai petunjuk dokter'),
('DR007','R007','O004',5,'Sesuai petunjuk dokter'),
('DR008','R008','O001',5,'Sesuai petunjuk dokter'),
('DR009','R009','O003',5,'Sesuai petunjuk dokter'),
('DR010','R010','O005',5,'Sesuai petunjuk dokter'),
('DR011','R011','O001',5,'Sesuai petunjuk dokter'),
('DR012','R012','O002',5,'Sesuai petunjuk dokter'),
('DR013','R013','O001',5,'Sesuai petunjuk dokter'),
('DR014','R014','O003',5,'Sesuai petunjuk dokter'),
('DR015','R015','O005',5,'Sesuai petunjuk dokter'),
('DR016','R016','O004',5,'Sesuai petunjuk dokter'),
('DR017','R017','O001',5,'Sesuai petunjuk dokter'),
('DR018','R018','O002',5,'Sesuai petunjuk dokter'),
('DR019','R019','O003',5,'Sesuai petunjuk dokter'),
('DR020','R020','O005',5,'Sesuai petunjuk dokter'),
('DR021','R021','O001',5,'Sesuai petunjuk dokter'),
('DR022','R022','O004',5,'Sesuai petunjuk dokter'),
('DR023','R023','O001',5,'Sesuai petunjuk dokter'),
('DR024','R024','O003',5,'Sesuai petunjuk dokter'),
('DR025','R025','O005',5,'Sesuai petunjuk dokter'),
('DR026','R026','O002',5,'Sesuai petunjuk dokter'),
('DR027','R027','O001',5,'Sesuai petunjuk dokter'),
('DR028','R028','O001',5,'Sesuai petunjuk dokter'),
('DR029','R029','O003',5,'Sesuai petunjuk dokter'),
('DR030','R030','O005',5,'Sesuai petunjuk dokter'),
('DR031','R031','O001',5,'Sesuai petunjuk dokter'),
('DR032','R032','O002',5,'Sesuai petunjuk dokter'),
('DR033','R033','O004',5,'Sesuai petunjuk dokter'),
('DR034','R034','O003',5,'Sesuai petunjuk dokter'),
('DR035','R035','O005',5,'Sesuai petunjuk dokter'),
('DR036','R036','O001',5,'Sesuai petunjuk dokter'),
('DR037','R037','O004',5,'Sesuai petunjuk dokter'),
('DR038','R038','O001',5,'Sesuai petunjuk dokter'),
('DR039','R039','O003',5,'Sesuai petunjuk dokter'),
('DR040','R040','O005',5,'Sesuai petunjuk dokter');

-- 4. TAMBAHAN DATA PEMBAYARAN
INSERT INTO pembayaran VALUES
('BY006','P001','PM006','2026-10-04',50000,'Tunai'),
('BY007','P002','PM007','2026-10-04',45000,'Transfer'),
('BY008','P003','PM008','2026-10-04',60000,'QRIS'),
('BY009','P004','PM009','2026-10-04',55000,'Tunai'),
('BY010','P005','PM010','2026-10-04',50000,'Transfer'),
('BY011','P002','PM011','2026-10-05',50000,'Tunai'),
('BY012','P003','PM012','2026-10-05',45000,'QRIS'),
('BY013','P004','PM013','2026-10-05',60000,'Transfer'),
('BY014','P005','PM014','2026-10-05',55000,'Tunai'),
('BY015','P001','PM015','2026-10-05',50000,'QRIS'),
('BY016','P003','PM016','2026-10-06',45000,'Tunai'),
('BY017','P004','PM017','2026-10-06',50000,'Transfer'),
('BY018','P005','PM018','2026-10-06',60000,'QRIS'),
('BY019','P001','PM019','2026-10-06',55000,'Tunai'),
('BY020','P002','PM020','2026-10-06',50000,'Transfer'),
('BY021','P004','PM021','2026-10-07',50000,'QRIS'),
('BY022','P005','PM022','2026-10-07',45000,'Tunai'),
('BY023','P001','PM023','2026-10-07',60000,'Transfer'),
('BY024','P002','PM024','2026-10-07',55000,'QRIS'),
('BY025','P003','PM025','2026-10-07',50000,'Tunai'),
('BY026','P005','PM026','2026-10-08',75000,'Transfer'),
('BY027','P001','PM027','2026-10-08',50000,'QRIS'),
('BY028','P002','PM028','2026-10-08',60000,'Tunai'),
('BY029','P003','PM029','2026-10-08',55000,'Transfer'),
('BY030','P004','PM030','2026-10-08',50000,'QRIS'),
('BY031','P001','PM031','2026-10-09',50000,'Tunai'),
('BY032','P002','PM032','2026-10-09',45000,'Transfer'),
('BY033','P003','PM033','2026-10-09',60000,'QRIS'),
('BY034','P004','PM034','2026-10-09',55000,'Tunai'),
('BY035','P005','PM035','2026-10-09',50000,'Transfer'),
('BY036','P002','PM036','2026-10-10',50000,'QRIS'),
('BY037','P003','PM037','2026-10-10',45000,'Tunai'),
('BY038','P004','PM038','2026-10-10',60000,'Transfer'),
('BY039','P005','PM039','2026-10-10',55000,'QRIS'),
('BY040','P001','PM040','2026-10-10',50000,'Tunai');
