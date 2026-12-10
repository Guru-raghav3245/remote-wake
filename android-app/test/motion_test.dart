import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_wake_app/theme.dart';

void main() {
  testWidgets('Rise ends fully visible and in place', (t) async {
    await t.pumpWidget(const MaterialApp(home: Column(children: [Rise(0, child: Text('a')), Rise(3, child: Text('b'))])));
    await t.pumpAndSettle();
    for (final f in t.widgetList<FadeTransition>(find.descendant(of: find.byType(Rise), matching: find.byType(FadeTransition)))) {
      expect(f.opacity.value, 1);
    }
    expect(spring.transform(0), 0);
    expect(spring.transform(1), 1);
  });
}
