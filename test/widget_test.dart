import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo3/main.dart'; // Adjust the import to your actual main file location

void main() {
  testWidgets('MyApp has a title and a button', (WidgetTester tester) async {
    // Build the app and trigger a frame
    await tester.pumpWidget(MyApp());

    // Verify if the app has a title
    expect(find.text('Home Page'), findsOneWidget);

    // Verify if the search button is present
    expect(find.byIcon(Icons.search), findsOneWidget);
  });
}
