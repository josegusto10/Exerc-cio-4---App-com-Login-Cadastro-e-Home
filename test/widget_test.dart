import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_login_cadastro_home/main.dart';

void main() {
  testWidgets('Tela de login mostra mensagens de validação', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Entrar'));
    await tester.pump();
    expect(find.text('Digite seu email'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'teste');
    await tester.tap(find.text('Entrar'));
    await tester.pump();
    expect(find.text('Digite um email válido'), findsOneWidget);
  });
}
