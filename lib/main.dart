import 'package:financial_tools/presentacion/pantallas/home_menu.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());  
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _cambiarTema(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1B5E20), // verde oscuro
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1565C0), // azul profesional
        brightness: Brightness.dark,
      ),
      home: HomeMenu(onThemeChanged: _cambiarTema, themeMode: _themeMode),
    );
  }
}