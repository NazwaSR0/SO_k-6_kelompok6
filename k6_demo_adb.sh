#!/usr/bin/env bash
# k6_demo_adb.sh - pengamatan arsitektur, daya, dan izin Android lewat adb
# Pakai : ./k6_demo_adb.sh <nama.paket.aplikasi> [izin.android]
# Contoh: ./k6_demo_adb.sh com.android.camera2 android.permission.CAMERA
# Syarat: emulator/ponsel sudah terhubung (cek dengan: adb devices)

PKG="${1:?Isi nama paket aplikasi, cari dengan: adb shell pm list packages}"
PERM="${2:-android.permission.CAMERA}"
LOG="k6_log_$(date +%Y%m%d_%H%M%S).txt"

run() {  # tampilkan perintah, jalankan, simpan ke log
  printf '\n$ %s\n' "$*" | tee -a "$LOG"
  "$@" 2>&1 | tee -a "$LOG"
}

cleanup() {  # selalu kembalikan keadaan perangkat
  adb shell dumpsys deviceidle unforce >/dev/null 2>&1
  adb shell am set-inactive "$PKG" false >/dev/null 2>&1
  adb shell dumpsys battery reset >/dev/null 2>&1
}
trap cleanup EXIT

{ echo "Host : $(hostname)"; echo "Waktu: $(date)"; } | tee "$LOG"
run adb devices

echo -e "\n=== 1. ARSITEKTUR DAN KEAMANAN ===" | tee -a "$LOG"
run adb shell getprop ro.build.version.release
run adb shell getprop ro.build.version.sdk
run adb shell uname -a
run adb shell id
run adb shell getenforce
run adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1
sleep 3
run adb shell "ps -A | grep -E 'zygote|system_server|$PKG'"
run adb shell "dumpsys package $PKG | grep -i -E 'uid|appId'"
run adb shell "ls -l /dev | grep -i binder"

echo -e "\n=== 2. MANAJEMEN DAYA ===" | tee -a "$LOG"
run adb shell dumpsys battery unplug
run adb shell dumpsys deviceidle force-idle
run adb shell "dumpsys deviceidle | grep -i mstate"   # pengamatan tambahan, tidak ada di dokumentasi
run adb shell dumpsys deviceidle unforce
run adb shell am set-inactive "$PKG" true
run adb shell am get-inactive "$PKG"
run adb shell am set-inactive "$PKG" false
run adb shell dumpsys battery reset

echo -e "\n=== 3. MODEL IZIN ===" | tee -a "$LOG"
run adb shell pm list permissions -g -d
run adb shell "dumpsys package $PKG | grep -A15 'runtime permissions'"
run adb shell pm revoke "$PKG" "$PERM"
run adb shell "dumpsys package $PKG | grep '$PERM'"
run adb shell pm grant "$PKG" "$PERM"
run adb shell "dumpsys package $PKG | grep '$PERM'"
run adb shell appops get "$PKG"

echo -e "\nSelesai. Log tersimpan di: $LOG" | tee -a "$LOG"
``` [0.1.9]

### 2. `README.md`
```markdown
# K-6 · Kajian SO Mobile dan Embedded (Kelompok 6)

Repositori pendamping laporan tugas kelompok mata kuliah **Sistem Operasi (USA-WP2260110)**, Program Studi S1 Informatika, Fakultas Teknologi Informasi, Universitas Sebelas April (Kelas B — Perangkat Mobile dan Aplikasi Android) [0.1.9].

## Anggota Kelompok
- **Nazwa Salsabilla R** (250660121077) — Leader; pengkaji iOS dan penulis [0.1.9]
- **Satrio Pratama** (250660121095) — Penguji arsitektur dan keamanan (Langkah 5.1–5.2) [0.1.9]
- **Rizky Imam Andieka** (250660121054) — Penguji daya dan izin (Langkah 5.3–5.4) [0.1.9]

## Isi Repositori
- `k6_demo_adb.sh` — Skrip bash opsional (Linux, macOS, atau Git Bash) untuk menjalankan pengamatan arsitektur, keamanan, manajemen daya (Doze & App Standby), serta model izin Android lewat `adb` [0.1.9].
- `log_praktikum_satrio.txt` — Log keluaran perintah `adb` pada Android Emulator `Small Phone` (Android 14, API 34, `emulator-5554`) [0.1.9].
- Tangkapan layar bukti pengamatan (Gambar 5.1–5.5b) [0.1.9].

## Cara Menjalankan Skrip
Pastikan Android Emulator atau perangkat Android dengan *USB debugging* sudah terhubung (`adb devices`), lalu jalankan:

```bash
chmod +x k6_demo_adb.sh
./k6_demo_adb.sh com.android.camera2 android.permission.CAMERA
