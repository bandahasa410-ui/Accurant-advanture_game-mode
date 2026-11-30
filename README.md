# Lembah Latihan

Prototipe game petualangan fantasi 3D untuk **Android (layar miring / landscape)**, dibuat dengan Godot 4.7.

Pemain mengendalikan pendekar muda bersyal merah di sebuah lembah latihan:
- **8 kristal** untuk dikumpulkan (ada yang di atas pilar dan menara)
- **3 boneka latihan** yang bisa dipukul sampai tumbang (lalu berdiri lagi)
- tangga, tanjakan, pilar untuk lompat-lompatan, dan menara berbendera

## Cara main

| Di HP (layar sentuh) | Di PC / laptop |
|---|---|
| Sentuh & geser **sisi kiri layar** → jalan (dorong sampai tepi = lari) | `W A S D` atau tombol panah → jalan |
| Geser **sisi kanan layar** → putar kamera | Gerakkan mouse → putar kamera |
| Tombol **LOMPAT** | `Spasi` |
| Tombol **SERANG** | Klik kiri atau `J` |
| — | `Shift` → lari, `Esc` → lepas mouse |

## Semua dibangun otomatis oleh GitHub

Setiap kali ada perubahan di branch `main`, GitHub Actions (tab **Actions**) otomatis:

1. memasang Godot 4.7.2,
2. **menguji** game (dijalankan sebentar tanpa layar; gagal kalau ada error script),
3. membuat **APK Android** → muncul di halaman **Releases**,
4. membuat **versi Web** → bisa dimainkan langsung di browser HP.

Prosesnya sekitar 5–10 menit. Centang hijau ✅ artinya berhasil, tanda silang merah ❌ artinya ada yang perlu diperbaiki (buka langkah yang merah untuk melihat pesannya).

### Sekali saja: aktifkan versi Web (GitHub Pages)

Setelah build pertama berhasil:
1. Buka **Settings** → **Pages**
2. Di bagian *Build and deployment* → *Source*, pilih **Deploy from a branch**
3. Pilih branch **gh-pages**, folder **/ (root)** → **Save**
4. Tunggu 1–2 menit, game bisa dimainkan di `https://NAMA-AKUN.github.io/lembah-latihan/`

### Memasang APK di HP Android

1. Buka halaman **Releases** (di kanan halaman utama repo)
2. Pilih build terbaru → unduh **LembahLatihan.apk**
3. Buka file tersebut, lalu izinkan "instal dari sumber tidak dikenal" bila diminta

## Isi folder

```
assets/characters/hero_rigged.glb   karakter 3D + tulang + animasi (Idle, Walk, Run, Jump, Attack)
scenes/main.tscn                    scene utama
scripts/main.gd                     menyiapkan langit, cahaya, pemain, HUD, tombol
scripts/player.gd                   gerak, kamera, lompat, serang
scripts/touch_controls.gd           joystick & tombol layar sentuh
scripts/level.gd                    isi arena (posisi pilar, pohon, kristal, boneka)
scripts/crystal.gd / dummy.gd       kristal dan boneka latihan
scripts/hud.gd                      tulisan di layar
export_presets.cfg                  pengaturan ekspor Android & Web
.github/workflows/build.yml         resep build otomatis di GitHub
```

## Ingin mengubah sesuatu?

- **Kecepatan lari / tinggi lompat**: `scripts/player.gd`, baris paling atas (`walk_speed`, `run_speed`, `jump_velocity`).
- **Posisi kristal, pilar, pohon**: `scripts/level.gd`, di dalam fungsi `_build()`.
- **Ukuran tombol sentuh**: `scripts/touch_controls.gd`, bagian `buttons`.
