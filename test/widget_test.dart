// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:security_yura_app/app.dart';

void main() {
  testWidgets('Muestra login y permite entrar al panel principal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SecurityYuraApp());

    expect(find.text('Secure SAFE'), findsOneWidget);
    expect(find.text('Ingresar al panel'), findsOneWidget);

    await tester.tap(find.text('Ingresar al panel'));
    await tester.pumpAndSettle();

    expect(find.text('Inicio'), findsWidgets);
  });
}
