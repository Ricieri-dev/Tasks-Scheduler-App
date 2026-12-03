import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:task_schedule/main.dart';

void main() {
  testWidgets('Tela inicial mostra os cards e o botão de adicionar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Task Scheduler'), findsOneWidget);
    expect(find.text('Tasks of the day'), findsOneWidget);
    expect(find.text('Concluded Tasks'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
