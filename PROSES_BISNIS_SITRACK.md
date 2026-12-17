# Lampiran Proses Bisnis Aplikasi SiTrack
**Sistem Informasi Administrasi & Tracking Persuratan TU Sekjen — Kementerian Ketenagakerjaan RI**

---

| | Lampiran II Nota Dinas Kepala Biro Umum<br>Nomor : `${nomor_naskah}`<br>Tanggal : 18 November 2026 |
| :--- | :--- |

## Matriks Identifikasi Layanan SiTrack

| No | Unit Kerja | Nama Aplikasi/Layanan | Deskripsi/Fungsi Layanan | Proses Bisnis Yang Didukung | Pemilik Proses Bisnis | Target Pengguna Utama | Fitur Layanan | Data Input | Data Output | Kebutuhan Integrasi Dengan Sistem Lain |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Bagian Tata Usaha Sekretariat Jenderal (Biro Umum) | Aplikasi SiTrack (Sistem Informasi Administrasi & Tracking Persuratan TU Sekjen Kemnaker RI) | Layanan elektronik berbasis web untuk penatausahaan naskah dinas dua lajur (Lajur Tindak Lanjut/Penandatanganan dan Lajur Disposisi), manajemen penomoran otomatis 16 jenis naskah dinas, pelacakan status berkas berbasis QR Code secara *real-time*, notifikasi progres otomatis via WhatsApp Official, serta serah terima berkas digital (*Digital Handover*). | Pelayanan tata persuratan dinas, pengendalian alur paraf dan tanda tangan pimpinan, pendistribusian disposisi Sekretaris Jenderal, serta pengarsipan buku register nomor naskah dinas. | Bagian Tata Usaha Sekretariat Jenderal (TU Sekjen, Staf Ahli Menteri, dan Staf Khusus Menteri), Biro Umum | 1. Super Admin & Admin Operator TU Sekjen (Pengelola)<br>2. Kasubbag TU Sekjen & Sekretaris Jenderal (Verifikator & Pimpinan)<br>3. Unit Kerja Pengolah / Pemohon di Lingkungan Kemnaker RI (Penerima Layanan) | 1. Autentikasi & Keamanan Hak Akses Berjenjang (*Role-Based Access Control* / RBAC 5 Peran)<br>2. Dashboard Pusat Komando & Statistik Persuratan Harian<br>3. Portal Publik Pelacakan Resi (*Tracking*) & Pengajuan Surat Mandiri<br>4. Manajemen Penomoran Otomatis 16 Jenis Naskah Dinas (Kuota Tersedia, *Pre-Order*, & Reservasi)<br>5. Sinkronisasi Dua Arah (*Pull & Push*) Buku Register Nomor dengan Google Spreadsheet<br>6. Pengelolaan Lajur Pertama: Tindak Lanjut, Paraf, & Penandatanganan Pimpinan<br>7. Pengelolaan Lajur Kedua: Disposisi Surat Masuk, Penunjukan Unit Koordinator, & Monitoring Progres<br>8. Konektivitas Relasi Surat Lintas Lajur (*Cross-Lane Graph*)<br>9. Pemindai QR Code Cepat (*Camera/Upload/Manual*) untuk Update Posisi & Status Berkas<br>10. Cetak Standar Kedinasan (Lembar Pendamping Ber-QR & Lembar Disposisi 1:1)<br>11. Serah Terima Pengambilan Berkas dengan Tanda Tangan Digital (*Digital Signature Pad*)<br>12. Ekstraksi Teks & Pencarian Isi Dokumen PDF (*Deep PDF Search*) serta Impor/Ekspor Excel Multi-Sheet | Metadata naskah dinas (Unit Pengirim, Tujuan, Nomor Agenda, Perihal, Tanggal Surat, Sifat/Kategori, Kode Klasifikasi Arsip), data pemohon (Nama Konseptor & Nomor WhatsApp), instruksi disposisi pimpinan & batas waktu (*due date*), berkas digital naskah dinas (`.pdf`, `.docx`, `.jpg`, `.png`), file Excel rekapitulasi (`.xlsx`), serta tanda tangan digital pengambil berkas. | Kode Resi Pelacakan unik & QR Code, Nomor Naskah Dinas resmi terstandarisasi (16 Workbook), Cetakan Lembar Pendamping Naskah Dinas & Lembar Disposisi Resmi, Notifikasi WhatsApp otomatis ke pemohon, Bukti Serah Terima Tanda Tangan Digital, Timeline Riwayat Pergerakan Berkas, serta Laporan Buku Register Multi-Sheet (`.xlsx` / `.csv`). | 1. WhatsApp Official Business / Meta Cloud API (Pengiriman notifikasi otomatis registrasi surat, perubahan posisi/status berkas, dan informasi dokumen siap diambil)<br>2. Google Sheets / Google Drive API (`GoogleSpreadsheetSyncService` untuk sinkronisasi instan dua arah stok nomor & buku register 16 jenis naskah dinas) |

