import 'dart:math';
import 'package:flutter/material.dart';

// Demo 5: Juego de Piedra, Papel o Tijera.
class Demo5ScreenRPS extends StatefulWidget {
  const Demo5ScreenRPS({super.key});

  @override
  State<Demo5ScreenRPS> createState() => _Demo5ScreenRPSState();
}

class _Demo5ScreenRPSState extends State<Demo5ScreenRPS> {
  int puntuacionJugador = 0;
  int puntuacionCPU = 0;
  String _resultado = '¡Elige una opción para comenzar!';
  final List<String> _opciones = ['piedra', 'papel', 'tijera'];

  void _jugar(String eleccionJugador) {
    String eleccionCPU = _opciones[Random().nextInt(3)];
    String resultadoFinal = '';

    if (eleccionJugador == eleccionCPU) {
      resultadoFinal = '¡Empate! Ambos eligieron $eleccionJugador.';
    } else if ((eleccionJugador == 'piedra' && eleccionCPU == 'tijera') ||
        (eleccionJugador == 'papel' && eleccionCPU == 'piedra') ||
        (eleccionJugador == 'tijera' && eleccionCPU == 'papel')) {
      resultadoFinal = '¡Ganaste! $eleccionJugador vence a $eleccionCPU.';
      puntuacionJugador++;
    } else {
      resultadoFinal = '¡Perdiste! $eleccionCPU vence a $eleccionJugador.';
      puntuacionCPU++;
    }

    setState(() {
      _resultado = resultadoFinal;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 5: Piedra, Papel, Tijera'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Jugador: $puntuacionJugador', style: Theme.of(context).textTheme.titleLarge),
                Text('CPU: $puntuacionCPU', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            Text(_resultado, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: const Icon(Icons.api), iconSize: 48, onPressed: () => _jugar('piedra')),
                IconButton(icon: const Icon(Icons.article_outlined), iconSize: 48, onPressed: () => _jugar('papel')),
                IconButton(icon: const Icon(Icons.content_cut), iconSize: 48, onPressed: () => _jugar('tijera')),
              ],
            )
          ],
        ),
      ),
    );
  }
}