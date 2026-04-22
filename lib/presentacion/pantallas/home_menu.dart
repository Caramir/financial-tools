import 'package:flutter/material.dart';
import 'calculadoras_page.dart';
import 'ajustes_page.dart';

class HomeMenu extends StatefulWidget {
  final void Function(ThemeMode) onThemeChanged;
  final ThemeMode themeMode;

  const HomeMenu({
    super.key,
    required this.onThemeChanged,
    required this.themeMode,
  });

  @override
  State<HomeMenu> createState() => _HomeMenuState();
}

class _HomeMenuState extends State<HomeMenu> {
  int _paginaActual = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> paginas = [
      const CalculadorasPage(),
      AjustesPage(
        onThemeChanged: widget.onThemeChanged,
        themeMode: widget.themeMode,
      ),
    ];

    return Scaffold(
      body: paginas[_paginaActual],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _paginaActual,
        onDestinationSelected: (index) {
          setState(() => _paginaActual = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Calculadoras',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}