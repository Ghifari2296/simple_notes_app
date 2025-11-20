import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';
import 'notes_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('theme_mode') ?? 'light';
    final savedLogin = prefs.getBool('is_logged_in') ?? false;

    setState(() {
      _themeMode = savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
      _isLoggedIn = savedLogin;
    });
  }

  // ✅ Fungsi publik — bisa dipanggil dari luar file
  Future<void> toggleTheme() async {
    final newMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', newMode == ThemeMode.dark ? 'dark' : 'light');

    setState(() {
      _themeMode = newMode;
    });
  }

  Future<void> setLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', value);
    setState(() {
      _isLoggedIn = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Notes App',
      theme: _buildTheme(Colors.teal.shade500, Colors.teal.shade50, false),
      darkTheme: _buildTheme(Colors.teal.shade300, Colors.grey.shade900, true),
      themeMode: _themeMode,
      home: _isLoggedIn
          ? NotesPage(
              onLogout: () => setLogin(false),
              onToggleTheme: toggleTheme, // ✅ dikirim ke NotesPage
            )
          : LoginPage(onLogin: () => setLogin(true)),
      routes: {
        '/login': (ctx) => LoginPage(onLogin: () => setLogin(true)),
        '/notes': (ctx) => NotesPage(
          onLogout: () => setLogin(false),
          onToggleTheme: toggleTheme, // ✅ dikirim ke NotesPage
        ),
      },
    );
  }

  ThemeData _buildTheme(Color primary, Color appBarBg, bool isDark) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: isDark ? Brightness.dark : Brightness.light,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: appBarBg,
        foregroundColor: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade900,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade900,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      fontFamily: 'Poppins',
    );
  }
}