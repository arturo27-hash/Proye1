import 'dart:math';
import 'package:flutter/material.dart';

// Utilidad: Juego de Pares y Nones.
class UtilityGameScreen extends StatefulWidget {
  const UtilityGameScreen({super.key});

  @override
  State<UtilityGameScreen> createState() => _UtilityGameScreenState();
}

class _UtilityGameScreenState extends State<UtilityGameScreen> {
  int _userScore = 0;
  int _cpuScore = 0;
  Set<String> _choice = {'Par'};
  int? _userNumber;

  void _play() {
    if (_userNumber == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Elige un número')));
      return;
    }

    final cpuNumber = Random().nextInt(6);
    final sum = _userNumber! + cpuNumber;
    final isSumEven = sum % 2 == 0;
    final userChoseEven = _choice.first == 'Par';

    String result;
    if ((isSumEven && userChoseEven) || (!isSumEven && !userChoseEven)) {
      result = '¡Ganaste! La suma fue $sum.';
      _userScore++;
    } else {
      result = 'Perdiste. La suma fue $sum.';
      _cpuScore++;
    }

    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Juego: Pares y Nones'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Marcador: Usuario $_userScore - CPU $_cpuScore', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Par', label: Text('Par')),
                ButtonSegment(value: 'Impar', label: Text('Impar')),
              ],
              selected: _choice,
              onSelectionChanged: (newSelection) => setState(() => _choice = newSelection),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              children: List.generate(6, (index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _userNumber == index ? Colors.teal : null,
                  ),
                  onPressed: () => setState(() => _userNumber = index),
                  child: Text('$index'),
                );
              }),
            ),
            const Spacer(),
            ElevatedButton(onPressed: _play, child: const Text('¡Jugar!')),
            OutlinedButton(
              onPressed: () => setState(() {
                _userScore = 0;
                _cpuScore = 0;
                _userNumber = null;
              }),
              child: const Text('Reiniciar Marcador'),
            ),
          ],
        ),
      ),
    );
  }
}