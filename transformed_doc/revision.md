# REVISI LAPORAN KERJA PRAKTIK - RINGKASAN DISKUSI

Berikut adalah rangkuman poin-poin penting dan rekomendasi perubahan yang perlu Anda terapkan pada dokumen `LAPORAN.md` (atau `LAPORAN.docx` Anda) dan diagram-diagramnya, berdasarkan diskusi kita sebelumnya.

---

## **1. ERD (Entity-Relationship Diagram)**

*   **Status:** Kode PlantUML untuk ERD telah dibuat dan disimpan di `transformed_doc/erd.puml`.
*   **Tindakan:**
    *   Gunakan kode tersebut untuk menghasilkan gambar ERD.
    *   Sisipkan gambar ERD yang telah dihasilkan ke dalam laporan Anda di bagian "Perancangan Sistem" atau sub-bagian yang sesuai.
    *   Pastikan deskripsi tekstual mengenai desain database di laporan Anda konsisten dengan ERD yang baru.

---

## **2. Diagram Urutan (Sequence Diagrams)**

### **A. Gambar I. 4 sequence diagram user mengirim surat**
*   **Isu Utama:** Perlu klarifikasi antara `PengajuanSurat` dan `Surat`, serta penambahan pemilihan `jenis_surat`.
*   **Rekomendasi:**
    *   **Pemisahan Diagram:** Sangat disarankan untuk membuat **dua diagram urutan terpisah**:
        1.  **"Sequence Diagram - Mengajukan Surat oleh Pengguna"**: Fokus pada proses pengguna mengajukan permintaan (`pengajuan_surats`).
        2.  **"Sequence Diagram - Proses Pengajuan Menjadi Surat (oleh Staff/Admin)"**: Fokus pada bagaimana staff/admin memproses `pengajuan_surats` dan menghasilkan `surat` aktual.
    *   **Detail Alur "Mengajukan Surat":**
        *   Tambahkan langkah di mana `Pengguna` memilih `jenis_surat`.
        *   Pastikan interaksi awal adalah untuk membuat record `pengajuan_surats`.
        *   Ganti "Surat" menjadi "PengajuanSurat" untuk langkah-langkah awal.
        *   Perjelas bahwa status "Menunggu Persetujuan" berlaku untuk `pengajuan_surats`.

### **B. Gambar I. 5 sequence diagram admin melakukan pengarsipan**
*   **Isu Utama:** Komponen "Arsip" redundan karena pengarsipan dilakukan dengan update status di tabel `surat`.
*   **Rekomendasi:**
    *   **Hapus Komponen "Arsip"**: `LayananArsip` harus berinteraksi langsung dengan `Surat` (model/tabel).
    *   **Perbarui Alur:** Tunjukkan `LayananArsip` melakukan `update status` di tabel `surat` menjadi 'archived' dan mengisi `tanggal_arsip`.

### **C. Gambar I. 6 sequence admin mencari surat di arsip**
*   **Isu Utama:** Komponen "Arsip" redundan dan alur filter data tidak efisien.
*   **Rekomendasi:**
    *   **Hapus Komponen "Arsip"**: `LayananArsip` harus langsung mengkueri `Surat` (model/tabel).
    *   **Perbarui Alur:** Tunjukkan `LayananArsip` memanggil `Surat` dengan `getFilteredSurat(kataKunci)` dan `Surat` mengembalikan `daftarSurat`.

### **D. Gambar I. 7 tracking surat oleh user atau admin**
*   **Isu Utama:** Diagram ini hanya mencakup tracking terautentikasi, padahal ada fitur tracking publik.
*   **Rekomendasi:**
    *   **Pemisahan Diagram:** Buat **dua diagram urutan terpisah**:
        1.  **"Sequence Diagram - Tracking Surat (Pengguna/Admin Terautentikasi)"**: Diagram yang ada, dengan perbaikan typo dan penambahan validasi akses.
        2.  **"Sequence Diagram - Tracking Surat (Akses Publik)"**: Diagram baru yang dimulai dengan `Pengguna Publik` memasukkan `tracking_token` tanpa login, lalu berinteraksi dengan `LayananPublicTracking` dan `PengajuanSurat`.

