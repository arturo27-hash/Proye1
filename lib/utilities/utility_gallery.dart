import 'package:flutter/material.dart';

// Utilidad: Galería de imágenes local.
class UtilityGalleryScreen extends StatelessWidget {
  const UtilityGalleryScreen({super.key});

  final List<String> _imagePaths = const [
    'assets/images/image1.jpg',
    'assets/images/image2.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galería Local'),
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        itemCount: _imagePaths.length,
        itemBuilder: (context, index) {
          final imagePath = _imagePaths[index];
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Imagen ${index + 1}'),
                  content: Image.asset(imagePath),
                  actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cerrar'))],
                ),
              );
            },
            child: Card(
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
