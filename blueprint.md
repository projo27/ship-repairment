
# Blueprint: Aplikasi Manajemen Kapal

## Ringkasan Proyek

Aplikasi ini adalah aplikasi Flutter yang dirancang untuk manajemen kapal, mencakup fitur-fitur seperti autentikasi pengguna, pendaftaran kapal, pencatatan perbaikan kapal, dan sinkronisasi data. Aplikasi ini dibangun dengan menggunakan prinsip-prinsip *clean architecture* untuk memastikan kode yang bersih, terstruktur, dan mudah dikelola.

## Arsitektur

Aplikasi ini akan mengikuti struktur *feature-first* yang dikombinasikan dengan *clean architecture*, di mana setiap fitur utama akan dipisahkan ke dalam modulnya sendiri. Setiap modul akan memiliki tiga lapisan utama:

- **Data:** Bertanggung jawab untuk sumber data (baik lokal maupun jarak jauh) dan implementasi repositori.
- **Domain:** Berisi logika bisnis inti, termasuk *entities*, *use cases*, dan *abstract repositories*.
- **Presentation:** Bertanggung jawab untuk UI dan logika presentasi, menggunakan *widgets* dan *state management*.

Struktur folder utama adalah sebagai berikut:

```
lib/
|-- core/
|   |-- usecases/
|   |-- utils/
|   |-- widgets/
|-- features/
|   |-- auth/
|   |   |-- data/
|   |   |-- domain/
|   |   |-- presentation/
|   |-- ship/
|   |   |-- data/
|   |   |-- domain/
|   |   |-- presentation/
|   |-- synchronization/
|   |   |-- data/
|   |   |-- domain/
|   |   |-- presentation/
|-- main.dart
```

## Rencana Implementasi

Berikut adalah langkah-langkah yang akan saya lakukan:

1.  **Membuat Struktur Folder:** Membuat struktur direktori untuk *clean architecture* dan *feature-first*.
2.  **Fitur Autentikasi (Login):**
    *   Membuat *entity* dan *use case* untuk login.
    *   Membangun UI untuk form login dengan *field* username dan password.
3.  **Fitur Pendaftaran Kapal:**
    *   Membuat *entity* dan *use case* untuk pendaftaran kapal.
    *   Membangun UI untuk form pendaftaran kapal dengan *field* yang diminta.
4.  **Fitur Perbaikan Kapal:**
    *   Membuat *entity* dan *use case* untuk perbaikan kapal.
    *   Mengimplementasikan *Floating Action Button* (FAB) dengan menu.
    *   Membangun UI untuk form perbaikan kapal.
5.  **Fitur Sinkronisasi:**
    *   Membuat *entity* dan *use case* untuk sinkronisasi.
    *   Membangun UI untuk menampilkan daftar item yang akan disinkronkan.
6.  **Navigasi:** Mengkonfigurasi *routing* antar halaman menggunakan `go_router`.
7.  **Manajemen State:** Menggunakan `provider` untuk mengelola state aplikasi.

