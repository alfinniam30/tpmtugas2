import 'dart:async';
import 'package:flutter/material.dart';

class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  State<StopwatchPage> createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  Timer? timer;
  int seconds = 0;
  bool isRunning = false;

  // 🔥 controller input
  final TextEditingController tahunC = TextEditingController();
  final TextEditingController bulanC = TextEditingController();
  final TextEditingController hariC = TextEditingController();
  final TextEditingController jamC = TextEditingController();
  final TextEditingController menitC = TextEditingController();
  final TextEditingController detikC = TextEditingController();

  void startStopwatch() {
    if (isRunning) return;

    isRunning = true;

    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      setState(() {
        seconds++;
      });
    });
  }

  void stopStopwatch() {
    timer?.cancel();
    isRunning = false;
    setState(() {});
  }

  void resetStopwatch() {
    timer?.cancel();
    setState(() {
      seconds = 0;
      isRunning = false;
    });
  }

  // 🔥 SET WAKTU AWAL
  void setCustomTime() {
    int tahun = int.tryParse(tahunC.text) ?? 0;
    int bulan = int.tryParse(bulanC.text) ?? 0;
    int hari = int.tryParse(hariC.text) ?? 0;
    int jam = int.tryParse(jamC.text) ?? 0;
    int menit = int.tryParse(menitC.text) ?? 0;
    int detik = int.tryParse(detikC.text) ?? 0;

    setState(() {
      seconds =
          detik +
          (menit * 60) +
          (jam * 3600) +
          (hari * 86400) +
          (bulan * 2592000) + // 30 hari
          (tahun * 31104000); // 360 hari
    });
  }

  String formatTime(int totalSeconds) {
    int tahun = totalSeconds ~/ 31104000;
    int sisa = totalSeconds % 31104000;

    int bulan = sisa ~/ 2592000;
    sisa %= 2592000;

    int hari = sisa ~/ 86400;
    sisa %= 86400;

    int jam = sisa ~/ 3600;
    sisa %= 3600;

    int menit = sisa ~/ 60;
    int detik = sisa % 60;

    return "$tahun th $bulan bl $hari hr\n$jam:$menit:$detik";
  }

  Widget inputField(String hint, TextEditingController c) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Stopwatch"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Stopwatch",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // 🔥 INPUT CUSTOM
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                inputField("th", tahunC),
                inputField("bl", bulanC),
                inputField("hr", hariC),
                inputField("jm", jamC),
                inputField("mn", menitC),
                inputField("dt", detikC),
              ],
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: setCustomTime,
              child: const Text("Set Waktu Awal"),
            ),

            const SizedBox(height: 30),

            Text(
              formatTime(seconds),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: startStopwatch,
                  child: const Text("Start"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: stopStopwatch,
                  child: const Text("Stop"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: resetStopwatch,
                  child: const Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
