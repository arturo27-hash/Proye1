import 'package:flutter/material.dart';
import '../demos/demo_1.dart';
import '../demos/demo_2.dart';
import '../demos/demo_3.dart';
import '../demos/demo_4.dart';
import '../demos/demo_5.dart';

// Página que lista todas las Demos (antes Prácticas).
class DemosIndexPage extends StatelessWidget {
  const DemosIndexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Índice de Demos'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
          _DemoListTile(
            title: 'Demo 1: Hola Mundo x10',
            subtitle: 'Un contador simple que imprime un texto.',
            icon: Icons.looks_one_outlined,
            onTap: () => _navigateTo(context, const Demo1Screen()),
          ),
          _DemoListTile(
            title: 'Demo 2: Hola Mundo con Botones',
            subtitle: 'Añade y limpia mensajes dinámicamente.',
            icon: Icons.looks_two_outlined,
            onTap: () => _navigateTo(context, const Demo2Screen()),
          ),
          _DemoListTile(
            title: 'Demo 3: Formulario de Registro',
            subtitle: 'Captura de datos de usuario con validación.',
            icon: Icons.looks_3_outlined,
            onTap: () => _navigateTo(context, const Demo3ScreenForm()),
          ),
          _DemoListTile(
            title: 'Demo 4: Lista de Registros',
            subtitle: 'Muestra los datos enviados desde el formulario.',
            icon: Icons.looks_4_outlined,
            onTap: () => _navigateTo(context, const Demo4ScreenList()),
          ),
          _DemoListTile(
            title: 'Demo 5: Piedra, Papel o Tijera',
            subtitle: 'Juego clásico contra la CPU.',
            icon: Icons.looks_5_outlined,
            onTap: () => _navigateTo(context, const Demo5ScreenRPS()),
          ),
        ],
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }
}

class _DemoListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _DemoListTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}