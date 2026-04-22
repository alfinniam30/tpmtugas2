import 'package:flutter/material.dart';
import '../utils/date_helper.dart';

class TanggalPage extends StatefulWidget {
  const TanggalPage({super.key});

  @override
  State<TanggalPage> createState() => _TanggalPageState();
}

class _TanggalPageState extends State<TanggalPage> {
  DateTime? selectedDate;
  DateTime? birthDate;

  String hari = "-";
  String weton = "-";
  String masehi = "-";
  String hijriah = "-";
  String tanggalSaka = "-";
  String tahunSaka = "-";
  String umur = "-";

  String hasilMasehiDariHijriah = "-";
  String hasilHijriahDipilih = "-";

  int selectedHijriDay = 1;
  int selectedHijriMonth = 1;
  int selectedHijriYear = 1447;

  Future<void> pickTanggal() async {
    final DateTime now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(1938),
      lastDate: DateTime(2076),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        hari = DateHelper.hari[picked.weekday - 1];
        weton = DateHelper.getWeton(picked);
        masehi = DateHelper.getTanggalMasehi(picked);
        hijriah = DateHelper.getHijriDate(picked);
        tanggalSaka = DateHelper.getTanggalSakaLengkap(picked);
        tahunSaka = DateHelper.getTahunSaka(picked).toString();
      });
    }
  }

  Future<void> pickTanggalLahir() async {
    final DateTime now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: birthDate ?? DateTime(2000),
      firstDate: DateTime(0),
      lastDate: now,
    );

    if (picked != null) {
      setState(() {
        birthDate = picked;
        umur = DateHelper.getUmurDetail(picked);
      });
    }
  }

  void convertHijriahToMasehi() {
    setState(() {
      hasilHijriahDipilih = DateHelper.formatHijriahInput(
        selectedHijriDay,
        selectedHijriMonth,
        selectedHijriYear,
      );

      hasilMasehiDariHijriah = DateHelper.hijriahToMasehi(
        selectedHijriDay,
        selectedHijriMonth,
        selectedHijriYear,
      );
    });
  }

  Widget item(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget dropdownHijriah({
    required String title,
    required int value,
    required List<int> items,
    required ValueChanged<int?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        DropdownButtonFormField<int>(
          value: value,
          items: items
              .map(
                (e) => DropdownMenuItem<int>(
                  value: e,
                  child: Text(e.toString()),
                ),
              )
              .toList(),
          onChanged: onChanged,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget dropdownBulanHijriah() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Bulan Hijriah",
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        DropdownButtonFormField<int>(
          value: selectedHijriMonth,
          items: List.generate(12, (index) {
            final monthNumber = index + 1;
            return DropdownMenuItem<int>(
              value: monthNumber,
              child: Text(DateHelper.bulanHijriah[index]),
            );
          }),
          onChanged: (value) {
            setState(() {
              selectedHijriMonth = value!;
            });
          },
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fitur Tanggal")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: pickTanggal,
              child: const Text("Pilih Tanggal Masehi"),
            ),
            const SizedBox(height: 10),
            item("Hari", hari),
            item("Weton", weton),
            item("Masehi", masehi),
            item("Hijriah", hijriah),
            item("Tanggal Saka", tanggalSaka),
            item("Tahun Saka", tahunSaka),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: pickTanggalLahir,
              child: const Text("Pilih Tanggal Lahir"),
            ),
            const SizedBox(height: 10),
            item("Umur", umur),

            const SizedBox(height: 30),

            const Text(
              "Konversi Hijriah ➝ Masehi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            dropdownHijriah(
              title: "Tanggal Hijriah",
              value: selectedHijriDay,
              items: List.generate(30, (index) => index + 1),
              onChanged: (value) {
                setState(() {
                  selectedHijriDay = value!;
                });
              },
            ),

            const SizedBox(height: 12),

            dropdownBulanHijriah(),

            const SizedBox(height: 12),

            dropdownHijriah(
              title: "Tahun Hijriah",
              value: selectedHijriYear,
              items: List.generate(144, (index) => 1357 + index),
              onChanged: (value) {
                setState(() {
                  selectedHijriYear = value!;
                });
              },
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: convertHijriahToMasehi,
              child: const Text("Convert Hijriah ke Masehi"),
            ),

            const SizedBox(height: 10),

            item("Hijriah Dipilih", hasilHijriahDipilih),
            item("Hasil Masehi", hasilMasehiDariHijriah),
          ],
        ),
      ),
    );
  }
}