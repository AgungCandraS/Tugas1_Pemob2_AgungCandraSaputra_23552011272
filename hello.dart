import 'dart:io';
import 'dart:convert';

// Fungsi prompt input singkat
String prompt(String message) {
  stdout.write('$message: ');
  return stdin.readLineSync(encoding: utf8)?.trim() ?? '';
}

// Fungsi asynchronous untuk ambil kata motivasi
Future<String> getMotivation() async {
  await Future.delayed(const Duration(seconds: 1)); // simulasi delay async
  final motivasi = [
    "Jangan takut gagal, takutlah kalau tidak mencoba, Karna kegagalan adalah kesuksesan yang tertunda.",
    "Jangan pernah menyerah, karena kamu tidak pernah tahu seberapa dekat kamu dengan keberhasilan.",
    "Kesuksesan adalah milik mereka yang berani mengambil risiko.",
  ];
  final index = DateTime.now().millisecondsSinceEpoch % motivasi.length;
  return motivasi[index];
}

void main() async {
  print("===== Tugas Dart Essentials =====\n");

  // Input data diri
  print(">> Isi Data Diri");
  final nama = prompt("Nama");
  final nim = prompt("NIM");
  final prodi = prompt("Program Studi");
  final semester = prompt("Semester");

  // List mata kuliah (tetap)
  final mataKuliah = [
    "Bahasa Indonesia",
    "Intelegensi Buatan",
    "Keamanan Informasi",
    "Keamanan Jaringan",
    "Pemrograman Mobile 2",
    "Pemrograman Web 1",
    "Sistem Informasi Enterprise",
    "Sistem Mikroprosesor",
  ];

  // Input harapan nilai
  print("\n>> Harapan Nilai per Mata Kuliah (contoh: A, A-, B+)");
  final Map<String, String> harapanNilai = {};
  for (final mk in mataKuliah) {
    final nilai = prompt("Harapan nilai untuk $mk");
    harapanNilai[mk] = nilai;
  }

  // Tampilkan hasil
  print("\n===== DATA MAHASISWA =====");
  print("Nama     : $nama");
  print("NIM      : $nim");
  print("Prodi    : $prodi");
  print("Semester : $semester");

  print("\n===== HARAPAN NILAI =====");
  for (var i = 0; i < mataKuliah.length; i++) {
    final mk = mataKuliah[i];
    print("${i + 1}. $mk -> ${harapanNilai[mk]}");
  }

  // Asynchronous: kata motivasi
  print("\nMengambil kata motivasi...");
  final motivasi = await getMotivation();
  print("Motivasi: $motivasi");

  print("\n===== SELESAI =====");
}
