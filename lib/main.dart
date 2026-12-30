import 'package:flutter/material.dart';

import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SwagHouseApp());
}

class SwagHouseApp extends StatefulWidget {
  const SwagHouseApp({super.key});

  @override
  State<SwagHouseApp> createState() => _SwagHouseAppState();
}

class _SwagHouseAppState extends State<SwagHouseApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: MaterialApp(
        title: 'SWAG HOUSE',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}
