import 'package:flutter/material.dart';

class PiramidPage extends StatefulWidget {
  const PiramidPage({super.key});

  @override
  State<PiramidPage> createState() => _PiramidPageState();
}

class _PiramidPageState extends State<PiramidPage> {
  final TextEditingController _sisiController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  final TextEditingController _tinggiSisiController = TextEditingController();

  double volume = 0;
  double luasPermukaan = 0;

  void hitungPiramid() {
    String sisiText = _sisiController.text;
    String tinggiText = _tinggiController.text;
    String tinggiSisiText = _tinggiSisiController.text;

    if (sisiText.isEmpty || tinggiText.isEmpty || tinggiSisiText.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Semua input harus diisi")));
      return;
    }

    double? sisi = double.tryParse(sisiText);
    double? tinggi = double.tryParse(tinggiText);
    double? tinggiSisi = double.tryParse(tinggiSisiText);

    if (sisi == null || tinggi == null || tinggiSisi == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Input harus berupa angka")));
      return;
    }

    double luasAlas = sisi * sisi;
    double hasilVolume = (1 / 3) * luasAlas * tinggi;
    double hasilLuasPermukaan = luasAlas + (4 * (0.5 * sisi * tinggiSisi));

    setState(() {
      volume = hasilVolume;
      luasPermukaan = hasilLuasPermukaan;
    });
  }

  @override
  void dispose() {
    _sisiController.dispose();
    _tinggiController.dispose();
    _tinggiSisiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Hitung Piramid"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Limas Segiempat (Piramid)",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            TextField(
              controller: _sisiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Masukkan sisi alas",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: _tinggiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Masukkan tinggi limas",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: _tinggiSisiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Masukkan tinggi sisi tegak",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                onPressed: hitungPiramid,
                child: Text("Hitung"),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Volume: ${volume.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              "Luas Permukaan: ${luasPermukaan.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
