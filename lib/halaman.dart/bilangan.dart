import 'package:flutter/material.dart';

class BilanganPage extends StatefulWidget {
  const BilanganPage({super.key});

  @override
  _BilanganPageState createState() => _BilanganPageState();
}

class _BilanganPageState extends State<BilanganPage> {
  final TextEditingController _numController = TextEditingController();
  String _result = '';

  bool _isPrime(int number) {
    if (number <= 1) return false;
    for (int i = 2; i <= number ~/ 2; i++) {
      if (number % i == 0) {
        return false;
      }
    }
    return true;
  }

  void _checkNumber() {
    int? number = int.tryParse(_numController.text);

    setState(() {
      if (number == null) {
        _result = 'Masukkan angka yang valid';
      } else {
        String ganjilGenap =
            (number % 2 == 0) ? 'Bilangan Genap' : 'Bilangan Ganjil';

        String prima =
            _isPrime(number) ? 'Bilangan Prima' : 'Bukan Bilangan Prima';

        _result = '$ganjilGenap\n$prima';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cek Bilangan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _numController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Masukkan angka',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _checkNumber(),
            ),
            const SizedBox(height: 20),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}