| | `${jabatan_pengirim}`,<br><br>`${ttd_pengirim}`<br><br>`${nama_pengirim}` |
| :--- | :--- |

---

| | Lampiran III Nota Dinas Kepala Biro Umum<br>Nomor : `${nomor_naskah}`<br>Tanggal : 18 November 2026 |
| :--- | :--- |

## Flowchart Aplikasi SiTrack

### 1. Flowchart Login & Dashboard Pusat Komando Persuratan

| No. | Kegiatan | Flowchart | Keterangan |
| :---: | :--- | :---: | :--- |
| **1** | **2** | **3** | **4** |
| 1 | Petugas / Pimpinan membuka aplikasi web SiTrack melalui peramban (*browser*) | ![Flowchart Login & Dashboard](docs/proses-bisnis/flowchart_1_login_dashboard.png) | Akses melalui domain resmi aplikasi `https://sitrack.my.id/login` |
| 2 | Masuk ke halaman Login dan mengisi Username serta Password | | Halaman staf dilindungi middleware autentikasi dan enkripsi sesi |
| 3 | Pencocokan dan validasi kredensial serta pemeriksaan peran pengguna (*Role*)? | | Validasi kredensial dan pencocokan 5 peran pengguna (*Super Admin, Admin TU, Staf TU, Pimpinan, Operator Scanning*) |
| 4 | Sistem memeriksa hak akses *Role-Based Access Control* (RBAC) pada Database SiTrack | | Memastikan pengguna hanya mengakses modul yang sesuai dengan kewenangannya |
| 5 | Sistem memuat ringkasan metrik persuratan harian dan notifikasi dari Database Surat & Log | | Menampilkan Total Surat, Lajur Tindak Lanjut/TTD, Lajur Disposisi, serta sisa kuota Nomor Tersedia |
| 6 | Pengguna masuk ke Dashboard Pusat Komando dan memilih menu layanan persuratan | | Pilihan menu: Penomoran Surat, Lajur Tindak Lanjut/TTD, Lajur Disposisi, Scan QR Status, atau Master Data |
| 7 | Selesai | | Menuju ke halaman modul layanan yang dipilih oleh pengguna |

---

### 2. Flowchart Portal Publik: Pelacakan & Pengajuan Mandiri

| No. | Kegiatan | Flowchart | Keterangan |
| :---: | :--- | :---: | :--- |
| **1** | **2** | **3** | **4** |
| 1 | Pemohon / Unit Kerja membuka halaman Portal Publik SiTrack melalui peramban | ![Flowchart Portal Publik](docs/proses-bisnis/flowchart_2_portal_publik.png) | Dapat diakses langsung tanpa login melalui `/tracking` atau `/ajukan-surat` |
| 2 | Pemohon memilih jenis layanan publik yang dibutuhkan (Lacak Surat atau Ajukan Surat)? | | Tersedia fitur pencarian lacak resi instan dan formulir permohonan mandiri |
| 3 | Jika **Lacak Surat**: Pemohon memasukkan Kode Tracking (mis. `ND-YYYYMMDD-XXX`) atau Nomor Agenda | | Pencarian dilindungi parameterisasi query dan terisolasi dari data internal sensitif |
| 4 | Sistem memuat dan menampilkan Status Terkini, *Progress Bar*, dan *Timeline* Riwayat dari Database | | Menampilkan kronologi lengkap pergerakan surat beserta waktu dan catatan verifikasi petugas |
| 5 | Jika **Ajukan Surat**: Pemohon mengisi form pengajuan, Nomor WhatsApp aktif, dan mengunggah berkas | | Validasi keamanan tipe MIME berkas (`.pdf`, `.docx`, `.jpg`, `.png`) dengan batas maksimal 20 MB |
| 6 | Sistem mengekstrak indeks teks PDF (*PdfTextExtractor*), menerbitkan Kode Resi & QR Code ke Database | | Menyimpan data permohonan ke Database SiTrack dengan status awal `Diregistrasi` |
| 7 | Sistem mengirimkan pesan WhatsApp otomatis berisi Kode Resi dan tautan pelacakan via Meta Cloud API | | Terintegrasi dengan `WhatsAppService` melalui antrean latar belakang (*Redis Queue*) |
| 8 | Menampilkan halaman Bukti Pengajuan Berhasil beserta opsi cetak Lembar Pendamping | | Pemohon dapat langsung mencetak Lembar Pendamping ber-QR Code untuk ditempel pada map fisik |
| 9 | Selesai | | Proses pelacakan atau pengajuan mandiri selesai |

