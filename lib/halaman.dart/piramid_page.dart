import 'dart:math';
import 'package:flutter/material.dart';

class PiramidPage extends StatefulWidget {
  const PiramidPage({super.key});

  @override
  State<PiramidPage> createState() => _PiramidPageState();
}

class _PiramidPageState extends State<PiramidPage> {
  final TextEditingController _sisiController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();

  String hasil = '';

  void _hitungPiramida() {
    double? sisi = double.tryParse(_sisiController.text);
    double? tinggi = double.tryParse(_tinggiController.text);

    setState(() {
      if (sisi == null || tinggi == null || sisi <= 0 || tinggi <= 0) {
        hasil = 'Masukkan nilai sisi dan tinggi yang valid';
        return;
      }

      double luasAlas = sisi * sisi;
      double apotema = sqrt(pow(sisi / 2, 2) + pow(tinggi, 2));
      double luasSatuSegitiga = 0.5 * sisi * apotema;
      double luasPermukaan = luasAlas + (4 * luasSatuSegitiga);
      double volume = (1 / 3) * luasAlas * tinggi;

      hasil =
          "HASIL\n\n"
          "Luas Permukaan = ${luasPermukaan.toStringAsFixed(2)}\n"
          "Volume = ${volume.toStringAsFixed(2)}\n\n"
          "-----------------------------\n"
          "PROSES PERHITUNGAN\n\n"
          "1. Luas Alas\n"
          "   = s × s\n"
          "   = $sisi × $sisi\n"
          "   = ${luasAlas.toStringAsFixed(2)}\n\n"
          "2. Apotema (tinggi sisi segitiga)\n"
          "   = √((s/2)² + t²)\n"
          "   = √((($sisi/2)²) + ($tinggi²))\n"
          "   = ${apotema.toStringAsFixed(2)}\n\n"
          "3. Luas satu sisi segitiga\n"
          "   = ½ × s × apotema\n"
          "   = ½ × $sisi × ${apotema.toStringAsFixed(2)}\n"
          "   = ${luasSatuSegitiga.toStringAsFixed(2)}\n\n"
          "4. Luas Permukaan Piramida\n"
          "   = luas alas + 4 × luas segitiga\n"
          "   = ${luasAlas.toStringAsFixed(2)} + 4 × ${luasSatuSegitiga.toStringAsFixed(2)}\n"
          "   = ${luasPermukaan.toStringAsFixed(2)}\n\n"
          "5. Volume Piramida\n"
          "   = ⅓ × luas alas × tinggi\n"
          "   = ⅓ × ${luasAlas.toStringAsFixed(2)} × $tinggi\n"
          "   = ${volume.toStringAsFixed(2)}";
    });
  }

  @override
  void dispose() {
    _sisiController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Luas & Volume Piramida'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          children: [
            _buildTextField('Panjang Sisi Segi Empat', _sisiController),
            _buildTextField('Tinggi Piramida', _tinggiController),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _hitungPiramida,
              child: const Text('Hitung'),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                hasil,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}