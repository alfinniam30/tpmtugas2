import 'package:flutter/material.dart';
import 'calculator.dart';
import 'bilangan.dart';
import 'count.dart';
import 'datakelompok.dart';
import 'stopwatch_page.dart';
import 'piramid_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Utama')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CalculatorPage()),
                  );
                },
                child: const Text('Menu 1: Kalkulator'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BilanganPage()),
                  );
                },
                child: const Text('Menu 2: Cek Bilangan Ganjil/Genap'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CountPage()),
                  );
                },
                child: const Text('Menu 3: Hitung Jumlah Digit'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DataKelompokPage()),
                  );
                },
                child: const Text('Menu 4: Data Kelompok'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StopwatchPage()),
                  );
                },
                child: const Text('Menu 5: Stopwatch'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PiramidPage()),
                  );
                },
                child: const Text('Menu 6: Luas & Volume Piramida'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}