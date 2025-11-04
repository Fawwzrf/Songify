
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:songify/main.dart';

void main() {
  testWidgets('Splash Screen Smoke Test', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    await tester.pump();

    expect(find.text('MyMusic Player'), findsOneWidget);
    expect(find.byIcon(Icons.music_note), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