### **E. Gambar I. 8 sequence pengarsipan oleh user**
*   **Isu Utama:** Komponen "Arsip" redundan dan alur tidak efisien.
*   **Rekomendasi:**
    *   **Hapus Komponen "Arsip"**: `LayananArsip` harus berinteraksi langsung dengan `Surat` (model/tabel).
    *   **Perbarui Alur:** Tunjukkan `LayananArsip` melakukan `update status` di tabel `surat` menjadi 'archived' dan mengisi `tanggal_arsip` serta `user_pengarsip_id`.

### **F. Gambar I. 9 sequence pencarian arsip oleh user**
*   **Isu Utama:** Komponen "Arsip" redundan dan alur filter data tidak efisien.
*   **Rekomendasi:**
    *   **Hapus Komponen "Arsip"**: `LayananArsip` harus langsung mengkueri `Surat` (model/tabel).
    *   **Perbarui Alur:** Tunjukkan `LayananArsip` memanggil `Surat` dengan `query surat dengan kondisi: status = 'archived', user_id = currentUserId, kataKunci` dan `Surat` mengembalikan `daftar surat hasil pencarian`.

---

## **3. Diagram Aktivitas (Activity Diagrams)**

### **A. Gambar I. 10 activity upload surat oleh user**
*   **Isu Utama:** Perlu klarifikasi `PengajuanSurat` dan penambahan pemilihan `jenis_surat`.
*   **Rekomendasi:**
    *   Tambahkan aktivitas "Pilih Jenis Surat" setelah "Akses sistem".
    *   Ganti "Simpan surat" menjadi "Buat Pengajuan Surat (termasuk file)".
    *   Ganti "Tentukan tujuan surat" menjadi "Lengkapi Detail Pengajuan (termasuk tujuan)".
    *   Ganti "Tampilkan status 'surat dikirim'" menjadi "Tampilkan status 'Pengajuan berhasil dikirim, menunggu persetujuan'".
    *   Tambahkan decision points untuk "Penyimpanan berhasil?" dan "Tujuan valid?".

### **B. Gambar I. 11 pengarsipan dan pencarian surat oleh admin atau user**
*   **Isu Utama:** Diagram ini menggabungkan dua proses berbeda yang membingungkan.
*   **Rekomendasi:**
    *   **Pemisahan Diagram:** Buat **dua diagram aktivitas terpisah**:
        1.  **"Activity Diagram - Pengarsipan Surat oleh Admin"**: Fokus pada alur admin mengarsipkan surat (update status di tabel `surat`).
        2.  **"Activity Diagram - Pencarian Arsip oleh User"**: Fokus pada alur user mencari surat arsip miliknya (query tabel `surat` dengan filter `user_id` dan `status='archived'`).
    *   **Perbaikan Umum:** Gunakan tata bahasa yang konsisten, hilangkan duplikasi aktivitas, dan tambahkan decision points untuk validasi role.

### **C. Gambar I. 12 tracking surat oleh user atau admin**
*   **Isu Utama:** Diagram ini hanya mencakup tracking terautentikasi, padahal ada fitur tracking publik.
*   **Rekomendasi:**
    *   **Pemisahan Diagram:** Buat **dua diagram aktivitas terpisah**:
        1.  **"Activity Diagram - Tracking Surat (Pengguna/Admin Terautentikasi)"**: Diagram yang ada, dengan perbaikan typo, penambahan decision points untuk validasi `SuratID` dan akses, serta validasi hak akses user.
        2.  **"Activity Diagram - Tracking Surat (Akses Publik)"**: Diagram baru yang dimulai dengan `Pengguna Publik` memasukkan `tracking_token` tanpa login, lalu mengambil data `PengajuanSurat` dan riwayat status.

---

## **4. Diagram Kasus Penggunaan (Use Case Diagram) & Skenario**

