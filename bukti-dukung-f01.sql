-- ============================================================
-- Bukti Dukung F-01 sesuai SK PEKPPP Pasaman
-- Nomor: 188.45 / 274 / BUP-PAS/2026
--
-- 1. UPDATE evidence_hint  -> mengikuti kolom Bukti Dukung F-01
-- 2. INSERT 7 butir baru   -> agar tiap butir SK tampil terpisah
--
-- TIDAK menyentuh f01_answers, f02_*, users, opds, aspek lain.
-- Aman dijalankan berulang kali (idempoten).
-- ============================================================

-- Langkah 1: kosongkan seluruh hint aspek PEKPPP
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
JOIN aspects a ON a.id = i.aspect_id
SET fq.evidence_hint = NULL
WHERE a.code IN ('kebijakan_pelayanan','profesionalisme_sdm','sarana_prasarana',
                 'sistem_informasi_pelayanan_publik','konsultasi_pengaduan',
                 'inovasi','pertanyaan_tambahan');

-- Langkah 2: tambah butir pertanyaan yang belum ada
INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '4.b', 'Apakah laporan peninjauan ulang SP memuat Berita Acara, Rencana Aksi, dan pelaksanaannya?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 4
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '4.b');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '4.c', 'Apakah tersedia foto kegiatan peninjauan ulang Standar Pelayanan?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 4
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '4.c');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '10.c', 'Apakah tersedia foto kegiatan sebagai bukti pelaksanaan penyesuaian waktu pelayanan?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 10
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '10.c');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '12.c', 'Apakah bukti dukung pelaksanaan mekanisme motivasi kerja tersedia dalam bentuk video?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 12
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '12.c');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '12.d', 'Apakah tersedia informasi lain yang relevan sebagai bukti dukung motivasi kerja?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 12
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '12.d');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '12.e', 'Apakah bukti dukung motivasi kerja di atas diterbitkan dalam jangka waktu 1 tahun terakhir?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 12
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '12.e');

INSERT INTO f01_questions
    (indicator_id, question_code, question_text, question_type, `options`,
     help_text, evidence_hint, requires_drive_link, `order`, created_at, updated_at)
SELECT i.id, '29.e', 'Apakah inovasi didukung regulasi penetapan dan pelaksanaan inovasi?', 'radio', '["Ya", "Tidak"]',
       NULL, NULL, 1,
       (SELECT COALESCE(MAX(x.`order`), 0) + 1 FROM f01_questions x WHERE x.indicator_id = i.id),
       NOW(), NOW()
FROM indicators i
WHERE i.number = 29
  AND NOT EXISTS (SELECT 1 FROM f01_questions y
                  WHERE y.indicator_id = i.id AND y.question_code = '29.e');

-- Langkah 3: isi hint resmi

-- Indikator 1
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Daftar jenis pelayanan yang diselenggarakan'
WHERE i.number = 1 AND fq.question_code = '1.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen standar pelayanan yang telah ditetapkan'
WHERE i.number = 1 AND fq.question_code = '1.a.1';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Berita Acara, Foto, Notulen'
WHERE i.number = 1 AND fq.question_code = '1.a.2';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan Pelaksanaan Forum Konsultasi Publik'
WHERE i.number = 1 AND fq.question_code = '1.b';

-- Indikator 2
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Berita acara'
WHERE i.number = 2 AND fq.question_code = '2.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Daftar hadir penyusunan SP'
WHERE i.number = 2 AND fq.question_code = '2.b.1';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Notulen'
WHERE i.number = 2 AND fq.question_code = '2.b.2';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto Kegiatan'
WHERE i.number = 2 AND fq.question_code = '2.b.3';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan Pelaksanaan Forum Konsultasi Publik'
WHERE i.number = 2 AND fq.question_code = '2.b.4';

