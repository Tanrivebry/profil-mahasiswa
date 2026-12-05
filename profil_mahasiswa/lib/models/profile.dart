/// Status kuliah mahasiswa.
enum StatusMahasiswa {
  aktif('Aktif'),
  cuti('Cuti'),
  lulus('Lulus');

  const StatusMahasiswa(this.label);
  final String label;
}

/// Satu skill beserta tingkat penguasaan (0.0 - 1.0).
class Skill {
  const Skill({required this.nama, required this.level})
      : assert(level >= 0 && level <= 1);

  final String nama;
  final double level;

  int get persen => (level * 100).round();

  String get tingkat {
    if (level >= 0.8) return 'Mahir';
    if (level >= 0.5) return 'Menengah';
    return 'Pemula';
  }
}

/// Data diri mahasiswa.
class Profile {
  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    List<String>? hobi,
    List<Skill>? skill,
    this.status = StatusMahasiswa.aktif,
    this.fotoAsset = 'assets/images/foto.jpg',
  })  : hobi = hobi ?? [],
        skill = skill ?? [];

  final String nama;
  final String nim;
  final String jurusan;
  final String email;
  final String telepon;
  final List<String> hobi;
  final List<Skill> skill;
  final String fotoAsset;
  StatusMahasiswa status;

  /// Inisial nama, dipakai saat foto belum tersedia. Contoh: "Andi Pratama" -> "AP".
  String get inisial {
    final kata =
        nama.trim().split(RegExp(r'\s+')).where((k) => k.isNotEmpty).toList();
    if (kata.isEmpty) return '?';
    if (kata.length == 1) return kata.first[0].toUpperCase();
    return (kata.first[0] + kata.last[0]).toUpperCase();
  }

  double get rataRataSkill {
    if (skill.isEmpty) return 0;
    final total = skill.map((s) => s.level).reduce((a, b) => a + b);
    return total / skill.length;
  }

  /// Menambah hobi. Mengembalikan false jika kosong atau sudah ada.
  bool tambahHobi(String hobiBaru) {
    final bersih = hobiBaru.trim();
    if (bersih.isEmpty) return false;
    final sudahAda = hobi.any((h) => h.toLowerCase() == bersih.toLowerCase());
    if (sudahAda) return false;
    hobi.add(bersih);
    return true;
  }

  void hapusHobi(String h) => hobi.remove(h);

  void ubahStatus(StatusMahasiswa baru) => status = baru;
}
