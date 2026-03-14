import 'package:flutter/material.dart';

class CountPage extends StatefulWidget {
  const CountPage({super.key});

  @override
  _CountPageState createState() => _CountPageState();
}

class _CountPageState extends State<CountPage> {
  final TextEditingController _numController = TextEditingController();
  int _digitCount = 0;

  void _countDigits() {
    String input = _numController.text;
    setState(() {
      _digitCount = input.isNotEmpty && int.tryParse(input) != null ? input.length : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hitung Jumlah Angka')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _numController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Masukkan angka'),
              onChanged: (value) => _countDigits(),
            ),
            const SizedBox(height: 20),
            Text(
              'Jumlah Digit: $_digitCount',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
