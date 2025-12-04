import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Kalkulator setState',
      home: KalkulatorSederhana(),
    );
  }
}

// =======================================================
// Stateful Widget untuk Logika Aplikasi
// =======================================================

class KalkulatorSederhana extends StatefulWidget {
  const KalkulatorSederhana({super.key});

  @override
  State<KalkulatorSederhana> createState() => _KalkulatorSederhanaState();
}

class _KalkulatorSederhanaState extends State<KalkulatorSederhana> {
  // 1. STATE (Data Aplikasi)
  String _angkaPertama = '';
  String _angkaKedua = '';
  String _hasilPerhitungan = '0'; // Tampilan awal

  // Controller untuk Input Text
  final TextEditingController _controllerAngka1 = TextEditingController();
  final TextEditingController _controllerAngka2 = TextEditingController();

  // 2. FUNGSI LOGIKA (Handler Tombol)
  void _hitungHasil(String operasi) {
    // Ambil nilai input dari Controller
    _angkaPertama = _controllerAngka1.text;
    _angkaKedua = _controllerAngka2.text;

    // Cek jika input kosong
    if (_angkaPertama.isEmpty || _angkaKedua.isEmpty) {
      // Panggil setState untuk menampilkan pesan error/peringatan jika perlu
      setState(() {
        _hasilPerhitungan = 'Input tidak boleh kosong!';
      });
      return;
    }

    try {
      // Konversi String ke tipe data numerik (double)
      double num1 = double.parse(_angkaPertama);
      double num2 = double.parse(_angkaKedua);
      double hasil = 0;

      // Lakukan perhitungan berdasarkan operasi yang dipilih
      switch (operasi) {
        case '+':
          hasil = num1 + num2;
          break;
        case '-':
          hasil = num1 - num2;
          break;
        case '*':
          hasil = num1 * num2;
          break;
        case '/':
          if (num2 != 0) {
            hasil = num1 / num2;
          } else {
            // Panggil setState untuk hasil pembagian dengan nol
            setState(() {
              _hasilPerhitungan = 'Tidak bisa dibagi nol!';
            });
            return;
          }
          break;
      }

      // Panggil setState() untuk MEMPERBARUI UI dengan HASIL BARU
      setState(() {
        // Konversi hasil kembali ke String
        _hasilPerhitungan = hasil.toStringAsFixed(2); // Menampilkan 2 angka di belakang koma
      });
    } catch (e) {
      // Tangani kesalahan parsing (misalnya input bukan angka)
       setState(() {
        _hasilPerhitungan = 'Input harus berupa angka!';
      });
    }
  }

  // Widget untuk tombol operasi
  Widget _buildOperationButton(String symbol) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _hitungHasil(symbol),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text(
            symbol,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // 3. UI (Tampilan)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Sederhana'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // --- TAMPILAN HASIL (Menggunakan _hasilPerhitungan) ---
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal),
              ),
              child: Text(
                _hasilPerhitungan,
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
              ),
            ),
            
            const SizedBox(height: 20),

            // --- INPUT ANGKA PERTAMA ---
            TextField(
              controller: _controllerAngka1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Input Angka Pertama',
                border: OutlineInputBorder(),
              ),
            ),
            
            const SizedBox(height: 10),

            // --- INPUT ANGKA KEDUA ---
            TextField(
              controller: _controllerAngka2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Input Angka Kedua',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // --- TOMBOL OPERASI (Row) ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _buildOperationButton('+'), // Tombol Tambah
                _buildOperationButton('-'), // Tombol Kurang
                _buildOperationButton('*'), // Tombol Kali
                _buildOperationButton('/'), // Tombol Bagi
              ],
            ),
          ],
        ),
      ),
    );
  }
}