-- Indikator 3
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto atau screenshot dari berbagai bentuk/media publikasi Standar Pelayanan yang dimiliki'
WHERE i.number = 3 AND fq.question_code = '3.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot publikasi di SIPPN'
WHERE i.number = 3 AND fq.question_code = '3.c.6';

-- Indikator 4
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'BA FKP peninjauan SP'
WHERE i.number = 4 AND fq.question_code = '4.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan yang berisi: Berita Acara Peninjauan Ulang SP, Rencana Aksi, dan pelaksanaan dari Rencana Aksi'
WHERE i.number = 4 AND fq.question_code = '4.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto Kegiatan'
WHERE i.number = 4 AND fq.question_code = '4.c';

-- Indikator 5
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen Pengesahan Maklumat Pelayanan'
WHERE i.number = 5 AND fq.question_code = '5.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto atau screenshot dari berbagai bentuk Publikasi Maklumat Pelayanan yang dimiliki'
WHERE i.number = 5 AND fq.question_code = '5.c.2';

-- Indikator 6
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen atau Foto pelaksanaan SKM dan media yang digunakan (misalnya alat bantu SKM elektronik dan/atau kuesioner manual)'
WHERE i.number = 6 AND fq.question_code = '6.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan hasil pelaksanaan SKM'
WHERE i.number = 6 AND fq.question_code = '6.f';

-- Indikator 7
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto atau screenshot dari berbagai bentuk publikasi hasil SKM yang dimiliki'
WHERE i.number = 7 AND fq.question_code = '7.a';

-- Indikator 8
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan SKM yang memuat rencana tindak lanjut'
WHERE i.number = 8 AND fq.question_code = '8.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan tindak lanjut'
WHERE i.number = 8 AND fq.question_code = '8.c';

-- Indikator 9
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan SKM yang memuat rencana tindak lanjut'
WHERE i.number = 9 AND fq.question_code = '9.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan tindak lanjut'
WHERE i.number = 9 AND fq.question_code = '9.b';

-- Indikator 10
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Surat perintah lembur (nota dinas/memo/dll)'
WHERE i.number = 10 AND fq.question_code = '10.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Surat Tugas pemberian pelayanan pada hari libur'
WHERE i.number = 10 AND fq.question_code = '10.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto kegiatan'
WHERE i.number = 10 AND fq.question_code = '10.c';

-- Indikator 11
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen kode etik dan kode perilaku'
WHERE i.number = 11 AND fq.question_code = '11.a';

-- Indikator 12
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumentasi/foto pelaksanaan program/kegiatan'
WHERE i.number = 12 AND fq.question_code = '12.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Peraturan'
WHERE i.number = 12 AND fq.question_code = '12.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Video'
WHERE i.number = 12 AND fq.question_code = '12.c';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Informasi lainnya yang relevan'
WHERE i.number = 12 AND fq.question_code = '12.d';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Bukti dukung yang disampaikan paling tidak dalam jangka waktu 1 tahun terakhir'
WHERE i.number = 12 AND fq.question_code = '12.e';

-- Indikator 13
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'SK yang mengatur mengenai pemberian penghargaan'
WHERE i.number = 13 AND fq.question_code = '13.a';

-- Indikator 14
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto bukti dukung (pegawai menerapkan budaya pelayanan)'
WHERE i.number = 14 AND fq.question_code = '14.a';

-- Indikator 15
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto tempat parkir dan seluruh fasilitas parkir yang ada'
WHERE i.number = 15 AND fq.question_code = '15.a';

-- Indikator 16
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto/Video fasilitas ruang tunggu/data dukung'
WHERE i.number = 16 AND fq.question_code = '16.a';

-- Indikator 17
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto/video toilet pengguna layanan dan seluruh fasilitas yang ada'
WHERE i.number = 17 AND fq.question_code = '17.a';

-- Indikator 18
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto sarana prasarana kelompok rentan/data dukung'
WHERE i.number = 18 AND fq.question_code = '18.a';

