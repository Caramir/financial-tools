import 'package:flutter/material.dart';

class AjustesPage extends StatelessWidget {
  final void Function(ThemeMode) onThemeChanged;
  final ThemeMode themeMode;

  const AjustesPage({
    super.key,
    required this.onThemeChanged,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          const Text(
            'APARIENCIA',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 3.5),
          ),
          const SizedBox(height: 12),
          _OpcionTema(
            icono: Icons.light_mode,
            titulo: 'Claro',
            seleccionado: themeMode == ThemeMode.light,
            onTap: () => onThemeChanged(ThemeMode.light),
          ),
          _OpcionTema(
            icono: Icons.dark_mode,
            titulo: 'Oscuro',
            seleccionado: themeMode == ThemeMode.dark,
            onTap: () => onThemeChanged(ThemeMode.dark),
          ),
          _OpcionTema(
            icono: Icons.phone_android,
            titulo: 'Igual que el sistema',
            seleccionado: themeMode == ThemeMode.system,
            onTap: () => onThemeChanged(ThemeMode.system),
          ),
        ],
      ),
    );
  }
}

class _OpcionTema extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final bool seleccionado;
  final VoidCallback onTap;

  const _OpcionTema({
    required this.icono,
    required this.titulo,
    required this.seleccionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: seleccionado ? colorScheme.primaryContainer : null,
      child: ListTile(
        leading: Icon(
          icono,
          color: seleccionado ? colorScheme.primary : null,
        ),
        title: Text(
          titulo,
          style: TextStyle(
            fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
            color: seleccionado ? colorScheme.primary : null,
          ),
        ),
        trailing: seleccionado
            ? Icon(Icons.check_circle, color: colorScheme.primary)
            : const Icon(Icons.circle_outlined),
        onTap: onTap,
      ),
    );
  }
}