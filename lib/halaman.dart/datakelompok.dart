import 'package:flutter/material.dart';

class DataKelompokPage extends StatelessWidget {
  const DataKelompokPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Kelompok')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('aset/image/foto1.jpeg', width: 100, height: 100),
            const SizedBox(height: 10),
            const Text(
              '1. Muhammad Alfin Niam (NIM: 123220030)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Image.asset('aset/image/foto2.jpeg', width: 100, height: 100),
            const SizedBox(height: 10),
            const Text(
              '2. Thariq (NIM: 12323xxxx)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
          ],
        ),
      ),
    );
  }
}
