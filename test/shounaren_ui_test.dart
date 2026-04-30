import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shounaren_ui/shounaren_ui.dart';

void main() {
  testWidgets('exports reusable button components', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppLargeButton(
            label: 'Add',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Add'));
    expect(tapped, isTrue);
  });
}
