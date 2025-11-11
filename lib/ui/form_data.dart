import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:h1d023044_tugas6/ui/tampil_data.dart';

class FormDataScreen extends StatefulWidget {
  const FormDataScreen({super.key});

  @override
  State<FormDataScreen> createState() => _FormDataScreenState();
}

class _FormDataScreenState extends State<FormDataScreen> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _tahunLahirController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _tahunLahirController.dispose();
    super.dispose();
  }

  void _kirimData() {
    if (_formKey.currentState!.validate()) {
      final String nama = _namaController.text;
      final String nim = _nimController.text;
      final String tahunLahirString = _tahunLahirController.text;

      int tahunLahir = int.tryParse(tahunLahirString) ?? 0;
      int tahunSekarang = DateTime.now().year;
      int umur = tahunSekarang - tahunLahir;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TampilDataScreen(
            nama: nama,
            nim: nim,
            umur: umur,
          ),
        ),
      );
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 12.0),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Diri'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                _buildLabel('Nama Lengkap'),
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    hintText: 'Masukkan nama lengkap',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                _buildLabel('NIM'),
                TextFormField(
                  controller: _nimController,
                  // PERUBAHAN DI SINI
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 9,
                  decoration: const InputDecoration(
                    hintText: 'Contoh: H1D023044',
                    prefixIcon: Icon(Icons.tag),
                    counterText: "", // Menyembunyikan hitungan maxLength
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'NIM tidak boleh kosong';
                    }
                    // Validasi format (Huruf-Angka-Huruf-Angka...)
                    final RegExp nimPattern =
                        RegExp(r'^[A-Z][0-9][A-Z][0-9]{6}$');
                    if (!nimPattern.hasMatch(value)) {
                      return 'Format NIM salah (Contoh: H1D023044)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                _buildLabel('Tahun Lahir'),
                TextFormField(
                  controller: _tahunLahirController,
                  decoration: const InputDecoration(
                    hintText: 'Masukkan tahun lahir',
                    prefixIcon: Icon(Icons.calendar_month_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Tahun lahir tidak boleh kosong';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Masukkan tahun yang valid';
                    }
                    if (value.length != 4) {
                      return 'Masukkan 4 digit tahun';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _kirimData,
                  child: const Text('Simpan & Tampilkan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}