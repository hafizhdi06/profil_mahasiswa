import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/profil_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.light;

  void _toggleTheme() => setState(() {
        _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      });

  ThemeData _tema(Brightness b) {
    final dark = b == Brightness.dark;
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF3F51B5), // primary
        secondary: const Color(0xFFFF9800), // secondary
        brightness: b,
      ),
      scaffoldBackgroundColor: dark ? const Color(0xFF121212) : const Color(0xFFF4F6FB), // background
    );
    return base.copyWith(textTheme: GoogleFonts.poppinsTextTheme(base.textTheme));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      themeMode: _mode,
      home: ProfilPage(isDark: _mode == ThemeMode.dark, onToggleTheme: _toggleTheme),
    );
  }
}