*   **Status:** Struktur diagram use case telah direvisi secara konseptual. Skenario untuk "Login", "Logout", "Mengajukan Surat", "Melacak Pengajuan (Authenticated & Public)", "Memproses Pengajuan", dan "Mengarsipkan Surat" telah disempurnakan.
*   **Tindakan:**
    *   **Perbarui Diagram Use Case:** Buat ulang gambar diagram use case Anda berdasarkan struktur yang disempurnakan, termasuk use case baru seperti "Mengelola Pengguna & Hak Akses", "Mengelola Jenis Surat", "Mengelola Pengaturan Sistem", "Memproses Pengajuan" (dengan extend untuk Menyetujui/Menolak), dan "Mendisposisikan Surat".
    *   **Revisi Skenario:** Pastikan semua skenario use case (termasuk yang belum kita bahas secara detail) diperbarui agar selaras dengan diagram use case yang baru dan logika sistem yang telah kita diskusikan. Perhatikan:
        *   **Aktor:** Pastikan aktor yang benar melakukan use case.
        *   **Prasyarat:** Perbarui prasyarat agar akurat.
        *   **Alur Utama & Alternatif:** Sesuaikan langkah-langkah dengan detail implementasi dan penanganan error yang lebih baik.
        *   **Pasca-kondisi:** Pastikan pasca-kondisi mencerminkan hasil akhir yang akurat.

---

## **5. Tinjauan Konten Tekstual `LAPORAN.md`**

*   **Tindakan:**
    *   **Konsistensi Umum:** Baca ulang seluruh laporan Anda. Pastikan semua deskripsi sistem, fitur, dan proses konsisten dengan diagram dan skenario use case yang telah diperbarui.
    *   **BAB I. PENDAHULUAN:**
        *   **Latar Belakang:** Pastikan mencerminkan masalah yang diatasi oleh sistem saat ini.
        *   **Identifikasi Masalah & Batasan Masalah:** Sesuaikan jika ada perubahan scope atau pemahaman baru.
        *   **Maksud dan Tujuan:** Pastikan tujuan sistem yang dijelaskan sesuai dengan fitur yang diimplementasikan.
        *   **Metode Kerja Praktik (Waterfall):** Pastikan deskripsi setiap fase Waterfall (Analisis Kebutuhan, Perancangan, Implementasi, Pengujian, Pemeliharaan) secara akurat mencerminkan apa yang *benar-benar Anda lakukan* dalam proyek ini.
    *   **BAB III. ANALISIS DAN PERANCANGAN:**
        *   **Analisis Sistem yang Berjalan:** Perbarui jika ada perubahan dalam pemahaman Anda tentang sistem manual.
        *   **Analisis Kebutuhan Sistem:** Perbarui bagian ini untuk merujuk pada skenario use case yang telah Anda buat.
        *   **Perancangan Sistem:** Ini adalah bagian krusial. Sisipkan ERD, diagram urutan, diagram aktivitas, dan diagram use case yang telah diperbarui di sini. Jelaskan setiap diagram secara detail, mengacu pada koreksi dan penyempurnaan yang telah kita diskusikan.
    *   **BAB IV. IMPLEMENTASI DAN PENGUJIAN:**
        *   Perbarui bagian ini untuk mencerminkan implementasi aktual dan hasil pengujian. Jika Anda melakukan unit testing, integration testing, atau UAT, jelaskan secara rinci.

---

## **6. Bagian yang Hilang/Tambahan**

*   **Tindakan:**
    *   **BAB V. KESIMPULAN DAN SARAN:** Tulis bagian ini. Ringkas temuan utama, apakah tujuan tercapai, dan berikan saran konkret untuk pengembangan sistem di masa depan.
    *   **DAFTAR PUSTAKA:** Pastikan semua sumber yang Anda gunakan (termasuk referensi untuk UML/PlantUML jika ada) tercantum dengan format yang benar.
    *   **LAMPIRAN:** Sertakan semua diagram yang telah Anda hasilkan (ERD, Sequence, Activity, Use Case) dalam format gambar.

---

**Fokus utama Anda sekarang adalah memperbarui semua diagram visual dan kemudian menyelaraskan semua teks dalam laporan Anda dengan diagram dan skenario yang telah kita sempurnakan.**

Semoga berhasil dengan seminar Anda! Aamiin.
