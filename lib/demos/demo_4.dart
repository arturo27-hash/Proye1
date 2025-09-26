import 'package:flutter/material.dart';
import '../services/in_memory_data_service.dart';

// Demo 4: Muestra la lista de usuarios registrados.
class Demo4ScreenList extends StatelessWidget {
  const Demo4ScreenList({super.key});

  @override
  Widget build(BuildContext context) {
    final profiles = InMemoryDataService.profiles;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 4: Lista de Registros'),
      ),
      body: profiles.isEmpty
          ? const Center(child: Text('No hay usuarios registrados.'))
          : ListView.builder(
              itemCount: profiles.length,
              itemBuilder: (context, index) {
                final profile = profiles[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(profile.name[0])),
                  title: Text('${profile.name} ${profile.lastName}'),
                  subtitle: const Text('Usuario Registrado'),
                );
              },
            ),
    );
  }
}
