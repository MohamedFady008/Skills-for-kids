import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:client_app/componants/custom_button.dart';

void main() {
  testWidgets('CustomButton renders text and handles tap', (
    WidgetTester tester,
  ) async {
    bool wasPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            onPressed: () {
              wasPressed = true;
            },
            text: 'Logout',
            icon: Icons.exit_to_app_rounded,
          ),
        ),
      ),
    );

    expect(find.text('Logout'), findsOneWidget);
    expect(find.byIcon(Icons.exit_to_app_rounded), findsOneWidget);

    await tester.tap(find.byType(TextButton));
    await tester.pump();

    expect(wasPressed, isTrue);
  });
}
