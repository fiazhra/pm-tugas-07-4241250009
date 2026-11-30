# Tugas Rutin 7 — Planner Tugas Kuliah dengan State Management

## A. Identitas
* **Nama:** Sofia Zahra
* **NIM:** 4241250009
* **Kelas:** PSIK 24C
* **Program Studi:** Ilmu Komputer, Jurusan Matematika
* **Fakultas / Universitas:** Fakultas Matematika dan Ilmu Pengetahuan Alam (FMIPA), Universitas Negeri Medan (UNIMED)
* **Repository:** `pm-tugas-07-4241250009`

---

## B. Tangkapan Layar Ketiga Halaman

| Halaman | Tangkapan Layar | Keterangan |
| :--- | :--- | :--- |
| **Halaman Daftar Tugas** | ![Halaman Daftar Tugas](assets/images/daftar.jpg) | Menampilkan daftar tugas kuliah, `FilterChip` (`Semua`, `Aktif`, `Selesai`), *checkbox* status selesai, dan tombol hapus. |
| **Halaman Form Tambah Tugas** | ![Halaman Form Tambah Tugas](assets/images/tambah.jpg) | Form input judul tugas, mata kuliah, pemilih tanggal tenggat (`DatePicker`), dan tombol simpan ke state bersama. |
| **Halaman Statistik Tugas** | ![Halaman Statistik Tugas](assets/images/statistik.jpg) | Menampilkan jumlah total tugas, jumlah tugas selesai, dan persentase penyelesaian yang ikut terbarui otomatis. |

---

## C. Diagram Letak State (Lokal vs Bersama) & Alasannya

```text
                [ TugasPlannerModel (ChangeNotifier / App State) ]
                        /                 |                 \
                       /                  |                  \
                      v                   v                   v
      [ HalamanDaftarTugas ]    [ HalamanFormTugas ]    [ HalamanStatistik ]
        - context.watch()          - context.read()        - context.watch()
        - setState(_filterAktif)     - initState/dispose       (totalTugas,
          (Semua/Aktif/Selesai)       (_judulController,        jumlahSelesai,
                                      _matkulController,        persentaseSelesai)
                                      _tenggat)

               [ KerangkaUtama (NavigationBar + Badge jumlahAktif) ]
                 - context.select((m) => m.jumlahAktif)
```
## D. Lifecycle StatefulWidget & Pemilihan Provider
Pada halaman form tambah tugas, `TextEditingController diinisialisasi` di dalam `initState()` agar objek pengontrol teks dibuat sekali saat `State` masuk ke pohon widget, lalu dibersihkan melalui `dispose()` saat widget dihancurkan permanen guna mencegah kebocoran memori. Ketika memilih tanggal tenggat secara asinkron (`await showDatePicker`), pemeriksaan `if (!mounted) return;` dilakukan sebelum memanggil `setState` agar pembaruan state tidak dijalankan apabila widget sudah tidak lagi terpasang di pohon widget.

Untuk pengelolaan state bersama aplikasi, dipilih pendekatan Provider (`ChangeNotifier`) karena cakupan state pada aplikasi tugas kuliah berada pada skala menengah dengan tiga rute utama sehingga kurva belajar dan boilerplate-nya tetap ringkas dibandingkan `Bloc` berbasis event. Seluruh logika bisnis—meliputi penambahan tugas, pengubahan status selesai, penghapusan tugas, serta perhitungan total tugas, tugas selesai, tugas aktif, dan persentase penyelesaian—ditempatkan di dalam `TugasPlannerModel` yang hanya bergantung pada `package:flutter/foundation.dart`, sehingga mudah diverifikasi melalui unit test tanpa ketergantungan pada widget UI. Pada lapisan antarmuka, `context.watch` digunakan untuk mendengarkan perubahan data reaktif, `context.select` membatasi pembangunan ulang badge jumlah tugas aktif hanya ketika `jumlahAktif` berubah, dan `context.read` dipakai di dalam callback aksi agar tidak mendaftarkan langganan rebuild yang tidak diperlukan.

## E. Pernyataan Penggunaan AI
AI digunakan sebagai alat bantu diskusi struktur kode dan  penelusuran error.