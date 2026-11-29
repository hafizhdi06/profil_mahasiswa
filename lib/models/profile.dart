import 'package:flutter/material.dart';
import 'dart:typed_data';

/// Enum status mahasiswa.
enum StatusMahasiswa { aktif, cuti, lulus }

extension StatusMahasiswaX on StatusMahasiswa {
  String get label => switch (this) {
        StatusMahasiswa.aktif => 'Aktif',
        StatusMahasiswa.cuti => 'Cuti',
        StatusMahasiswa.lulus => 'Lulus',
      };

  Color get warna => switch (this) {
        StatusMahasiswa.aktif => Colors.green,
        StatusMahasiswa.cuti => Colors.orange,
        StatusMahasiswa.lulus => Colors.blue,
      };
}

class Skill {
  final String nama;
  final double level; // 0.0 - 1.0
  const Skill(this.nama, this.level);
}

class Hobi {
  final String nama;
  final IconData icon;
  const Hobi(this.nama, this.icon);
}

class Profile {
  String nama, nim, jurusan, email, telepon;
Uint8List? fotoBytes; // foto hasil pilihan user (null = pakai foto bawaan)
  final List<Hobi> hobi;
  final List<Skill> skill;
  StatusMahasiswa status;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.hobi,
    required this.skill,
    this.status = StatusMahasiswa.aktif,
  });

  /// Fungsi menampilkan data.
  String ringkasan() => '$nama ($nim) - $jurusan';

  double get rataRataSkill => skill.isEmpty
      ? 0
      : skill.map((s) => s.level).reduce((a, b) => a + b) / skill.length;

  /// Fungsi memanipulasi data: ganti status ke nilai enum berikutnya.
  void gantiStatus() {
    status = StatusMahasiswa.values[(status.index + 1) % StatusMahasiswa.values.length];
  }
}

// ===== GANTI DATA DI BAWAH INI DENGAN DATA DIRIMU =====
final Profile dataProfil = Profile(
  nama: 'Nama Lengkap Kamu',
  nim: '12345678',
  jurusan: 'Teknik Informatika',
  email: 'nama@email.com',
  telepon: '0812-3456-7890',
  status: StatusMahasiswa.aktif,
  hobi: const [
    Hobi('Coding', Icons.code),
    Hobi('Gaming', Icons.sports_esports),
    Hobi('Musik', Icons.headphones),
    Hobi('Traveling', Icons.flight),
    Hobi('Membaca', Icons.menu_book),
    Hobi('Fotografi', Icons.camera_alt),
  ],
  skill: const [
    Skill('Flutter', 0.8),
    Skill('Dart', 0.75),
    Skill('UI/UX Design', 0.6),
    Skill('Git & GitHub', 0.7),
  ],
);
