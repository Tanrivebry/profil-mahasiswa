import 'package:material_ui/material_ui.dart';

import 'app_card.dart';

/// Kartu satu baris informasi (label + nilai) memakai Card + ListTile.
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      padding: EdgeInsets.zero,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: scheme.secondary.withValues(alpha: 0.15),
          child: Icon(icon, color: scheme.secondary, size: 20),
        ),
        title: Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        subtitle: Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        trailing: onTap == null
            ? null
            : Icon(Icons.copy_rounded, size: 18, color: scheme.outline),
      ),
    );
  }
}
