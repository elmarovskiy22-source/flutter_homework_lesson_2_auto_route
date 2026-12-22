import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_figma_1/main.dart';

void main() {
  testWidgets('открывает заметку и переключает закрепление', (tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pumpAndSettle();

    expect(find.text('Мои заметки'), findsOneWidget);
    await tester.tap(find.text('Идеи для проекта'));
    await tester.pumpAndSettle();

    expect(find.text('Заметка'), findsOneWidget);
    expect(find.text('Закрепить'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin_outlined), findsOneWidget);

    await tester.tap(find.text('Закрепить'));
    await tester.pumpAndSettle();
    expect(find.text('Закреплено'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin), findsOneWidget);

    await tester.tap(find.text('Закреплено'));
    await tester.pumpAndSettle();
    expect(find.text('Закрепить'), findsOneWidget);
  });
}
