// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

// Se corrige el nombre del paquete para que coincida con tu pubspec.yaml
import 'package:portfolio_pro/main.dart'; 

void main() {
  testWidgets('Smoke test for Portfolio Pro', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Se cambia MyApp() por el nombre correcto de la clase principal de tu app.
    await tester.pumpWidget(const PortfolioProApp());

    // Nota: El resto de esta prueba fallará porque busca elementos
    // de la app de contador por defecto. Puedes borrar o modificar estas
    // líneas para adaptarlas a tu nueva aplicación.
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('1'), findsNothing);
  });
}