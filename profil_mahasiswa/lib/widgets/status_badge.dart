import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';

/// Ekstensi UI untuk enum agar model tetap bersih dari urusan tampilan.
extension StatusUi on StatusMahasiswa {
  IconData get icon => switch (this) {
        StatusMahasiswa.aktif => Icons.school_rounded,
        StatusMahasiswa.cuti => Icons.pause_circle_rounded,
        StatusMahasiswa.lulus => Icons.workspace_premium_rounded,
      };

  Color get color => switch (this) {
        StatusMahasiswa.aktif => const Color(0xFF16A34A),
        StatusMahasiswa.cuti => const Color(0xFFF59E0B),
        StatusMahasiswa.lulus => const Color(0xFF2563EB),
      };
}

/// Lencana status. Ketuk untuk memilih status lain.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, required this.onSelected});

  final StatusMahasiswa status;
  final ValueChanged<StatusMahasiswa> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<StatusMahasiswa>(
      tooltip: 'Ubah status',
      onSelected: onSelected,
      itemBuilder: (_) => StatusMahasiswa.values
          .map(
            (s) => PopupMenuItem(
              value: s,
              child: Row(
                children: [
                  Icon(s.icon, color: s.color, size: 18),
                  const SizedBox(width: 8),
                  Text(s.label),
                ],
              ),
            ),
          )
          .toList(),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
        decoration: BoxDecoration(
          color: status.color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(status.icon, size: 16, color: status.color),
            const SizedBox(width: 6),
            Text(
              status.label,
              style: TextStyle(
                color: status.color,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            Icon(Icons.arrow_drop_down_rounded, color: status.color),
          ],
        ),
      ),
    );
  }
}