---

### 3. Flowchart Lajur Pertama: Tindak Lanjut / Penandatanganan Pimpinan & Serah Terima Digital

| No. | Kegiatan | Flowchart | Keterangan |
| :---: | :--- | :---: | :--- |
| **1** | **2** | **3** | **4** |
| 1 | Admin TU meregistrasi naskah pada menu **Data Tindak Lanjut** (atau memverifikasi pengajuan mandiri) | ![Flowchart Lajur Tindak Lanjut](docs/proses-bisnis/flowchart_3_lajur_tindak_lanjut.png) | Mengisi unit pengirim, perihal, konseptor, No. WA, dan permohonan tindakan (Paraf / Tanda Tangan) |
| 2 | Sistem menerbitkan Kode Tracking & QR Code ke Database, lalu mencetak **Lembar Pendamping** | | Lembar kendali resmi ber-QR Code ditempelkan pada map fisik naskah dinas |
| 3 | Berkas fisik bergerak berjenjang (`Diperiksa TU Sekjen` &rarr; `Kasubag TU Sekjen` &rarr; `Sekjen`) via Scan QR | | Pembaruan posisi dilakukan dengan memindai QR Code via kamera HP/webcam (< 5 detik) |
| 4 | Sistem mengirimkan notifikasi WhatsApp otomatis ke pemohon setiap kali posisi/status berkas berubah | | Pemohon mendapatkan informasi *real-time* mengenai posisi berkas melalui Meta Cloud API v20.0 |
| 5 | Verifikasi apakah naskah dinas telah selesai diparaf dan ditandatangani oleh Pimpinan? | | Jika terdapat koreksi/revisi tata naskah, berkas dikembalikan untuk perbaikan; jika selesai, lanjut ke penomoran |
| 6 | Admin mengalokasikan Nomor Surat Resmi dari Buku Register (16 jenis naskah) dan mengunggah PDF final | | Sistem mengunci slot nomor menjadi `Terpakai (Used)` dan menyimpan ke Database Buku Register |
| 7 | Sistem memperbarui status menjadi `Selesai dan Siap Untuk Diambil` serta mengirim notifikasi WhatsApp | | Mengundang perwakilan unit pengolah untuk mengambil berkas fisik di loket TU Sekjen |
| 8 | Perwakilan unit mengambil berkas dan menandatangani layar **Digital Signature Pad** pada Lembar Pendamping | | Tanda tangan digital dan identitas pengambil tersimpan permanen di Database SiTrack sebagai bukti sah |
| 9 | Selesai | | Status naskah berubah menjadi `Dokumen Sudah Diambil` |

---

### 4. Flowchart Lajur Kedua: Pengelolaan Disposisi Surat Masuk & Relasi Lintas Lajur

