import 'package:flutter/material.dart';
import '../main.dart'; // Importa main para acceder al controlador del tema.

// Página de configuración.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = PortfolioProApp.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes e Información'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text('Tema Oscuro'),
            value: themeController.currentThemeMode == ThemeMode.dark,
            onChanged: (isDark) {
              themeController.changeTheme(isDark ? ThemeMode.dark : ThemeMode.light);
            },
            secondary: const Icon(Icons.brightness_6_outlined),
          ),
          const Divider(),
          ListTile(
            title: const Text('Acerca de la App'),
            leading: const Icon(Icons.info_outline_rounded),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Portfolio Pro',
                applicationVersion: '3.0.0',
                children: [
                  const Text('Desarrollado por Arturo Perez'),
                  const Text('Este es un portafolio de demos y utilidades hecho en Flutter con un diseño renovado.'),
                ]
              );
            },
          )
        ],
      ),
    );
  }
}
