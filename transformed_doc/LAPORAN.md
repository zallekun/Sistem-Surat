**LAPORAN KERJA PRAKTIK**

**PERANCANGAN SISTEM PENGIRIMAN SURAT MENGGUNAKAN WATERFALL**

Diajukan untuk Memenuhi Syarat Kelulusan

Mata Kuliah Kerja Praktik

Jenjang Strata 1 pada Program Studi Teknik Informatika

Universitas Jenderal Achmad Yani

![This image is the official emblem (logo) of Universitas Jenderal Achmad Yani (UNJANI), located in Cimahi, Indonesia. The emblem has a shield-like shape with a green background and a silver border. Key elements include: - The text "UNIVERSITAS JENDERAL ACHMAD YANI" in yellow, forming a circle near the top. - The word "CIMAHI" at the bottom. - A central design featuring a golden torch with red flames, symbolizing knowledge and spirit. - White decorative elements surrounding the torch. - An open book at the base of the torch with the words "NUSA PUTRA." - The Indonesian national emblem, Garuda Pancasila, at the top center. The overall design represents education, enlightenment, and national pride.](./LAPORAN_images/image_001.png)

Disusun oleh :

**Rezal Suryadi Putra**

NIM : 2250081107

**Fauzan Prasetiyo**

NIM : 2250081097

|  |  |
| --- | --- |
|  |  |
|  | |

**PROGRAM STUDI INFORMATIKA**

**FAKULTAS SAINS DAN INFORMATIKA**

**UNIVERSITAS JENDERAL ACHMAD YANI**

**2025**

![This image is the official logo of **Universitas Jenderal Achmad Yani (UNJANI) Cimahi**. The logo features a green shield with a white and silver border. Inside the shield, there are red and white stylized wings or flames, a yellow torch, and an open book at the bottom. At the top, there is a portrait of General Achmad Yani surrounded by a yellow laurel wreath. The text "UNIVERSITAS JENDERAL ACHMAD YANI" is written in yellow around the upper part of the shield, and "CIMAHI" is written at the bottom. The logo also includes several yellow stars arranged in a circular pattern.](./LAPORAN_images/image_002.png)

# LEMBAR PERNYATAAN

**KEASLINAN LAPORAN KERJA PRAKTIK**

Kami yang bertandatangan di bawah ini, dengan ini menyatakan bahwa Laporan

Kerja Praktik yang telah kami buat dengan judul sebagai berikut :

**PERANCANGAN SISTEM PENGIRIMAN SURAT MENGGUNAKAN WATERFALL**

Merupakan hasil karya kami. Laporan beserta sistem yang telah dibuat merupakan

hasil pekerjaan kami sepenuhnya. Ide, pendapat, atau materi yang berasal dari

sumber lain telah dikutip dengan cara penulisan referensi yang sesuai dan baku.

Demikian pernyataan ini telah kami buat.

Cimahi, 18 September 2025

# KATA PENGANTAR

Pertama-tama kami sebagai penyusun memanjatkan puji serta syukur kepada Allah SWT, Yang Maha Pengasih lagi Maha Penyayang telah memberikan berkah dan anugerah-Nya kepada kami sehingga penulis mampu menyelesaikan kerja praktik ini sebaik-baiknya dengan judul "PERANCANGAN SISTEM PENGIRIMAN SURAT MENGGUNAKAN WATERFALL". Kerja praktik ini merupakan salah satu syarat untuk memenuhi kelulusan jenjang Strata 1 pada program studi Informatika Universitas Jenderal Achmad Yani. Kami menyadari masih terdapat banyak kekurangan dalam kerja praktik ini, baik penulisan maupun aplikasinya sendiri. Oleh karena itu penulis mengharapkan saran dan kritik yang dapat membangun hasil kerja praktik ini lebih baik lagi.

Tidak lupa kami ucapkan terima kasih kepada dosen pembimbıng kamı, yaitu Bapa Agus Komarudin, S.Kom., M.T. dan juga pembimbing sekaligus penanggungjawab lapangan kerja praktik kami yaitu Bapa Romy dan Bapak Juhana, S.E.

Akhir kata, semoga hasil kerja praktik ini dapat bermanfaat bagi penulis khususnya, serta bagi seluruh pihak yang berkepentingan pada umumnya. Semoga Allah SWT selalu melimpahkan karunia-Nya pada kita semua. Aamiin.

# ABSTRAK

Perkembangan pesat dalam teknologi informasi telah menjadi pendorong utama dalam transformasi digital di berbagai bidang, termasuk tata kelola administrasi. Salah satu permasalahan yang masih dihadapi oleh Fakultas Sains dan Informatika Universitas Jenderal Achmad Yani adalah pengelolaan surat yang masih dilakukan secara manual, sehingga berpotensi menimbulkan keterlambatan, kehilangan data, dan inefisiensi dalam distribusi informasi. Untuk mengatasi hal tersebut, dikembangkan Sistem Pengiriman Surat FSI (SIPESUT-FSI) berbasis web yang bertujuan untuk mengotomatisasi proses pengiriman, pencatatan, dan pelacakan surat. Sistem ini dirancang agar lebih terstruktur, cepat, dan transparan sehingga memudahkan pegawai dalam mendistribusikan serta memantau surat masuk maupun keluar. Dengan penerapan aplikasi ini, diharapkan efisiensi dan akurasi dalam pengelolaan surat dapat meningkat, serta mendukung terciptanya tata kelola administrasi yang lebih efektif di Fakultas Sains dan Informatika Universitas Jenderal Achmad Yani.

Kata kunci : teknologi informasi, administrasi digital, sistem pengiriman surat, efisiensi.

DAFTAR ISI

