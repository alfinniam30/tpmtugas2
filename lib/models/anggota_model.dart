class AnggotaModel {
  String nama;
  String nim;
  String fotoProfile;
  String jurusan;
  String motivasi;

  AnggotaModel({
    required this.nama,
    required this.nim,
    required this.fotoProfile,
    required this.jurusan,
    required this.motivasi,
  });
}

List<AnggotaModel> daftarAnggota = [
  AnggotaModel(
    nama: 'Muhammad Thoriq Aziz',
    nim: '123230233',
    fotoProfile: 'images/anggota/thoriq.jpeg',
    jurusan: 'Informatika',
    motivasi: 'Capek jadi gen z',
  ),

  AnggotaModel(
    nama: 'Muhammad Alfin Niam',
    nim: '123220030',
    fotoProfile: 'images/anggota/alfin.jpeg',
    jurusan: 'Informatika',
    motivasi: 'begitulah',
  ),
];
