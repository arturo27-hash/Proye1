import 'package:flutter/material.dart';
import '../demos/demo_1.dart';
import '../demos/demo_2.dart';
import '../demos/demo_3.dart';
import '../demos/demo_4.dart';
import '../demos/demo_5.dart';
import '../utilities/utility_notes.dart';
import '../utilities/utility_bmi.dart';
import '../utilities/utility_gallery.dart';
import '../utilities/utility_game.dart';


// Nuevo diseño para la pantalla principal con una cuadrícula.
class HubPage extends StatelessWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Principal'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        childAspectRatio: 1.2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _HubTile(
            title: 'Demo 1: Saludos',
            icon: Icons.tag_faces,
            onTap: () => _navigateTo(context, const Demo1Screen()),
          ),
          _HubTile(
            title: 'Demo 2: Botones',
            icon: Icons.touch_app,
            onTap: () => _navigateTo(context, const Demo2Screen()),
          ),
          _HubTile(
            title: 'IMC',
            icon: Icons.monitor_weight,
             onTap: () => _navigateTo(context, const UtilityBmiScreen()),
          ),
          _HubTile(
            title: 'Galería',
            icon: Icons.photo_library,
             onTap: () => _navigateTo(context, const UtilityGalleryScreen()),
          ),
          _HubTile(
            title: 'Pares/Nones',
            icon: Icons.casino,
            onTap: () => _navigateTo(context, const UtilityGameScreen()),
          ),
          _HubTile(
            title: 'Notas',
            icon: Icons.note_add,
            onTap: () => _navigateTo(context, const UtilityNotesScreen()),
          ),
          _HubTile(
            title: 'Registro',
            icon: Icons.person_add,
            onTap: () => _navigateTo(context, const Demo3ScreenForm()),
          ),
           _HubTile(
            title: 'Juego RPS',
            icon: Icons.sports_esports,
            onTap: () => _navigateTo(context, const Demo5ScreenRPS()),
          ),
        ],
      ),
    );
  }
  
  // Helper para navegar a una pantalla genérica.
  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }
}

class _HubTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _HubTile({required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
      ),
    );
  }
}