[LEMBAR PERNYATAAN ii](#_Toc209114330)

[KATA PENGANTAR iii](#_Toc209114331)

[ABSTRAK iv](#_Toc209114332)

[DAFTAR GAMBAR ii](#_Toc209114333)

[BAB I. PENDAHULUAN 1](#_Toc209114334)

[I.1. Latar Belakang 1](#_Toc209114335)

[I.2. Identifikasi masalah 2](#_Toc209114336)

[I.3. Batasan masalah 2](#_Toc209114337)

[I.4. Maksud dan tujuan 2](#_Toc209114338)

[I.5. Metode kerja praktik 3](#_Toc209114339)

[I.6. Sistematika penulisan 4](#_Toc209114340)

[BAB II. LANDASAN TEORI 6](#_Toc209114341)

[II.1. Waterfall 6](#_Toc209114342)

[BAB III. ANALISIS DAN PERANCANGAN 8](#_Toc209114343)

[III.1. Latar belakang perusahaan 8](#_Toc209114344)

[III.2. Visi dan Misi 9](#_Toc209114345)

[III.3. Analisis sistem yang berjalan 9](#_Toc209114346)

[III.4. Analisis kebutuhan sistem 11](#_Toc209114347)

[III.5. Perancangan sistem 11](#_Toc209114348)

[III.5.A. Rancangan proses 11](#_Toc209114349)

[III.5.B. Sequence diagram 12](#_Toc209114350)

[III.5.C. Activity diagram 16](#_Toc209114351)

[III.5.D. Usecase diagram 19](#_Toc209114352)

[BAB IV. IMPLEMENTASI DAN PENGUJIAN 23](#_Toc209114353)

# DAFTAR GAMBAR

[Gambar I. 1 struktur waterfall 6](#_Toc209117144)

[Gambar I. 2 struktur organisasi FSI 8](#_Toc209117145)

[Gambar I. 3 alur sistem berjalan 9](#_Toc209117146)

[Gambar I. 4 sequence diagram user mengirim surat 12](#_Toc209117147)

[Gambar I. 5 sequence diagram admin melakukan pengarsipan 13](#_Toc209117148)

[Gambar I. 6 sequence admin mencari surat di arsip 13](#_Toc209117149)

[Gambar I. 7 tracking surat oleh user atau admin 14](#_Toc209117150)

[Gambar I. 8 sequence pengarsipan oleh user 15](#_Toc209117151)

[Gambar I. 9 sequence pencarian arsip oleh user 15](#_Toc209117152)

[Gambar I. 10 activity upload surat oleh user 16](#_Toc209117153)

[Gambar I. 11 pengarsipan dan pencarian surat oleh admin atau user 17](#_Toc209117154)

[Gambar I. 12 tracking surat oleh user atau admin 18](#_Toc209117155)

[Gambar I. 13 usecase diagram 19](#_Toc209117156)

# PENDAHULUAN

## Latar Belakang

Perkembangan teknologi di era ini mendorong transformasi digital di berbagai sektor, termasuk administrasi perkantoran. Salah satu proses yang masih sering berjalan secara manual dan kurang maksimal adalah sistem pengiriman surat. Saat ini, proses pengiriman surat di FSI Unjani masih dilakukan secara manual, menyebabkan beberapa kendala dan hambatan dalam efisiensi dan akurasi. Salah satu masalah utama dari sistem manual ini adalah ketidakseimbangan dalam distribusi surat dan alur kerja yang tidak efisien, yang memengaruhi kelancaran komunikasi dan pengambilan keputusan.

Kekurangan dari sistem pengiriman surat manual di FSI Unjani mencakup beberapa aspek yang perlu segera diatasi. Pertama, sering terjadi surat hilang atau tidak sampai tepat waktu akibat kesalahan manusia atau ketidak telitian dalam pencatatan dan distribusi. Hal ini berakibat pada penundaan informasi penting, yang dapat merugikan berbagai pihak. Selain itu, proses pengiriman manual juga memerlukan waktu dan tenaga yang signifikan dari staf administrasi, karena membutuhkan koordinasi manual dan pencatatan fisik untuk setiap surat yang masuk dan keluar. Keterbatasan ini menghambat produktivitas dan membebani sumber daya yang seharusnya dapat dialokasikan untuk tugas-tugas yang lebih strategis.

Melihat kendala-kendala yang dihadapi, FSI Unjani perlu mengadopsi sebuah sistem pengiriman surat yang terintegrasi dan otomatis. Dengan adanya sistem ini, proses pengiriman surat dapat diotomatisasi, mengurangi risiko kesalahan, dan memastikan setiap surat tercatat dan terdistribusi dengan akurat. Implementasi sistem otomatisasi ini juga akan membantu menghemat waktu dan tenaga yang sebelumnya digunakan untuk koordinasi manual, sehingga staf dapat fokus pada tugas-tugas administratif lain yang lebih penting.

Penggunaan aplikasi pengiriman surat akan membawa berbagai manfaat signifikan. Dengan otomatisasi proses, aplikasi ini akan meningkatkan efisiensi dan akurasi, mengurangi risiko surat hilang, dan meminimalkan keterlambatan. Selain itu, implementasi sistem ini juga akan membantu menghemat waktu dan tenaga, sehingga pihak terkait dapat fokus pada tugas-tugas yang lebih produktif dan strategis. Dosen, staf, dan mahasiswa akan mendapatkan alur komunikasi yang lebih terstruktur, konsisten, dan dapat diandalkan, yang pada akhirnya akan meningkatkan kualitas layanan administrasi bagi semua pihak yang terlibat di FSI Unjani.

## Identifikasi masalah

Proses pengiriman surat di FSI Unjani saat ini masih dilakukan secara manual, menimbulkan serangkaian masalah yang menghambat efisiensi dan akurasi. Petugas harus menghadapi kendala seperti potensi tumpang tindih data akibat pencatatan manual, yang berisiko menyebabkan surat tidak sampai ke penerima yang tepat. Selain itu, rekapitulasi surat masuk dan keluar yang masih dilakukan secara manual memakan banyak waktu dan tenaga, menghambat produktivitas staf administrasi. Kendala lain yang tidak kalah penting adalah sulitnya melacak status surat secara real-time, sehingga dapat menyebabkan terjadi nya miskomunikasi dan penundaan informasi. Untuk mengatasi masalah-masalah ini, kami mengusulkan pengembangan sebuah sistem digital yang dapat mengotomatisasi seluruh proses pengiriman surat, dari pencatatan hingga pelacakan, sehingga alur kerja menjadi lebih efisien dan terintegrasi.

## Batasan masalah

- Pengguna akan memiliki hak akses terbatas sesuai perannya
- Sistem yang akan dikembangkan khusus diperuntukkan bagi Fakultas FSI dan tidak mencakup fakultas lain
- Sistem akan dikembangkan berbasis web dan dioptimalkan untuk desktop. Meski dapat diakses via perangkat mobile, namun tampilan dan fungsi optimal pada perangkat komputer.
- Sistem ini berdiri sendiri dan tidak terintegrasi dengan sistem informasi akademik universitas atau aplikasi lain yang mungkin digunakan oleh Fakultas FSI.

## Maksud dan tujuan

Maksud :

- Mempermudah proses pengiriman surat
- Mengoptimalkan penggunaan teknologi
- Meningkatkan efisiensi dan akurasi pengiriman surat
- Mengembangkan kemampuan kerja tim dan komunikasi

Tujuan :

- Tujuan pembuatan sistem pengiriman surat yang akan dikembangkan dan digunakan oleh Fakultas Sains dan Informatika (FSI) Universitas Jenderal Achmad Yani (Unjani) adalah untuk meningkatkan efisiensi dan akurasi dalam pengelolaan surat. Sistem ini akan mengotomatisasi seluruh proses pengiriman, dari pencatatan hingga pelacakan, serta dapat terintegrasi dengan bagian administrasi untuk meminimalkan kesalahan manusia, mempercepat alur kerja, dan memastikan setiap surat tercatat dan tersampaikan dengan tepat waktu.

## Metode kerja praktik

Dalam pelaksanaan kerja praktik, kami menggunakan dua metode utama untuk memastikan keberhasilan proyek: Metode Pengumpulan Data dan Metode Pengembangan Sistem. Metode Pengumpulan Data berfungsi untuk mengumpulkan informasi yang diperlukan agar dapat memahami masalah secara mendalam dan merancang solusi yang tepat, sementara Metode Pengembangan Sistem adalah serangkaian langkah terstruktur yang digunakan untuk merancang dan membangun aplikasi, memastikan seluruh proses pengembangan berjalan sistematis, efisien, dan sesuai dengan kebutuhan.

- Metode Pengumpulan Data
- Wawancara (Interview): Melakukan tanya jawab langsung dengan pihak terkait, yaitu staf administrasi, dosen, dan pihak yang terlibat dalam proses manual saat ini. Tujuannya adalah untuk menggali informasi secara rinci mengenai alur kerja saat ini, masalah-masalah yang sering muncul, dan kebutuhan spesifik yang diharapkan dari sistem baru.
- Observasi (Observation): Melakukan pengamatan langsung di lapangan untuk melihat proses kerja saat ini secara real-time. Hal ini penting untuk memvalidasi informasi yang didapat dari wawancara dan studi pustaka, serta menemukan kendala yang mungkin tidak terungkap melalui cara lain.
- Metode Pengembangan Sistem
- Analisis Kebutuhan (Requirement Analysis): Menganalisis semua data yang sudah dikumpulkan dari metode pengumpulan data. Tahap ini berfungsi untuk mendefinisikan dengan jelas apa saja fitur dan fungsi yang harus dimiliki oleh sistem. Hasilnya adalah dokumen yang berisi spesifikasi kebutuhan fungsional dan non-fungsional.
- Perancangan Sistem (System Design): Merancang arsitektur sistem, desain antarmuka pengguna (UI/UX), basis data, dan alur proses. Pada tahap ini, dibuat sketsa atau mockup visual dari aplikasi yang akan dibangun, termasuk desain tabel-tabel basis data yang akan digunakan untuk menyimpan informasi.
- Implementasi dan Pengkodean (Implementation and Coding): Menerjemahkan rancangan sistem menjadi kode program. Pada tahap ini, tim pengembang mulai menulis kode, membangun basis data, dan mengintegrasikan semua komponen agar dapat berfungsi sesuai rancangan.
- Pengujian (Testing): Melakukan serangkaian pengujian untuk memastikan sistem bekerja dengan baik dan bebas dari bug. Pengujian ini mencakup pengujian fungsional (memastikan setiap fitur bekerja), pengujian integrasi (memastikan komponen-komponen saling terhubung dengan baik), dan pengujian penerimaan pengguna (UAT) untuk memastikan sistem sesuai dengan kebutuhan pengguna.
- Penerapan dan Pemeliharaan (Deployment and Maintenance): Menerapkan sistem ke lingkungan produksi agar dapat digunakan oleh pengguna sebenarnya. Setelah sistem digunakan, tahap pemeliharaan dilakukan untuk memperbaiki kesalahan yang ditemukan, melakukan pembaruan fitur, dan memastikan sistem tetap berjalan dengan optimal.

## Sistematika penulisan

### 1. BAB 1 : PENDAHULUAN, Bab ini menjelaskan latar belakang masalah, rumusan masalah, batasan masalah, maksud dan tujuan, metodologi pelaksaan kerja praktik serta sistematika penulisan dari laporan akhir.
### 2. BAB 2 : LANDASAN TEORI, Bab ini menjelaskan uraian mengenai teori – teori yang digunakan dalam pembangunan aplikasi ini.
### 3. BAB 3 : ANALISIS DAN PERANCANGAN, Bab ini menjelaskan tentang sejarah singkat perusahaan, strutur organisasi, analisis prosedur sistem yang sedang berjalan, evaluasi sistem, perancangan sistem yang diusulkan.
### 4. BAB 4 : IMPLEMENTASI DAN PENGUJIAN, Bab ini menjelaskan tentang implementasi dari hasil perancangan untuk menghasilkan aplikasi.
### 5. BAB 5 : KESIMPULAN DAN SARAN, Bab ini memberikan kesimpulan pembangunan aplikasi yang telah dilakukan serta saran untuk mengembangkan dan perbaikan aplikasi yang dapat dilakukan.
### 6. DAFTAR PUSTAKA : Daftar pustaka merupakan suatu daftar yang didalamnya mencatumkan nama pengarang, judul buku, penerbit, tahun terbit dan hal-hal lainnya yang terkait. Hal ini dibuat untuk mempermudah pembaca yang ingin meninjau lebih jauh tentang apa yang sudah ditulis dan sebagai acuan untuk melakukan pengecakan apakah sudah sesuai dengan buku yang tertera dalam daftar pustaka.
### 7. LAMPIRAN : Lampiran berisi keterangan tambahan yang berkaitan dengan isi dokumen. Keterangan tambahan ini dimaksudkan agar pembaca mendapat gambaran lebih menyeluruh akan proses dari penyusunan dokumen

# LANDASAN TEORI

## Waterfall

Waterfall model adalah sebuah contoh dari proses perencanaan, dimana semua proses kegiatan harus terlebih dahulu direncanakandan dijadwalkan sebelum dikerjakan.Dari pengertian diatas bisa menyimpulkan bahwa metodologi waterfall adalah prosedur pemecahan masalah yang diteliti dengan menggambarkan pendekatan yang cukup sistematis juga berurutan pada pembangunan software. Metodologi waterfall dilakukan melalui beberapa tahap yaitu requirements analysis, design, development, testing dan maintenance.Tahapan–tahapan dalam penelitian tersebut diilustrasikan dalam diagram penelitian.

![This image illustrates the **Waterfall Model** of software development. It is a linear and sequential approach where each phase must be completed before the next begins. The phases shown in the diagram are: 1. **Requirement**: Gathering and documenting what the software must do. 2. **Design**: Planning the software architecture and components. 3. **Implementation**: Writing the actual code. 4. **Verification**: Testing the software to ensure it meets requirements. 5. **Maintenance**: Fixing issues and updating the software after deployment. Arrows indicate the flow from one phase to the next, showing that each phase depends on the completion of the previous one.](./LAPORAN_images/image_003.png)

Gambar I. struktur waterfall

Tahapan :

[replace-1-6]1. Requirement

Tahap awal dalam metode waterfall adalah pengumpulan dan analisis kebutuhan sistem. Pada tahap ini, tim pengembang berdiskusi dengan pengguna untuk memahami apa saja yang dibutuhkan dari perangkat lunak, baik dari sisi fungsionalitas maupun non-fungsionalitas. Semua kebutuhan tersebut didokumentasikan secara lengkap dalam dokumen Software Requirement Specification (SRS) yang akan menjadi acuan di tahap berikutnya, sehingga tidak terjadi kesalahpahaman antara pengguna dan pengembang.

[replace-1-6]2. Design

Setelah kebutuhan sistem jelas, tahap selanjutnya adalah perancangan perangkat lunak. Pada tahap ini, dibuat desain arsitektur sistem, perancangan database, diagram alir, antarmuka pengguna, serta rancangan modul-modul yang diperlukan. Hasil dari tahap ini biasanya berupa dokumen desain perangkat lunak atau Software Design Document (SDD) yang berfungsi sebagai cetak biru dalam proses pengkodean.

[replace-1-6]3. Implementation

Tahap implementasi merupakan proses menerjemahkan desain ke dalam bentuk kode program menggunakan bahasa pemrograman yang sesuai. Para developer mengembangkan sistem berdasarkan modul-modul yang telah dirancang sebelumnya, lalu mengintegrasikan modul-modul tersebut menjadi sebuah aplikasi utuh. Pada tahap ini, perangkat lunak mulai terlihat dan bisa dijalankan sesuai dengan kebutuhan yang sudah ditentukan.

[replace-1-6]4. Verification

Setelah perangkat lunak selesai dikembangkan, dilakukan tahap verifikasi untuk memastikan bahwa sistem sesuai dengan kebutuhan awal. Proses ini meliputi berbagai pengujian seperti unit testing, integration testing, system testing, dan acceptance testing. Tujuan dari tahap pengujian adalah untuk menemukan kesalahan, memastikan sistem berjalan dengan benar, serta menjamin kualitas perangkat lunak sebelum digunakan oleh pengguna.

[replace-1-6]5. Maintenance

Tahap terakhir adalah pemeliharaan perangkat lunak setelah sistem digunakan. Pemeliharaan mencakup perbaikan bug yang ditemukan pasca implementasi, penambahan atau perubahan fitur sesuai kebutuhan baru, serta peningkatan performa sistem agar tetap relevan. Tahap ini merupakan fase yang berkelanjutan dan sering kali berlangsung lebih lama dibandingkan tahap pengembangan, karena sistem harus terus disesuaikan dengan kebutuhan pengguna dan perkembangan teknologi

# ANALISIS DAN PERANCANGAN

## Latar belakang perusahaan

Fakultas Sains dan Informatika (FSI) merupakan salah satu Fakultas tertua di Unjani yang terbentuk tahun 1988 dengan nama Sekolah Tinggi Matematika dan Ilmu Pengetahuan Alam (STMIPA), sejak tahun 1990 institusi yang berada dibawah naungan Yayasan Kartika Eka Paksi (YKEP) dilebur menjadi Universitas Jenderal Achmad Yani dengan SK Nomor: Skep/-027/YKEP/1990 dan SK Mendikbud Nomor: 0513/1990. Maka sejak tahun 1990 STMIPA berubah menjadi Fakultas Matematika dan Ilmu Pengetahuan Alam (FMIPA), seiring dengan perkembangan sains dan teknologi maka sejak 10 November 2017 nama Fakultas ini berubah menjadi Fakultas Sains dan Informatika (FSI) dengan SK Rektor Unjani Nomor: Skep/2116/UNJANI/XI/2017. Saat ini Fakultas Sains dan Informatika Unjani mempunyai 4 Program Studi yaitu Program Studi Kimia memiliki Akreditasi B dari Badan Akreditasi Nasional Peguruan Tinggi (BAN-PT) berdasarkan Kepusan BAN PT Nomor: 506/BANPT/Akred/S/VI/2015, Program Studi Informatika memiliki Akreditasi B dari Badan Akreditasi Nasional Peguruan Tinggi (BAN-PT) berdasarkan Kepusan BAN PT Nomor: 1201/SK/BAN-PT/Akred/S/XII/2015 serta Program Studi baru yaitu Program Studi Sistem Informasi dan Program Studi Magister Kimia.

![This image shows the **organizational structure of the Faculty of Science and Informatics**. The structure is presented in a hierarchical chart with the following main components: - **Top Level:** - **Dekan (Dean)** is at the top, with three units reporting to it: - **Senat Fakultas** - **KA. Pusat Riset dan Publikasi** - **KA. GKM** - **Second Level:** - Three **Wakil Dekan (Vice Deans)**: - Wakil Dekan I - Wakil Dekan II - Wakil Dekan III - **Third Level:** - **Kabag TU** (Head of Administration) under Wakil Dekan II - **Kasubbag Akademik** (Academic Subdivision Head) under Wakil Dekan I - **Kasubbag Umum** (General Subdivision Head) under Wakil Dekan II - **Kasubbag Kemahasiswaan** (Student Affairs Subdivision Head) under Wakil Dekan III - **Lower Levels:** - Various coordinators for academic, laboratory, and administrative functions (e.g., Koord. Adm. Akademik, Koord. Adm. Umum, Koord. Adm. Laboratorium, Koord. Adm. Keuangan, Koord. Adm. Kemahasiswaan, Koord. Adm. Alumni & Tracer Study, Koord. Adm. Perpustakaan). - **KA.PRODI** (Head of Study Program), **SEK.PRODI** (Secretary of Study Program), and **HIMA** (Student Association) are shown under the academic structure. - **Legend:** - Solid lines indicate command lines (Garis Komando). - Dashed lines indicate coordination lines (Garis Koordinasi). This chart visually represents the reporting and coordination relationships within the faculty.](./LAPORAN_images/image_004.png)

Gambar I. struktur organisasi FSI

## Visi dan Misi

**Visi :**

Menjadi Fakultas yang berjiwa kebangsaan dan berwawasan lingkungan dalam bidang Sains dan Informatika untuk mendukung inovasi global.

**Misi :**

[replace-1-6]6. Memberikan pendidikan berkualitas tinggi untuk peningkatan keterampilan dan kemampuan mahasiswa dalam bidang sains dan informatika disertai pengalaman praktis yang berorientasi pada aplikasi industri dan inovasi global.

[replace-1-6]7. Mendorong pengembangan pengetahuan melalui penelitian dan pengembangan yang inovatif dan berkelanjutan dalam bidang sains dan informatika serta dengan menjalin kemitraan strategis dengan industri dan organisasi terkait untuk memfasilitasi transfer teknologi, riset terapan, dan peluang kerja bagi lulusan.

[replace-1-6]8. Memberikan kontribusi pada masyarakat melalui program dan layanan yang berfokus pada pemanfaatan sains dan informatika untuk memecahkan masalah sosial dan lingkungan.

[replace-1-6]9. Meningkatkan kualitas manajemen fakultas dan meningkatkan daya saing melalui inovasi dalam pengelolaan, sistem informasi, pengembangan sumber daya manusia, dan layanan akademik.

## Analisis sistem yang berjalan

![This image is a flowchart diagram illustrating the process flow of a letter/document management system. The steps are as follows: 1. **User/Admin login ke dalam sistem** (User/Admin logs into the system) 2. **Pengelolaan surat yang dilakukan oleh user ataupun admin** (Letter management performed by user or admin) 3. **Menentukan tujuan surat dan kirim surat** (Determine the recipient and send the letter) 4. **Proses persetujuan (Approve/Rejected)** (Approval process: Approve or Reject) 5. **Pengarsipan surat dan pencarian surat** (Archiving and searching for letters) 6. **Tracking surat yang sudah masuk kedalam arsip** (Tracking letters that have been archived) 7. **User/Admin logout dari sistem** (User/Admin logs out of the system) The flowchart uses arrows to indicate the sequence of steps, starting from login, managing and sending letters, approval, archiving, tracking, and finally logout.](./LAPORAN_images/image_005.png)

Gambar I. alur sistem berjalan

1. Analisis Kebutuhan Pengguna

- Identifikasi pengguna

|  |  |  |
| --- | --- | --- |
| NO | Pengguna | Deskripsi |
| 1 | Admin | Admin merupakan pengguna system Pingiriman Surat yang memiliki akses ke seluruh system khusus admin. Admin system ini adalah Kepala Bagian Tata Usaha. |
| 2 | User | User adalah pengguna system pengiriman surat yang hanya dapat mengakses halaman untuk user yaitu upload surat menentukan tujuan surat, mengarsipkan surat dan mentracking atau melihat status surat. |

2. Hasil indetifikasi pengguna

|  |  |  |
| --- | --- | --- |
| NO | Pengguna | Deskripsi |
| 1 | Admin | 1. Melihat surat masuk dan keluar 2. Dapat melihat alur perjalanan tugas 3. Melakukan pengarsipan 4. Dapat mencari surat yang sudah masuk kedalam arsip |
| 2 | User | * Upload surat yang akan dikirim ke tujuan * Menentukan tujuan surat * Menyetujui (approve) atau tidak menyetujui (rejected) dengan memberik keterangan jika surat tidak di setujui. * Dapat tracking surat yang sudah diupload * Dapat melakukan pengarsipan * Dapat mencari surat yang sudah diupload didalam arsip. |

## Analisis kebutuhan sistem

1. Kebutuhan fungsional

|  |  |  |
| --- | --- | --- |
| NO | Kebutuhan | Keterangan |
| 1 | Kelola User | Aktivitas yang dibutuhkan untuk proses ini yaitu:   * Melihat data Admin dan User |
| 2 | Kelola Surat | Aktivitas yang dibutuhkan untuk proses ini yaitu :   * Mengupload, mengedit isi (menentukan tujuan dll), mengarsipkan. |

2. Kebutuhan Non – fungsional

Sistem dapat diakses melalui smartphone maupun komputer yang terkoneksi internet, dengan respon kurang dari 5 detik, di mana hanya admin yang dapat melihat seluruh aktivitas user sementara user hanya dapat melihat aktivitasnya sendiri seperti tracking surat.

## Perancangan sistem

Untuk bagian ini menjelaskan bagaimana sistem dirancang untuk memenuhi

kebutuhan yang telah dianalisis. Perancangan sistem mencakup rancangan

proses, struktur data, hingga antarmuka pengguna untuk memastikan sistem

berjalan sesuai tujuan.

### Rancangan proses

Rancangan proses menggambarkan alur kerja sistem, interaksi antar

komponen, serta bagaimana data diproses dari awal hingga akhir. Salah satu

alat yang digunakan untuk memvisualisasikan alur proses adalah diagram

urutan.

### Sequence diagram

Sequence diagram menggambarkan alur interaksi antar aktor, sistem, dan komponen di dalam sistem pemantauan suhu dan kelembaban berbasis Firebase. Diagram ini menunjukkan urutan komunikasi yang terjadi secara kronologis dalam proses tertentu, seperti mulai dari upload surat hingga surat diterima sesuai dengan tujuan yang dituju sampai dengan pengarsipan.

![This image is a **UML Sequence Diagram** titled "Sequence Diagram - Unggah & Kirim Surat" (Upload & Send Letter). It visually represents the process flow for uploading and sending a letter in an application. The diagram uses vertical dashed lines to represent different entities or components: - **Pengguna** (User) - **LayananAutentikasi** (Authentication Service) - **LayananSurat** (Letter Service) - **Surat** (Letter) - **Pelacakan** (Tracking) **Process Flow:** 1. The user logs in with a username and password via the Authentication Service. 2. Upon successful access, the user uploads a letter file to the Letter Service. 3. The Letter Service creates a Letter object and confirms storage. 4. The user receives a status update: "unggah berhasil" (upload successful). 5. The user specifies the destination for the letter. 6. The Letter Service updates the letter's destination and records the status as "Menunggu Persetujuan" (Waiting for Approval) in the Tracking component. 7. The user receives a status update: "surat dikirim" (letter sent). The diagram uses arrows to show the direction of messages and interactions between the entities.](./LAPORAN_images/image_006.png)

Gambar I. sequence diagram user mengirim surat

Sequence diagram di atas menggambarkan alur proses unggah dan kirim surat, di mana pengguna terlebih dahulu login dengan username dan password melalui LayananAutentikasi untuk mendapatkan akses sistem. Setelah berhasil masuk, pengguna mengunggah file surat ke LayananSurat, yang kemudian membuat objek surat dan menyimpannya dengan mengirimkan konfirmasi penyimpanan. Selanjutnya sistem memberikan status “unggah berhasil” kepada pengguna. Pengguna kemudian menentukan tujuan surat, dan LayananSurat memperbarui data tujuan surat ke objek Surat serta mencatat status sebagai “Menunggu Persetujuan” pada Pelacakan. Terakhir, sistem mengonfirmasi pembaruan dan memberikan status “surat dikirim” kepada pengguna.

![This image is a **UML Sequence Diagram** titled **"Sequence Diagram - Admin Melihat & Mengarsipkan Surat"** (Admin Views & Archives Letters). It visually represents the interactions between different system components when an admin views and archives letters. **Participants (from left to right):** 1. **Admin** (actor) 2. **LayananAutentikasi** (Authentication Service) 3. **LayananSurat** (Letter Service) 4. **LayananArsip** (Archive Service) 5. **Surat** (Letter) 6. **Arsip** (Archive) **Main Steps:** - The admin logs in with a username and password via the authentication service. - After successful login, the admin accesses the system and requests to view incoming/outgoing letters. - The letter service retrieves the list of letters and returns it to the admin. - The admin chooses to archive a letter by its ID. - The letter service fetches the letter data, then the archive service saves it to the archive. - Confirmation of successful archiving is sent back to the admin, updating the status to "Surat Diarsipkan" (Letter Archived). **Diagram Features:** - Horizontal arrows represent messages or method calls between participants. - Vertical dashed lines represent the lifelines of each participant. - The process flows from top to bottom, showing the sequence of interactions.](./LAPORAN_images/image_007.png)

Gambar I. sequence diagram admin melakukan pengarsipan

Sequence diagram di atas menjelaskan proses admin dalam melihat dan mengarsipkan surat. Pertama, admin login menggunakan username dan password melalui LayananAutentikasi untuk memperoleh akses sistem. Setelah masuk, admin memilih untuk melihat surat masuk dan keluar, lalu LayananSurat mengambil daftar surat dari objek Surat dan mengembalikannya sehingga dapat ditampilkan ke admin. Ketika admin memilih untuk mengarsipkan surat tertentu, sistem memanggil fungsi arsipkan surat berdasarkan ID, mengambil data surat sesuai ID, lalu menyimpannya ke Arsip melalui LayananArsip. Setelah proses penyimpanan berhasil, sistem memberikan konfirmasi penyimpanan dan menginformasikan ke admin bahwa status surat berubah menjadi “Surat Diarsipkan”

![This image is a **UML Sequence Diagram** titled **"Admin Mencari Surat di Arsip"** (Admin Searches for Letters in Archive). It illustrates the process flow when an admin searches for a letter in an archive system. The diagram includes the following participants (from left to right): 1. **Admin** (actor) 2. **LayananAutentikasi** (Authentication Service) 3. **LayananArsip** (Archive Service) 4. **Arsip** (Archive) 5. **Surat** (Letter) **Process Flow:** - The Admin logs in with a username and password to the Authentication Service. - After accessing the system, the Admin sends a search request (`cariSurat(kataKunci)`) to the Archive Service. - The Archive Service forwards the search request to the Archive, which then filters the letter data in the Letter component. - The Letter component returns the search results to the Archive, which sends the list of search results back to the Archive Service. - The Archive Service displays the search results to the Admin. The diagram uses arrows to show the sequence of messages between the components, representing the flow of actions in the search process.](./LAPORAN_images/image_008.png)

Gambar I. sequence admin mencari surat di arsip

Sequence diagram di atas menggambarkan proses admin dalam mencari surat yang sudah diarsipkan. Pertama, admin login menggunakan username dan password melalui LayananAutentikasi untuk mendapatkan akses sistem. Setelah berhasil masuk, admin melakukan pencarian surat dengan memasukkan kata kunci, lalu LayananArsip memproses permintaan dengan mencari surat di Arsip, yang kemudian memfilter data surat terkait dan mengembalikan hasil pencarian. Hasil pencarian berupa daftar surat yang sesuai dengan kata kunci dikirim kembali ke LayananArsip dan ditampilkan kepada admin sebagai output pencarian.

![This image is a **sequence diagram** for a "Tracking Surat (User/Admin)" system, shown in a web browser window. The diagram illustrates the interactions between different actors and system components involved in tracking a letter (surat). **Actors and Components:** - **Pengguna (User)** - **Admin** - **LayananAutentikasi (Authentication Service)** - **LayananSurat (Letter Service)** - **Surat (Letter)** - **Pelacakan (Tracking)** **Main Interactions:** 1. **Login Process:** - Both Pengguna and Admin send a `login(username, password)` request to LayananAutentikasi. - LayananAutentikasi processes the login and grants system access. 2. **Tracking Letter:** - Pengguna/Admin sends `lacakSurat(suratId)` (track letter by ID) to LayananSurat. - LayananSurat requests letter data from Surat and receives the data. - LayananSurat requests status history from Pelacakan and receives the history. 3. **Display Status:** - The status of the letter is returned and displayed to Pengguna/Admin. **Purpose:** The diagram visually explains the step-by-step process of user/admin authentication and letter tracking, showing how data flows between users and system components.](./LAPORAN_images/image_009.png)

Gambar I. tracking surat oleh user atau admin

Sequence diagram di atas menjelaskan proses tracking surat yang dapat dilakukan baik oleh pengguna maupun admin. Pertama, baik pengguna maupun admin melakukan login menggunakan username dan password melalui LayananAutentikasi untuk mendapatkan akses ke sistem. Setelah berhasil masuk, mereka dapat melakukan pelacakan surat dengan memasukkan ID surat. Permintaan lacak surat diteruskan ke LayananSurat, yang kemudian mengambil data surat dari objek Surat serta riwayat status dari Pelacakan. Data dan riwayat status surat kemudian dikembalikan ke sistem, sehingga pengguna maupun admin dapat melihat status terkini surat yang dilacak.

![This image is a **sequence diagram** titled "Sequence Diagram - Pengarsipan Surat oleh User" (Letter Archiving by User). It illustrates the process flow for a user archiving a letter in an information system. The diagram uses standard UML notation with actors and lifelines. **Participants (from left to right):** 1. **Pengguna** (User) 2. **LayananAutentikasi** (Authentication Service) 3. **LayananArsip** (Archiving Service) 4. **Surat** (Letter) 5. **Arsip** (Archive) **Main Steps:** 1. The user logs in with a username and password to the authentication service. 2. After successful authentication, the user accesses the system. 3. The user requests to archive a letter by calling `arsipkanSurat(suratId)` on the archiving service. 4. The archiving service retrieves the letter by ID from the letter service. 5. The letter service returns the letter data. 6. The archiving service saves the letter to the archive. 7. The archive confirms the storage. 8. The archiving service returns a status to the user: "Surat berhasil diarsipkan" (Letter successfully archived). The diagram shows the interactions and message flow between the user and the system components for archiving a letter.](./LAPORAN_images/image_010.png)

Gambar I. sequence pengarsipan oleh user

Sequence diagram di atas menggambarkan proses pengarsipan surat oleh pengguna. Pertama, pengguna login dengan username dan password melalui LayananAutentikasi untuk mendapatkan akses sistem. Setelah berhasil masuk, pengguna memilih surat yang ingin diarsipkan dengan memberikan ID surat. Permintaan tersebut diteruskan ke LayananArsip, yang kemudian mengambil data surat sesuai ID dari objek Surat, mengembalikannya, lalu menyimpannya ke dalam Arsip. Setelah proses penyimpanan selesai, sistem memberikan konfirmasi penyimpanan dan menampilkan status “Surat berhasil diarsipkan” kepada pengguna.

![This image is a **UML Sequence Diagram** titled "Sequence Diagram - Pencarian Arsip oleh User" (Archive Search by User). It illustrates the process flow for a user searching for an archive letter in a system. **Actors and Objects:** - **Pengguna** (User) - **LayananAutentikasi** (Authentication Service) - **LayananArsip** (Archive Service) - **Arsip** (Archive) - **Surat** (Letter) **Process Flow:** 1. **User** logs in by sending `login(username, password)` to the **Authentication Service**. 2. **Authentication Service** grants system access (`akses sistem`) to the **User**. 3. **User** sends a search request `cariSurat(kataKunci)` (searchLetter(keyword)) to the **Archive Service**. 4. **Archive Service** forwards the search to **Arsip** with `cari surat berdasarkan kataKunci` (search letter by keyword). 5. **Arsip** requests **Surat** to filter letters belonging to the user (`filter data surat milik user`). 6. **Surat** returns the search results (`hasil pencarian`) to **Arsip**. 7. **Arsip** sends the list of search results (`daftar surat hasil pencarian`) to **Archive Service**. 8. **Archive Service** displays the search results (`tampilkan hasil pencarian`) to the **User**. **Purpose:** The diagram shows the interactions between the user and system components during the archive search process, including authentication and filtering of search results.](./LAPORAN_images/image_011.png)

Gambar I. sequence pencarian arsip oleh user

Sequence diagram di atas menggambarkan proses pencarian arsip oleh pengguna. Pertama, pengguna login menggunakan username dan password melalui LayananAutentikasi untuk memperoleh akses sistem. Setelah berhasil masuk, pengguna melakukan pencarian arsip dengan memasukkan kata kunci. Permintaan pencarian diteruskan ke LayananArsip, yang kemudian mencari surat di Arsip berdasarkan kata kunci dan memfilter data surat agar hanya menampilkan arsip milik pengguna. Setelah hasil pencarian diperoleh, sistem mengembalikan daftar surat sesuai kata kunci tersebut dan menampilkannya kepada pengguna.

### Activity diagram

Activity diagram menggambarkan alur proses yang terjadi dala sistem, mulai dari interaksi pengguna hingga pemrosesan data yang dilakukan oleh sistem. Diagram ini digunakan untuk menunjukkan langkah-langkah yang diambil oleh sistem dalam menjalankan fungsi tertentu, serta bagaimana data mengalir di antara komponen-komponen yang terlibat.

a. Upload surat oleh user

**![This image is a **flowchart** that describes the process of uploading and sending a letter (surat) in a system. The steps are as follows: 1. **Login (username, password)** 2. **Authentication check**: - If successful: - Access the system - Upload letter (file) - Save the letter - Display status "upload successful" - Determine the letter's destination - Update the letter's destination - Record status "Waiting for Approval" - Display status "letter sent" - If authentication fails: - Display error message The flowchart uses standard symbols: ovals for start/end, rectangles for processes, diamonds for decisions, and arrows for flow direction. The text is in Indonesian.](./LAPORAN_images/image_012.png)**

Gambar I. activity upload surat oleh user

Activity diagram di atas menggambarkan alur proses unggah dan kirim surat dalam sistem. Proses dimulai dari pengguna melakukan login dengan memasukkan username dan password, kemudian sistem memvalidasi autentikasi. Jika autentikasi gagal, sistem langsung menampilkan pesan error, sedangkan jika berhasil, pengguna dapat mengakses sistem dan melanjutkan ke tahap unggah surat. Surat yang diunggah kemudian disimpan oleh sistem dan memberikan status bahwa unggah berhasil. Setelah itu, pengguna menentukan tujuan surat yang selanjutnya diperbarui oleh sistem. Sistem lalu mencatat status surat sebagai “Menunggu Persetujuan” dan akhirnya menampilkan status “surat dikirim” kepada pengguna. Diagram ini memperlihatkan alur lengkap mulai dari autentikasi hingga proses surat siap diproses lebih lanjut.

**![This image is an **Activity Diagram** for "Pengarsipan & Pencarian Surat" (Archiving & Searching Letters). It visually represents the workflow for logging in, archiving, and searching letters in a system. Here’s a summary of the flow: 1. **Login Process:** - The user enters a username and password. - If authentication fails, an error message is shown. - If authentication succeeds, the user accesses the system. 2. **Archiving Letters:** - **Admin:** Views incoming/outgoing letters, retrieves the list, selects a letter to archive, saves it to the archive, and sees a "Surat diarsipkan" (Letter archived) status. - **User:** Archives a letter by selecting it based on ID, saves it to the archive, and sees a "Surat berhasil diarsipkan" (Letter successfully archived) status. 3. **Searching Letters:** - The user searches the archive by entering a keyword. - The system filters the archive based on the keyword and displays the search results. 4. **End of Process:** - All flows converge to the end of the process. **Key Elements:** - Decision points (diamond shapes) for authentication. - Parallel flows for admin and user actions. - Status messages after actions. - The process starts with login and ends after archiving or searching. The diagram is in Indonesian and uses standard UML activity diagram symbols.](./LAPORAN_images/image_013.png)**

Gambar I. pengarsipan dan pencarian surat oleh admin atau user

Activity Diagram di atas menggambarkan proses pengarsipan dan pencarian surat yang diawali dengan login menggunakan username dan password, kemudian dilakukan autentikasi; jika autentikasi gagal maka sistem menampilkan pesan error, sedangkan jika berhasil, pengguna dapat mengakses sistem dengan tiga alur utama: pertama, admin dapat melihat daftar surat masuk/keluar, memilih surat yang akan diarsipkan, lalu menyimpannya ke arsip dengan status “surat diarsipkan”; kedua, user dapat mengarsipkan surat dengan memilih berdasarkan ID, sistem mengambil surat sesuai ID, menyimpannya ke arsip, dan menampilkan status “surat berhasil diarsipkan”; ketiga, user dapat melakukan pencarian arsip dengan memasukkan kata kunci, sistem kemudian memfilter arsip berdasarkan kata kunci tersebut, dan menampilkan hasil pencarian; seluruh proses berakhir pada titik akhir aktivitas setelah eksekusi selesai.

![This image is an **Activity Diagram** for a "Tracking Surat" (Letter Tracking) system used by users or admins. The diagram shows the flow of activities for tracking a letter in the system. Here’s a step-by-step description: 1. **Start**: The process begins with a black circle (initial node). 2. **Login**: The user enters their username and password. 3. **Authentication Decision**: The system checks if authentication is successful. - **If Yes**: - The user accesses the system. - The user enters the SuratID to track the letter. - The system sends a tracking request. - The system retrieves the letter data. - The system returns the letter data. - The system retrieves the status history. - The system returns the status history. - The system displays the letter status. - **If No**: - The system displays an error message. 4. **End**: The process ends with a black circle inside a white circle (final node). The diagram uses standard UML activity diagram symbols, including actions (rounded rectangles), decisions (diamonds), and flow arrows. The process is described in Indonesian.](./LAPORAN_images/image_014.png)

Gambar I. tracking surat oleh user atau admin

Activity Diagram di atas menggambarkan proses tracking surat yang dilakukan oleh pengguna maupun admin, dimulai dengan login menggunakan username dan password. Jika autentikasi gagal, sistem akan menampilkan pesan error, sedangkan jika berhasil pengguna dapat mengakses sistem dan melanjutkan proses pelacakan. Pengguna memasukkan SuratID, lalu sistem mengirimkan permintaan pelacakan surat, mengambil data surat dari basis data, kemudian mengembalikan data tersebut. Setelah itu sistem juga mengambil riwayat status surat, mengembalikannya, dan akhirnya menampilkan status surat kepada pengguna. Seluruh proses berakhir pada titik akhir aktivitas setelah status surat berhasil ditampilkan.

### Usecase diagram

![This image is a **UML Use Case Diagram** for a letter/document management system. It shows the interactions between two actors: **User** and **Admin**, and the various use cases (system functionalities) they can perform. ### Actors: - **User** - **Admin** ### Use Cases: - **Login** - **Melihat Surat Masuk/Keluar** (View Incoming/Outgoing Letters) - **Upload Surat** (Upload Letter) - **Pengarsipan Surat** (Archive Letter) - **Tracking Surat** (Track Letter) - **Menyetujui atau Tidak Menyetujui** (Approve or Disapprove) - **Menentukan Tujuan Surat** (Determine Letter Destination) - **Mencari Surat Yang Sudah Diupload** (Search Uploaded Letters) - **Mencari Surat Di Arsip** (Search Letters in Archive) - **Log Out** ### Relationships: - **Include** (`<<include>>`): Indicates mandatory use case inclusion. - **Extend** (`<<extend>>`): Indicates optional or conditional use case extension. - **Solid lines**: Show which actor can perform which use case. ### Key Points: - Both **User** and **Admin** can log in, view letters, upload letters, track letters, archive letters, search in archive, and log out. - **User** has additional actions: approve/disapprove, determine destination, and search uploaded letters. - **Admin** can also search letters in the archive. - Some use cases extend or include others, indicating dependencies or optional flows. This diagram helps visualize the system's main functionalities and the roles of different users.](./LAPORAN_images/image_015.png)

Gambar I. usecase diagram

Use case diagram di atas menggambarkan alur sistem pengelolaan surat yang melibatkan aktor User dan Admin. User dapat melakukan login untuk mengakses sistem, melihat surat masuk/keluar, mengunggah surat, melacak surat, menentukan tujuan surat, menyetujui atau tidak menyetujui surat, serta mencari surat yang sudah diunggah. Admin memiliki peran tambahan yaitu melakukan pengarsipan surat dan mencari surat di arsip, yang saling berhubungan dengan aktivitas user seperti upload surat dan tracking surat. Terdapat hubungan include dan extend antara beberapa use case, misalnya upload surat dapat diperluas menjadi proses pengarsipan, dan tracking surat dapat melibatkan pencarian surat di arsip. Sistem juga mencakup proses keluar (log out) sebagai langkah akhir dari interaksi. Diagram ini secara keseluruhan menjelaskan fungsi utama sistem dalam mendukung manajemen surat digital dengan peran dan tanggung jawab yang berbeda antara user dan admin.

#### Usecase Scenario

1. Login

- Actor : User, Admin
- Tujuan : untuk masuk kedalam system pengiriman surat
- Alur :

1) User/Admin membuka aplikasi
2) System akan meminta username dan password
3) User/Admin memasukan data login
4) System akan memverifikasi
5) Jika bener -> maka user/admin akan masuk ke dalam system, jika salah -> maka akan ada pemberitahuan username atau password salah
2. Melihat surat masuk atau keluar

- Actor : Admin
- Tujuan : memantau surat yang keluar atau masuk
- Alur :

1) Admin memilih menu Melihat Surat Masuk/Keluar.
2) Sistem menampilkan daftar surat.
3) Admin dapat memfilter surat berdasarkan kategori (masuk/keluar, tanggal, tujuan).
3. Upload surat

- Actor : User
- Tujuan : User mengupload surat yang dipilih
- Alur :

1) User login ke dalam system
2) User memilih untuk upload surat
3) User upload file surat (pdf)
4) System akan menyimpan surat ke dalam arsip
5) System menampilkan status surat “Upload Berhasil”
4. Menentukan tujuan surat dan kirim surat

- Actor : User
- Tujuan : Menentukan surat kemana dikirim
- Alur :

1) Setelah upload user memilih tujuan surat
2) System akan menampilkan daftar tujuan
3) User memilih tujuan
4) Lalu surat sudah bisa dikirim ke tujuan yang dipilih
5) Surat akan tercatat dengan status “Menunggu Persetujuan”
5. Menyetujui (Approve) atau tidak menyetujui surat (Rejected)

- Actor : User
- Tujuan : Memberikan keputusan apakah surat diterima atau tidak
- Alur :

1) User login
2) System menampilkan daftar surat masuk
3) User memilih surat tertentu yang ada didaftar masuk
4) User dapat memilih opsi “Approve” atau “Rejected” dengan memberi keterangan jika surat ditolak
5) System akan menyimpan surat yang sudah diberikan keputusan tersebut
6. Pengarsipan surat

- Actor : Admin
- Tujuan : Mengarsipkan surat yang sudah diproses
- Alur :

1) Admin memilih surat yang akan diarsipkan
2) System akan menyimpan surat ke arsip digital
3) Surat dapat diakses menggunakan fitur pencarian arsip
7. Mencari surat di arsip

- Actor : Admin
- Tujuan : Mempermudah dalam mencari surat
- Alur :

1) Admin membuka menu pencarian pada arsip
2) Admin memasukan kata kunci untuk mencari surat (nomor surat/tanggal/tujuan)
3) System akan menampilkan surat
8. Tracking surat

- Actor : User,Admin
- Tujuan : Melihat statur alur surat
- Alur :

1) User atau admin login
2) User atau admin memilih surat yang ingin ditracking
3) System menampilkan status (diupload -> menunggu persetujuan -> diarsipkan)
9. Log out

- Actor : User, Admin
- Tujuan : Keluar dari sistem
- Alur :

1) User atau Admin memilih menu Log Out
2) System akan menutup sesi login
3) User atau Admin akan kembali ke halaman login

## Antarmuka

Dashboard utama pada Sistem Persuratan di atas menampilkan ringkasan aktivitas surat bagi pengguna dengan peran Staff Prodi Informatika. Pada bagian atas terdapat sambutan personal lengkap dengan informasi tanggal, diikuti ringkasan jumlah surat meliputi total surat sebanyak 5, surat selesai 0, dalam proses 2, dan draft 3. Di bawahnya tersedia menu cepat berupa Buat Surat, Daftar Surat, Tracking, dan Profil untuk mempermudah akses fitur utama. Sisi kanan dashboard menyajikan informasi sistem yang mencakup jam operasional (Senin–Jumat, 08:00–16:00 WIB), status sistem (online dan berjalan normal), pengumuman maintenance, serta kontak bantuan IT Support. Tampilan ini dirancang sederhana, informatif, dan memudahkan pengguna untuk memantau status surat serta mengakses layanan penting secara cepat.

## Data

Berikut data yang dikumpulkan dan digunakan dalam sistem meliputi :

1. Data User : Data user diperlukan untuk menjadi tujuan atau pengirim surat. Data user berupa id atau nomor, dapat berupa nama ataupun posisi di fakultas.
2. Data Surat : Surat memerlukan nomor surat, tujuan surat, tanggal dibuat dan perihal yang dimana itu sangat mempengaruhi alur surat. Jika ada kesalahan dalam data surat maka dapat menimbulkan kesalahan pengiriman atau surat yang diterima namun terlambat.
3. Notifikasi :

# IMPLEMENTASI DAN PENGUJIAN

Pada bab ini akan dibahas mengenai proses implementasi serta pengujian yang dilakukan terhadap perancangan perangkat lunak yang telah dibangun.

[replace-1-6]10. Implementasi

Pada tahap ini, perangkat lunak dikembangkan dan diuji menggunakan laptop pribadi sebagai server pengembangan. Proses implementasi ini memastikan bahwa setiap komponen sistem dapat bekerja secara terintegrasi, mulai dari pengumpulan data, pengolahan data, hingga penyajian data kepada pengguna. Proses implementasi melibatkan penggunaan beberapa alat dan teknologi utama, yaitu:

- Visual Studio Code : digunakan sebagai editor utama untuk menulis code

[replace-1-6]11. Implementasi Sistem

Implementasi sistem mencakup integrasi komponen-komponen yang telah dirancang untuk memastikan fungsionalitas sistem berjalan sesuai kebutuhan. Berikut adalah rincian implementasi setiap komponen:

- Backend :
- Frontend :
- Database :
- Fitur Notifikasi :

[replace-1-6]12. Implementasi Basis Data

Implementasi basis data adalah proses membuat perangkat lunak basis data, dengan melakukan konfigurasi dan penyesuaian, menjalankan dan menguji basis data, lalu mengintegrasikannya dengan aplikasi.