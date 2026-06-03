import 'package:flutter/material.dart';

import '../features/shell/presentation/dayloop_shell.dart';
import 'theme/app_theme.dart';

class DayloopApp extends StatefulWidget {
  const DayloopApp({super.key});

  @override
  State<DayloopApp> createState() => _DayloopAppState();
}

class _DayloopAppState extends State<DayloopApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _handleThemeModeChanged(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dayloop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: DayloopShell(
        themeMode: _themeMode,
        onThemeModeChanged: _handleThemeModeChanged,
      ),
    );
  }
}
