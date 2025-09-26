import 'package:flutter/material.dart';
import '../utilities/utility_notes.dart';
import '../utilities/utility_bmi.dart';
import '../utilities/utility_gallery.dart';
import '../utilities/utility_game.dart';

// Página que lista todas las Utilidades (antes Kit Offline).
class UtilitiesIndexPage extends StatelessWidget {
  const UtilitiesIndexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Caja de Utilidades'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
           _UtilityListTile(
            title: 'Apuntes Rápidos',
            subtitle: 'Un bloc de notas sencillo y en memoria.',
            icon: Icons.note_alt_outlined,
            onTap: () => _navigateTo(context, const UtilityNotesScreen()),
          ),
          _UtilityListTile(
            title: 'Calculadora de IMC',
            subtitle: 'Calcula tu Índice de Masa Corporal.',
            icon: Icons.monitor_weight_outlined,
            onTap: () => _navigateTo(context, const UtilityBmiScreen()),
          ),
          _UtilityListTile(
            title: 'Galería de Imágenes Local',
            subtitle: 'Visor de imágenes guardadas en la app.',
            icon: Icons.photo_library_outlined,
            onTap: () => _navigateTo(context, const UtilityGalleryScreen()),
          ),
          _UtilityListTile(
            title: 'Juego: Pares y Nones',
            subtitle: 'Juega contra la CPU para ver quién gana.',
            icon: Icons.casino_outlined,
            onTap: () => _navigateTo(context, const UtilityGameScreen()),
          ),
        ],
      ),
    );
  }
  
  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }
}


class _UtilityListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _UtilityListTile({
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