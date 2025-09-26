import 'package:flutter/material.dart';

// Utilidad: Notas rápidas.
class UtilityNotesScreen extends StatefulWidget {
  const UtilityNotesScreen({super.key});

  @override
  State<UtilityNotesScreen> createState() => _UtilityNotesScreenState();
}

class _UtilityNotesScreenState extends State<UtilityNotesScreen> {
  final List<String> _notes = [];
  final _noteController = TextEditingController();

  void _addNote() {
    if (_noteController.text.isNotEmpty) {
      setState(() {
        _notes.add(_noteController.text);
        _noteController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nota agregada')));
    }
  }

  void _clearNotes() {
    setState(() => _notes.clear());
     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Todas las notas borradas')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apuntes Rápidos'),
        actions: [IconButton(onPressed: _clearNotes, icon: const Icon(Icons.delete_sweep_outlined))],
      ),
      body: Column(
        children: [
          Expanded(
            child: _notes.isEmpty
                ? const Center(child: Text('No hay notas.'))
                : ListView.builder(
                    itemCount: _notes.length,
                    itemBuilder: (context, index) => ListTile(title: Text(_notes[index])),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(hintText: 'Escribe una nota...', border: OutlineInputBorder()),
                  ),
                ),
                IconButton(onPressed: _addNote, icon: const Icon(Icons.add_circle)),
              ],
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}