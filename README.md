# Proyek Tugas 6 - Perkenalan Flutter (Passing Data)

 aplikasi Flutter sederhana untuk mendemonstrasikan navigasi dan proses pengiriman data (passing data) antar halaman.

Aplikasi ini terdiri dari dua layar:
1.  **`form_data.dart`**: Halaman untuk menginput data (Nama, NIM, Tahun Lahir).
2.  **`tampil_data.dart`**: Halaman untuk menerima dan menampilkan data yang sudah di-input.

## Alur Proses Passing Data

Proses pengiriman data di aplikasi ini terjadi saat pengguna menekan tombol "Simpan & Tampilkan". Data dikirim dari `FormDataScreen` ke `TampilDataScreen` menggunakan metode **Constructor**.

Berikut adalah alur prosesnya:

1.  **Penampungan Data**: Di halaman `form_data.dart`, setiap inputan teks (Nama, NIM, Tahun Lahir) ditampung menggunakan **`TextEditingController`**.

2.  **Aksi Pengiriman**: Saat tombol "Simpan & Tampilkan" ditekan, fungsi `_kirimData()` dipanggil.

3.  **Pengolahan & Navigasi**: Di dalam fungsi `_kirimData()`, kita mengambil data dari *controller*, menghitung umur, lalu menggunakan **`Navigator.push`** untuk pindah ke halaman `TampilDataScreen`.

4.  **Pengiriman via Constructor**: Saat memanggil `TampilDataScreen` melalui `Navigator.push`, kita "melemparkan" data (nama, nim, dan umur) ke dalam **constructor** halaman tersebut.

5.  **Penerimaan Data**: Di halaman `tampil_data.dart`, *class* `TampilDataScreen` sudah disiapkan untuk "menangkap" data. Ini dilakukan dengan cara membuat variabel `final` (untuk nama, nim, umur) dan sebuah **constructor** yang mewajibkan data tersebut diisi (`required`).

6.  **Penampilan Data**: Setelah data diterima oleh *constructor* dan disimpan dalam variabel, kita tinggal memanggil variabel tersebut di dalam *widget* **`Text`** untuk menampilkannya ke layar.