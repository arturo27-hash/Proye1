import 'package:flutter/material.dart';
import '../models/user_profile_model.dart';
import '../services/in_memory_data_service.dart';

// Demo 3: Formulario de registro de usuario.
class Demo3ScreenForm extends StatefulWidget {
  const Demo3ScreenForm({super.key});

  @override
  State<Demo3ScreenForm> createState() => _Demo3ScreenFormState();
}

class _Demo3ScreenFormState extends State<Demo3ScreenForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newUser = UserProfile(
        name: _nameController.text,
        lastName: _lastNameController.text,
        password: _passwordController.text,
      );
      InMemoryDataService.profiles.add(newUser);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario registrado con éxito!')),
      );
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 3: Formulario de Registro'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nombre', border: OutlineInputBorder()),
              validator: (value) => value!.isEmpty ? 'Por favor, ingrese un nombre' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lastNameController,
              decoration: const InputDecoration(labelText: 'Apellido', border: OutlineInputBorder()),
              validator: (value) => value!.isEmpty ? 'Por favor, ingrese un apellido' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(_isPasswordVisible ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                ),
              ),
              validator: (value) => value!.length < 6 ? 'La contraseña debe tener al menos 6 caracteres' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: !_isPasswordVisible,
              decoration: const InputDecoration(labelText: 'Confirmar Contraseña', border: OutlineInputBorder()),
              validator: (value) => value != _passwordController.text ? 'Las contraseñas no coinciden' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Registrar'),
            ),
          ],
        ),
      ),
    );
  }
}