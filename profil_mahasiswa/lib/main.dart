import 'package:material_ui/material_ui.dart';

import 'pages/profil_page.dart';
import 'theme/app_theme.dart';

void main() => runApp(const MyApp());

/// Root aplikasi. StatefulWidget supaya bisa mengubah ThemeMode dengan setState().
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  bool get _isDark => _themeMode == ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _isDark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: ProfilPage(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}
