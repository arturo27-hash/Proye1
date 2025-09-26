import 'package:flutter/material.dart';

// Demo 2: Permite añadir y limpiar saludos de forma interactiva.
class Demo2Screen extends StatefulWidget {
  const Demo2Screen({super.key});

  @override
  State<Demo2Screen> createState() => _Demo2ScreenState();
}

class _Demo2ScreenState extends State<Demo2Screen> {
  final List<String> _messages = [];

  void _addOne() {
    if (_messages.length < 10) {
      setState(() {
        _messages.add('Hola Mundo #${_messages.length + 1}');
      });
    }
  }

  void _addTen() {
    setState(() {
      _messages.clear();
      for (int i = 0; i < 10; i++) {
        _messages.add('Hola Mundo #${i + 1}');
      }
    });
  }

  void _clearAll() {
    setState(() {
      _messages.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 2: Saludos Interactivos'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_messages[index]),
                );
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 8.0,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _addOne,
                  icon: const Icon(Icons.add),
                  label: const Text('Añadir 1'),
                ),
                ElevatedButton.icon(
                  onPressed: _addTen,
                  icon: const Icon(Icons.all_inclusive),
                  label: const Text('Añadir 10'),
                ),
                OutlinedButton.icon(
                  onPressed: _clearAll,
                  icon: const Icon(Icons.clear_all),
                  label: const Text('Limpiar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}