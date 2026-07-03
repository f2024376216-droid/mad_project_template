import 'package:flutter_test/flutter_test.dart';

import 'package:mad_project_template/main.dart';

void main() {
  testWidgets('Starter app renders placeholder text', (WidgetTester tester) async {
    await tester.pumpWidget(const SemesterProjectApp());

    expect(find.text('Semester Project Starter'), findsOneWidget);
  });
}
