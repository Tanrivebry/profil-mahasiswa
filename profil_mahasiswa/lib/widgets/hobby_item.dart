import 'package:material_ui/material_ui.dart';

import 'app_card.dart';

/// Kartu satu hobi dengan ikon otomatis dan tombol hapus.
class HobbyItem extends StatelessWidget {
  const HobbyItem({super.key, required this.hobi, required this.onDelete});

  final String hobi;
  final VoidCallback onDelete;

  static IconData _iconFor(String hobi) {
    final k = hobi.toLowerCase();
    if (k.contains('baca') || k.contains('buku')) return Icons.menu_book_rounded;
    if (k.contains('gitar') || k.contains('musik') || k.contains('piano')) {
      return Icons.music_note_rounded;
    }
    if (k.contains('foto')) return Icons.photo_camera_rounded;
    if (k.contains('game')) return Icons.sports_esports_rounded;
    if (k.contains('travel') || k.contains('jalan')) return Icons.flight_rounded;
    if (k.contains('badminton') || k.contains('bola') || k.contains('olahraga')) {
      return Icons.sports_tennis_rounded;
    }
    if (k.contains('masak')) return Icons.restaurant_rounded;
    if (k.contains('gambar') || k.contains('desain')) return Icons.brush_rounded;
    return Icons.favorite_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_iconFor(hobi), color: scheme.primary, size: 26),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    hobi,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: InkWell(
              onTap: onDelete,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(Icons.close_rounded, size: 16, color: scheme.outline),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