| No. | Kegiatan | Flowchart | Keterangan |
| :---: | :--- | :---: | :--- |
| **1** | **2** | **3** | **4** |
| 1 | Admin TU masuk ke menu **Lajur Disposisi** dan menginput data surat masuk beserta unggahan berkas | ![Flowchart Lajur Disposisi](docs/proses-bisnis/flowchart_4_lajur_disposisi.png) | Mencatat instansi/unit asal, nomor surat masuk, tanggal surat, perihal, sifat surat, dan file PDF |
| 2 | Sistem mengekstrak teks PDF (*PDF Parser*) dan menyimpan data surat masuk ke Database SiTrack | | Otomatis mengindeks isi teks lampiran PDF agar dapat dicari melalui fitur *Deep PDF Search* |
| 3 | Mencetak **Lembar Disposisi** format baku 1:1 Kementerian Ketenagakerjaan untuk diajukan ke Pimpinan | | Format cetakan presisi sesuai tata naskah dinas Sekretariat Jenderal |
| 4 | Mencatat instruksi disposisi Sekretaris Jenderal, menunjuk **Unit Koordinator**, Unit Anggota, & *Due Date* | | Menyimpan penugasan multi-unit kerja (24 unit Eselon I/II/Biro/Pusat) ke Database Disposisi |
| 5 | Unit kerja menerima arahan disposisi dan melaksanakan tindak lanjut sesuai instruksi pimpinan | | Setiap unit tujuan tercatat status tindak lanjutnya secara terpisah di panel kontrol disposisi |
| 6 | Petugas / Unit memperbarui progres pelaksanaan disposisi dan mengunggah dokumen bukti tindak lanjut | | Mencatat perkembangan tindak lanjut secara berkala sebelum melewati *due date* |
| 7 | Apakah tindak lanjut disposisi menghasilkan konsep naskah dinas keluar baru di Lajur TTD? | | Mendukung keterlacakan penuh antara surat masuk disposisi dengan surat keluar hasil tindak lanjutnya |
| 8 | Menghubungkan surat disposisi dengan surat tindak lanjut melalui fitur **Relasi Surat Lintas Lajur** | | Membentuk graf relasi dokumen (*Cross-Lane Graph*) sehingga riwayat hulu-ke-hilir saling terhubung |
| 9 | Memperbarui status akhir surat disposisi menjadi **Disposisi Selesai** di dalam Database SiTrack | | Seluruh histori instruksi dan waktu penyelesaian terekam untuk bahan evaluasi pimpinan |
| 10 | Selesai | | Proses pengendalian disposisi surat masuk selesai |

---

### 5. Flowchart Manajemen Penomoran 16 Jenis Naskah Dinas & Sinkronisasi Google Spreadsheet

| No. | Kegiatan | Flowchart | Keterangan |
| :---: | :--- | :---: | :--- |
| **1** | **2** | **3** | **4** |
| 1 | Admin TU membuka menu **Ketersediaan Nomor** atau **Laporan Data Surat (Buku Register)** | ![Flowchart Penomoran Surat](docs/proses-bisnis/flowchart_5_penomoran_surat.png) | Mengelola penomoran terpusat untuk 16 jenis workbook naskah dinas (NODIN, UNDANGAN, SK, ST, SE, dll.) |
| 2 | Admin memilih jenis aksi pengelolaan penomoran naskah dinas (Kuota / Register / Sync & Excel)? | | Tersedia 3 aksi utama: Alokasi Kuota Nomor, Registrasi Nomor Surat Resmi, atau Sinkronisasi Spreadsheet/Excel |
| 3 | Jika **Alokasi Kuota**: Admin memilih jenis naskah, tahun, rentang nomor, dan status (*Tersedia / Pre-Order / Reservasi*) | | *Tersedia*: kuota umum; *Pre-Order*: alokasi rentang nomor untuk unit kerja; *Reservasi*: kunci 1 nomor spesifik |
| 4 | Jika **Registrasi Nomor**: Admin memilih nomor urut tersedia, mengisi Kode Klasifikasi Arsip, Penandatangan, & Perihal | | Mendukung lampiran hasil scan naskah final yang telah ditandatangani (`.pdf`) |
| 5 | `LetterNumberService` menyusun format nomor surat baku secara otomatis dan mengunci status menjadi `Used` | | Contoh pembentukan nomor otomatis: `B-1/0908/HM.08/IX/2026` (anti-duplikasi nomor urut) |
| 6 | Jika **Sinkronisasi Spreadsheet**: Sistem menjalankan `GoogleSpreadsheetSyncService` (*Pull / Push* 2 Arah) | | Menyelaraskan data nomor surat secara dua arah antara aplikasi dengan Google Sheets API |
| 7 | Jika **Impor/Ekspor Excel**: Sistem memproses unggahan template Excel atau mengunduh **Export Excel 16 Sheet** | | Menghasilkan file `.xlsx` yang berisi rekapitulasi terpisah untuk seluruh 16 jenis workbook naskah dinas sekaligus |
| 8 | Menyimpan seluruh perubahan buku register dan log audit penomoran ke dalam Database SiTrack | | Nomor berstatus `Used` dikunci secara permanen untuk menjaga integritas audit arsip negara |
| 9 | Selesai | | Stok nomor dan buku register terbarui secara *real-time* di Dashboard dan Portal Publik |

| | `${jabatan_pengirim}`,<br><br>`${ttd_pengirim}`<br><br>`${nama_pengirim}` |
| :--- | :--- |
