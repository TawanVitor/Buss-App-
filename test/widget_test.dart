// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:buss/main.dart';

void main() {
  testWidgets('App inicializa e mostra rota padrão', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BussApp(skipOnboarding: true));

    // Verifica se a rota padrão aparece na tela.
    expect(find.text('Casa → Campus'), findsOneWidget);
    expect(find.text('Minhas Rotas'), findsOneWidget);

    // Verifica se o botão de adicionar está presente.
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
