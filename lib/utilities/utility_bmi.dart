import 'package:flutter/material.dart';

// Utilidad: Calculadora de IMC.
class UtilityBmiScreen extends StatefulWidget {
  const UtilityBmiScreen({super.key});

  @override
  State<UtilityBmiScreen> createState() => _UtilityBmiScreenState();
}

class _UtilityBmiScreenState extends State<UtilityBmiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  void _calculateBmi() {
    if (_formKey.currentState!.validate()) {
      final height = double.parse(_heightController.text);
      final weight = double.parse(_weightController.text);
      final bmi = weight / (height * height);
      String category = '';
      if (bmi < 18.5) {
        category = 'Bajo peso';
      } else if (bmi < 25) {
        category = 'Normal';
      } else if (bmi < 30) {
        category = 'Sobrepeso';
      } else {
        category = 'Obesidad';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tu IMC es ${bmi.toStringAsFixed(2)} ($category)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _heightController,
              decoration: const InputDecoration(labelText: 'Estatura (m)', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campo requerido';
                if (double.tryParse(value) == null) return 'Valor numérico inválido';
                if (double.parse(value) <= 0) return 'El valor debe ser positivo';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _weightController,
              decoration: const InputDecoration(labelText: 'Peso (kg)', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
              validator: (value) {
                 if (value == null || value.isEmpty) return 'Campo requerido';
                if (double.tryParse(value) == null) return 'Valor numérico inválido';
                if (double.parse(value) <= 0) return 'El valor debe ser positivo';
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculateBmi,
              child: const Text('Calcular'),
            ),
             OutlinedButton(
              onPressed: () => _formKey.currentState!.reset(),
              child: const Text('Limpiar'),
            )
          ],
        ),
      ),
    );
  }
}
