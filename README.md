# K-6 · Kajian SO Mobile dan Embedded (Kelompok 6)

Repositori pendamping laporan tugas kelompok mata kuliah **Sistem Operasi (USA-WP2260110)**, Program Studi S1 Informatika, Fakultas Teknologi Informasi, Universitas Sebelas April (Kelas B — Perangkat Mobile dan Aplikasi Android).

## Anggota Kelompok
- **Nazwa Salsabilla R** (250660121077) — Leader; pengkaji iOS dan penulis
- **Satrio Pratama** (250660121095) — Penguji arsitektur dan keamanan (Langkah 5.1–5.2)
- **Rizky Imam Andieka** (250660121054) — Penguji daya dan izin (Langkah 5.3–5.4)

## Isi Repositori
- `k6_demo_adb.sh` — Skrip bash opsional (Linux, macOS, atau Git Bash) untuk menjalankan pengamatan arsitektur, keamanan, manajemen daya (Doze & App Standby), serta model izin Android lewat `adb`.
- `log_Satrio (1).txt` — Log keluaran perintah `adb` pada Android Emulator `Small Phone` (Android 14, API 34, `emulator-5554`).
- Tangkapan layar bukti pengamatan (Gambar 5.1–5.5b).

## Cara Menjalankan Skrip
Pastikan Android Emulator atau perangkat Android dengan *USB debugging* sudah terhubung (`adb devices`), lalu jalankan:

    chmod +x k6_demo_adb.sh
    ./k6_demo_adb.sh com.android.camera2 android.permission.CAMERA

Hasil eksekusi akan tersimpan otomatis ke berkas `k6_log_<tanggal>_<waktu>.txt`.
