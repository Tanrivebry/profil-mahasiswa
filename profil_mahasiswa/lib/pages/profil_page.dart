import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/profile.dart';
import '../models/profile_data.dart';
import '../widgets/app_card.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_item.dart';
import '../widgets/stat_tile.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final Profile _profile = buatProfileContoh();

  void _ubahStatus(StatusMahasiswa status) {
    setState(() => _profile.ubahStatus(status));
  }

  void _hapusHobi(String hobi) {
    setState(() => _profile.hapusHobi(hobi));
  }

  Future<void> _tambahHobi() async {
    final controller = TextEditingController();
    final hasil = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Hobi'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Contoh: Fotografi'),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Tambah'),
          ),
        ],
      ),
    );

    if (hasil == null || !mounted) return;

    var berhasil = false;
    setState(() => berhasil = _profile.tambahHobi(hasil));
    if (!berhasil) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hobi kosong atau sudah ada')),
      );
    }
  }

  Future<void> _salin(String label, String nilai) async {
    await Clipboard.setData(ClipboardData(text: nilai));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$label disalin')));
  }

  // ---------- Bagian-bagian halaman ----------

  Widget _statistik() {
    return Row(
      children: [
        Expanded(
          child: StatTile(
            icon: Icons.code_rounded,
            value: '${_profile.skill.length}',
            label: 'Skill',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatTile(
            icon: Icons.favorite_rounded,
            value: '${_profile.hobi.length}',
            label: 'Hobi',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatTile(
            icon: Icons.insights_rounded,
            value: '${(_profile.rataRataSkill * 100).round()}%',
            label: 'Rata-rata',
          ),
        ),
      ],
    );
  }

  Widget _kontak() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Informasi & Kontak', icon: Icons.person_rounded),
        InfoCard(
          icon: Icons.badge_rounded,
          label: 'NIM',
          value: _profile.nim,
          onTap: () => _salin('NIM', _profile.nim),
        ),
        const SizedBox(height: 10),
        InfoCard(
          icon: Icons.school_rounded,
          label: 'Jurusan',
          value: _profile.jurusan,
        ),
        const SizedBox(height: 10),
        InfoCard(
          icon: Icons.email_rounded,
          label: 'Email',
          value: _profile.email,
          onTap: () => _salin('Email', _profile.email),
        ),
        const SizedBox(height: 10),
        InfoCard(
          icon: Icons.phone_rounded,
          label: 'Telepon',
          value: _profile.telepon,
          onTap: () => _salin('Nomor telepon', _profile.telepon),
        ),
      ],
    );
  }

  Widget _skill() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Skill', icon: Icons.bolt_rounded),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _profile.skill.length,
            itemBuilder: (context, i) => SkillItem(skill: _profile.skill[i]),
          ),
        ),
      ],
    );
  }

  Widget _hobi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Hobi',
          icon: Icons.interests_rounded,
          trailing: IconButton.filledTonal(
            tooltip: 'Tambah hobi',
            onPressed: _tambahHobi,
            icon: const Icon(Icons.add_rounded),
          ),
        ),
        if (_profile.hobi.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Belum ada hobi. Tekan tombol + untuk menambah.'),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _profile.hobi.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 160,
              mainAxisExtent: 88,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, i) {
              final h = _profile.hobi[i];
              return HobbyItem(hobi: h, onDelete: () => _hapusHobi(h));
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProfileHeader(
              profile: _profile,
              isDark: widget.isDark,
              onToggleTheme: widget.onToggleTheme,
              onStatusSelected: _ubahStatus,
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                  // Responsif: 2 kolom di layar lebar, 1 kolom di layar sempit.
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final lebar = constraints.maxWidth >= 700;
                      return Column(
                        children: [
                          _statistik(),
                          const SizedBox(height: 24),
                          if (lebar)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 4, child: _kontak()),
                                const SizedBox(width: 20),
                                Expanded(
                                  flex: 6,
                                  child: Column(
                                    children: [
                                      _skill(),
                                      const SizedBox(height: 24),
                                      _hobi(),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          else
                            Column(
                              children: [
                                _kontak(),
                                const SizedBox(height: 24),
                                _skill(),
                                const SizedBox(height: 24),
                                _hobi(),
                              ],
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
