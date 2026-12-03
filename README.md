# Pathetic Proxy Loader

Repositori ini berisi loader terenkripsi (panel login/register) untuk klien Growtopia Bothax. Skrip utama tidak disimpan di sini; seluruh fitur utama tetap berada di server hub dan baru diunduh setelah login berhasil.

## Isi Repositori

- `Loader.lua` — stub kecil yang dijalankan pemain lewat Executor Bothax untuk mengunduh dan menjalankan `Loader_enc`.
- `Loader_enc` — payload loader (panel login/register) dalam bentuk terenkripsi (`Encrypt` Bothax).

## Cara Pakai (Pemain)

1. Unduh file `Loader.lua`.
2. Taruh `Loader.lua` ke folder `%LOCALAPPDATA%\Growtopia\scripts\`.
3. Buka Growtopia dengan Bothax, lalu jalankan `Loader.lua` lewat **Executor**.
4. Login dengan akun yang sudah ada, atau pilih **Register** dan masukkan **Username**, **Password**, dan **Token** dari owner.

## Cara Update Payload (Owner)

1. Edit sumber lokal `-C_Proxy.lua` (jangan pernah commit file ini ke repositori).
2. Enkripsi ulang `-C_Proxy.lua` di klien Bothax menggunakan fungsi `Encrypt` dan simpan hasilnya sebagai `Loader_enc`.
3. Salin `Loader_enc` yang baru ke repositori ini, lalu `git add Loader_enc`, `git commit`, dan `git push`.

## Batasan (Transparan)

- Enkripsi pada `Loader_enc` hanya menyamarkan isi file loader dari pembacaan langsung; pengguna yang gigih tetap bisa memeriksa memori saat skrip berjalan.
- Perlindungan utama skrip berbayar ada pada autentikasi dan distribusi dari server hub, bukan pada enkripsi loader ini.
