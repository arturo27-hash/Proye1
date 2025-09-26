import 'package:flutter/material.dart';

// Demo 1: Muestra una lista de 10 saludos.
class Demo1Screen extends StatelessWidget {
  const Demo1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 1: Saludos al Mundo'),
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text('${index + 1}'),
            title: const Text('Hola Mundo'),
          );
        },
      ),
    );
  }
}
