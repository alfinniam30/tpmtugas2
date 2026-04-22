import 'package:flutter/material.dart';

class JumlahTotalPage extends StatefulWidget {
  const JumlahTotalPage({super.key});

  @override
  State<JumlahTotalPage> createState() => _JumlahTotalPageState();
}

class _JumlahTotalPageState extends State<JumlahTotalPage> {
  final TextEditingController _inputController = TextEditingController();

  double total = 0;

  void hitungTotal() {
    String input = _inputController.text;

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Masukkan data angka terlebih dahulu")),
      );
      return;
    }

    List<String> dataAngka = input.split(',');

    double jumlah = 0;

    for (String item in dataAngka) {
      double? angka = double.tryParse(item.trim());

      if (angka == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Format input salah. Gunakan contoh: 10, 20, 30"),
          ),
        );
        return;
      }

      jumlah += angka;
    }

    setState(() {
      total = jumlah;
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Jumlah Total Angka"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              "Masukkan beberapa angka dalam satu field, pisahkan dengan koma",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            SizedBox(height: 20),

            TextField(
              controller: _inputController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Contoh: 10, 20, 30, 5",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                onPressed: hitungTotal,
                child: Text("Hitung Total"),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Total: $total",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
