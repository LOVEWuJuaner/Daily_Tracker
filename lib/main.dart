import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _storage = StorageService();
  AppThemeData _theme = AppThemes.minimalist;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final key = await _storage.getThemeKey();
    if (mounted) {
      setState(() {
        _theme = AppThemes.byKey(key ?? 'minimalist');
        _loaded = true;
      });
    }
  }

  Future<void> _changeTheme(String key) async {
    await _storage.saveThemeKey(key);
    if (mounted) {
      setState(() {
        _theme = AppThemes.byKey(key);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '我的日记',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _theme.primary,
          surface: _theme.background,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: _theme.background,
        appBarTheme: AppBarTheme(
          backgroundColor: _theme.background,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        timePickerTheme: TimePickerThemeData(
          backgroundColor: _theme.cardBackground,
          hourMinuteColor: _theme.inputBackground,
          dialBackgroundColor: _theme.inputBackground,
          entryModeIconColor: _theme.primary,
          dayPeriodColor: _theme.primaryLight,
          dayPeriodTextColor: Colors.white,
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: _theme.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: _loaded
          ? HomeScreen(
              theme: _theme,
              onThemeChange: _changeTheme,
            )
          : MaterialApp(
              home: Scaffold(
                backgroundColor: _theme.background,
                body: const Center(child: CircularProgressIndicator()),
              ),
            ),
    );
  }
}
