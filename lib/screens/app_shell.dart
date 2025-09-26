import 'package:flutter/material.dart';
import '../pages/hub_page.dart';
import '../pages/demos_index_page.dart';
import '../pages/utilities_index_page.dart';
import '../pages/settings_page.dart';

// Este widget gestiona la barra de navegación inferior y muestra la página seleccionada.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  // Lista de las páginas principales que se mostrarán.
  static const List<Widget> _pages = <Widget>[
    HubPage(),
    DemosIndexPage(),
    UtilitiesIndexPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.science_outlined),
            label: 'Demos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.construction_outlined),
            label: 'Utilidades',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Ajustes',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        showUnselectedLabels: true,
      ),
    );
  }
}
