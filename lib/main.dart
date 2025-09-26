import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/app_shell.dart'; // El nuevo widget que controla la navegación.

// Punto de entrada de la aplicación.
void main() {
  runApp(const PortfolioProApp());
}

// Widget raíz de la aplicación.
class PortfolioProApp extends StatefulWidget {
  const PortfolioProApp({super.key});

  @override
  State<PortfolioProApp> createState() => _PortfolioProAppState();

  // Método para que los widgets hijos puedan acceder y modificar el estado del tema.
  static _PortfolioProAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_PortfolioProAppState>()!;
}

class _PortfolioProAppState extends State<PortfolioProApp> {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get currentThemeMode => _themeMode;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    
    return MaterialApp(
      title: 'Portfolio Pro',
      // --- Definición de los temas con la nueva tipografía ---
      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
          bodyMedium: GoogleFonts.poppins(textStyle: textTheme.bodyMedium),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
          bodyMedium: GoogleFonts.poppins(textStyle: textTheme.bodyMedium?.copyWith(color: Colors.white)),
        ),
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      // La pantalla de inicio ahora es el AppShell que controla la navegación inferior.
      home: const AppShell(), 
    );
  }
}

