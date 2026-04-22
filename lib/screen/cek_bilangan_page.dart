import 'package:flutter/material.dart';

class CekBilanganPage extends StatefulWidget {
  const CekBilanganPage({super.key});

  @override
  State<CekBilanganPage> createState() => _CekBilanganPageState();
}

class _CekBilanganPageState extends State<CekBilanganPage> {
  final TextEditingController _angkaController = TextEditingController();

  String hasilGanjilGenap = "";
  String hasilPrima = "";

  void cekBilangan() {
    String input = _angkaController.text;

    if (input.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Masukkan angka terlebih dahulu")));
      return;
    }

    int angka = int.parse(input);

    // Cek ganjil / genap
    if (angka % 2 == 0) {
      hasilGanjilGenap = "$angka adalah bilangan Genap";
    } else {
      hasilGanjilGenap = "$angka adalah bilangan Ganjil";
    }

    // Cek prima
    if (isPrima(angka)) {
      hasilPrima = "$angka adalah bilangan Prima";
    } else {
      hasilPrima = "$angka bukan bilangan Prima";
    }

    setState(() {});
  }

  bool isPrima(int angka) {
    if (angka <= 1) {
      return false;
    }

    for (int i = 2; i < angka; i++) {
      if (angka % i == 0) {
        return false;
      }
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Cek Bilangan"),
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
              "Masukkan Angka",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            TextField(
              controller: _angkaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Input angka",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              onPressed: cekBilangan,
              child: Text("Cek"),
            ),

            SizedBox(height: 20),

            Text(hasilGanjilGenap, style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text(hasilPrima, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
