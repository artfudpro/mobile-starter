import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skill_showcase/main.dart';

void main() {
  testWidgets('shows title, search, counter and skills',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SkillShowcaseApp());
    expect(find.text('Skill Showcase'), findsWidgets);
    expect(find.text('Search skills'), findsOneWidget);
    expect(find.text('Counter: 0'), findsOneWidget);
    expect(find.text('React'), findsOneWidget);
    expect(find.text('Flutter'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'rust');
    await tester.pump();
    expect(find.text('Rust'), findsOneWidget);
    expect(find.text('React'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('Counter: 1'), findsOneWidget);
  });
}
