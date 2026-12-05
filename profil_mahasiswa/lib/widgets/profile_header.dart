import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';
import 'status_badge.dart';

/// Header profil: gradient + foto bulat yang menimpa batas bawah (Stack).
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.isDark,
    required this.onToggleTheme,
    required this.onStatusSelected,
  });

  final Profile profile;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final ValueChanged<StatusMahasiswa> onStatusSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: 190,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [scheme.primary, scheme.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(36)),
              ),
              child: Stack(
                children: [
                  const Positioned(top: -40, left: -30, child: _Circle(150, 0.10)),
                  const Positioned(bottom: -30, right: 20, child: _Circle(110, 0.12)),
                  Positioned(
                    top: 0,
                    right: 4,
                    child: SafeArea(
                      child: IconButton(
                        tooltip: isDark ? 'Mode terang' : 'Mode gelap',
                        onPressed: onToggleTheme,
                        icon: Icon(
                          isDark
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(bottom: -60, child: _Avatar(profile: profile)),
          ],
        ),
        const SizedBox(height: 68),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            profile.nama,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${profile.jurusan}  |  ${profile.nim}',
          style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        StatusBadge(status: profile.status, onSelected: onStatusSelected),
      ],
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle(this.size, this.opacity);

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: scheme.surface,
        border: Border.all(color: scheme.surface, width: 4),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          profile.fotoAsset,
          fit: BoxFit.cover,
          // Jika foto belum ada, tampilkan inisial.
          errorBuilder: (context, error, stackTrace) => Container(
            color: scheme.primaryContainer,
            alignment: Alignment.center,
            child: Text(
              profile.inisial,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
