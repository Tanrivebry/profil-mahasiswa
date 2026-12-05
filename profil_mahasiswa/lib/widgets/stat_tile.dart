import 'package:material_ui/material_ui.dart';

import 'app_card.dart';

/// Kotak statistik kecil (angka + label).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        children: [
          Icon(icon, color: scheme.secondary),
          const SizedBox(height: 6),
          Text(value,
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          Text(label,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
