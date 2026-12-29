import "package:flutter_test/flutter_test.dart";

import "package:busbuddy/main.dart";

void main() {
  testWidgets("Home shows BusBuddy actions", (WidgetTester tester) async {
    await tester.pumpWidget(const BusBuddyApp());
    expect(find.text("BusBuddy"), findsOneWidget);
    expect(find.text("Find My Bus"), findsOneWidget);
    expect(find.text("Start My Trip"), findsOneWidget);
    expect(find.text("Emergency Help"), findsOneWidget);
  });
}
