import 'profile.dart';

/// Data contoh. Ganti dengan data dirimu sendiri.
Profile buatProfileContoh() {
  return Profile(
    nama: 'Tanri Vebriansyah',
    nim: '23552011384',
    jurusan: 'Teknik Informatika',
    email: 'tanri.vebry@gmail.com',
    telepon: '+62 858-7114-1116',
    status: StatusMahasiswa.aktif,
    hobi: [
      'Membaca',
      'Gitar',
      'Fotografi',
      'Gaming',
      'Traveling',
      'Badminton',
    ],
    skill: const [
      Skill(nama: 'Flutter & Dart', level: 0.85),
      Skill(nama: 'UI/UX Design', level: 0.70),
      Skill(nama: 'Java', level: 0.75),
      Skill(nama: 'SQL & Database', level: 0.65),
      Skill(nama: 'Public Speaking', level: 0.50),
    ],
  );
}
