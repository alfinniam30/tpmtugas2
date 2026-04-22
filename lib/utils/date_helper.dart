import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';

class DateHelper {
  static List<String> hari = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
  ];

  static List<String> wetonList = [
    "Legi",
    "Pahing",
    "Pon",
    "Wage",
    "Kliwon"
  ];

  static List<String> bulanSaka = [
    "Chaitra",
    "Vaisakha",
    "Jyaishtha",
    "Ashadha",
    "Shravana",
    "Bhadra",
    "Ashvina",
    "Kartika",
    "Agrahayana",
    "Pausha",
    "Magha",
    "Phalguna",
  ];

  static List<String> bulanHijriah = [
    "Muharram",
    "Safar",
    "Rabiul Awal",
    "Rabiul Akhir",
    "Jumadil Awal",
    "Jumadil Akhir",
    "Rajab",
    "Syaban",
    "Ramadan",
    "Syawal",
    "Zulkaidah",
    "Zulhijah",
  ];

  static String getWeton(DateTime date) {
    DateTime ref = DateTime(2024, 1, 1);
    int selisih = date.difference(ref).inDays;
    return wetonList[(selisih % 5 + 5) % 5];
  }

  static String getTanggalMasehi(DateTime date) {
    return DateFormat('dd MMMM yyyy', 'id_ID').format(date);
  }

  static String getHijriDate(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    String namaBulan = bulanHijriah[hijri.hMonth - 1];
    return "${hijri.hDay} $namaBulan ${hijri.hYear} H";
  }

  static int getTahunSaka(DateTime date) {
    return date.month < 3 ? date.year - 79 : date.year - 78;
  }

  static String getUmurDetail(DateTime birth) {
    DateTime now = DateTime.now();

    int tahun = now.year - birth.year;
    int bulan = now.month - birth.month;
    int hari = now.day - birth.day;
    int jam = now.hour - birth.hour;
    int menit = now.minute - birth.minute;

    if (menit < 0) {
      menit += 60;
      jam--;
    }
    if (jam < 0) {
      jam += 24;
      hari--;
    }
    if (hari < 0) {
      hari += DateTime(now.year, now.month, 0).day;
      bulan--;
    }
    if (bulan < 0) {
      bulan += 12;
      tahun--;
    }

    return "$tahun tahun, $bulan bulan, $hari hari, $jam jam, $menit menit";
  }

  static Map<String, dynamic> getTanggalSakaDetail(DateTime date) {
    final int year = date.year;

    final List<Map<String, dynamic>> currentYearMonths = [
      {"name": "Chaitra", "start": DateTime(year, 3, 22)},
      {"name": "Vaisakha", "start": DateTime(year, 4, 21)},
      {"name": "Jyaishtha", "start": DateTime(year, 5, 22)},
      {"name": "Ashadha", "start": DateTime(year, 6, 22)},
      {"name": "Shravana", "start": DateTime(year, 7, 23)},
      {"name": "Bhadra", "start": DateTime(year, 8, 23)},
      {"name": "Ashvina", "start": DateTime(year, 9, 23)},
      {"name": "Kartika", "start": DateTime(year, 10, 23)},
      {"name": "Agrahayana", "start": DateTime(year, 11, 22)},
      {"name": "Pausha", "start": DateTime(year, 12, 22)},
    ];

    final List<Map<String, dynamic>> nextYearMonths = [
      {"name": "Magha", "start": DateTime(year, 1, 21)},
      {"name": "Phalguna", "start": DateTime(year, 2, 20)},
    ];

    DateTime startDate;
    String monthName;

    if (!date.isBefore(DateTime(year, 3, 22))) {
      startDate = currentYearMonths[0]["start"];
      monthName = currentYearMonths[0]["name"];

      for (var item in currentYearMonths) {
        if (!date.isBefore(item["start"])) {
          startDate = item["start"];
          monthName = item["name"];
        }
      }
    } else {
      startDate = nextYearMonths[0]["start"];
      monthName = nextYearMonths[0]["name"];

      for (var item in nextYearMonths) {
        if (!date.isBefore(item["start"])) {
          startDate = item["start"];
          monthName = item["name"];
        }
      }
    }

    int daySaka = date.difference(startDate).inDays + 1;
    int yearSaka = getTahunSaka(date);

    return {
      "day": daySaka,
      "month": monthName,
      "year": yearSaka,
    };
  }

  static String getTanggalSakaLengkap(DateTime date) {
    final saka = getTanggalSakaDetail(date);
    return "${saka["day"]} ${saka["month"]} ${saka["year"]} Saka";
  }

  static String formatHijriahInput(int day, int month, int year) {
    return "$day ${bulanHijriah[month - 1]} $year H";
  }

  static String hijriahToMasehi(int day, int month, int year) {
    final helper = HijriCalendar();
    final date = helper.hijriToGregorian(year, month, day);
    return DateFormat('dd MMMM yyyy', 'id_ID').format(date);
  }
}