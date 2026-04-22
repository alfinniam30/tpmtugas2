import 'package:calculator/screen/calculator_page.dart';
import 'package:calculator/screen/cek_bilangan_page.dart';
import 'package:calculator/screen/kelompok_page.dart';
import 'package:calculator/screen/piramid_page.dart';
import 'package:calculator/screen/stopwatch_page.dart';
import 'package:calculator/screen/tanggal_page.dart'; // TAMBAHAN
import 'package:flutter/material.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  void _logout(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Logout Berhasil")));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Selamat Datang $username",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                ),
              ),
            ),
            SizedBox(height: 10),

            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KelompokPage()),
                );
              },
              child: Card(
                color: Colors.teal,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person, size: 50, color: Colors.white),
                      SizedBox(width: 20),
                      Text(
                        "Data Kelompok",
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: 'Inter',
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  // KALKULATOR
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CalculatorPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.teal,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calculate_outlined,
                              size: 50, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Kalkulator",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),

                  // PIRAMID
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PiramidPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.teal,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.change_history,
                              size: 50, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Piramid",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),

                  // CEK BILANGAN
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CekBilanganPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.teal,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.onetwothree_rounded,
                              size: 50, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Cek bilangan",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),

                  // STOPWATCH
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const StopwatchPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.teal,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.timer_off_outlined,
                              size: 50, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Stopwatch",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),

                  // ⭐ FITUR TANGGAL (BARU)
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TanggalPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.teal,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month,
                              size: 50, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Tanggal",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}