-- Indikator 19
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto/Video sarpras penunjang/data dukung'
WHERE i.number = 19 AND fq.question_code = '19.a';

-- Indikator 20
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto/Video front office bagian layanan informasi'
WHERE i.number = 20 AND fq.question_code = '20.a';

-- Indikator 21
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Akun pengguna pada SIPPN'
WHERE i.number = 21 AND fq.question_code = '21.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot tampilan akun unit layanan pada SIPPN yang menampilkan jumlah layanan yang telah diinput pada SIPPN'
WHERE i.number = 21 AND fq.question_code = '21.b';

-- Indikator 23
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot tampilan dari SIPP Elektronik berbasis Website yang dimiliki'
WHERE i.number = 23 AND fq.question_code = '23.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot tampilan back-end dari kanal digital yang dikelola langsung oleh unit pelayanan'
WHERE i.number = 23 AND fq.question_code = '23.d';

-- Indikator 25
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto sarana/ media konsultasi dan pengaduan yang tersedia'
WHERE i.number = 25 AND fq.question_code = '25.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'SK Petugas Khusus'
WHERE i.number = 25 AND fq.question_code = '25.b';

-- Indikator 26
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Foto sarana/ media konsultasi dan pengaduan yang tersedia'
WHERE i.number = 26 AND fq.question_code = '26.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Data SP4N-LAPOR!'
WHERE i.number = 26 AND fq.question_code = '26.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Surat Keputusan'
WHERE i.number = 26 AND fq.question_code = '26.c';

-- Indikator 27
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumentasi kegiatan konsultasi dan pengaduan'
WHERE i.number = 27 AND fq.question_code = '27.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot dokumentasi pada website, aplikasi mobil dan SP4N-LAPOR!'
WHERE i.number = 27 AND fq.question_code = '27.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Laporan berkala'
WHERE i.number = 27 AND fq.question_code = '27.c';

-- Indikator 28
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumentasi konsultasi dan pengaduan serta tindak lanjutnya'
WHERE i.number = 28 AND fq.question_code = '28.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Screenshot tampilan pada SP4N-LAPOR! yang menunjukkan jumlah konsultasi dan pengaduan yang masuk dan yang telah ditindaklanjuti'
WHERE i.number = 28 AND fq.question_code = '28.b';

-- Indikator 29
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Proposal Inovasi Pelayanan Publik / Dokumen studi tiru/progres rancang bangun (blueprint) inovasi'
WHERE i.number = 29 AND fq.question_code = '29.a';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen / laporan uji coba inovasi'
WHERE i.number = 29 AND fq.question_code = '29.b';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumen BA FKP / hasil SKM / LAPOR / pengaduan Masyarakat terkait inovasi'
WHERE i.number = 29 AND fq.question_code = '29.c';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Dokumentasi pelaksanaan Inovasi (foto, video, publikasi, dll)'
WHERE i.number = 29 AND fq.question_code = '29.d';
UPDATE f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
SET fq.evidence_hint = 'Regulasi penetapan dan pelaksanaan inovasi'
WHERE i.number = 29 AND fq.question_code = '29.e';

-- ============================================================
-- VERIFIKASI
-- ============================================================
-- Harus 59 baris
SELECT COUNT(*) AS jumlah_bukti_dukung FROM f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
JOIN aspects a ON a.id = i.aspect_id
WHERE a.code IN ('kebijakan_pelayanan','profesionalisme_sdm','sarana_prasarana',
                 'sistem_informasi_pelayanan_publik','konsultasi_pengaduan',
                 'inovasi','pertanyaan_tambahan') AND fq.evidence_hint IS NOT NULL;

-- Harus 7 baris (butir baru)
SELECT i.number, fq.question_code FROM f01_questions fq
JOIN indicators i ON i.id = fq.indicator_id
WHERE fq.question_code IN ('4.b','4.c','10.c','12.c','12.d','12.e','29.e')
ORDER BY i.number, fq.question_code;
