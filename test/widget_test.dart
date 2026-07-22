import 'package:flutter_test/flutter_test.dart';
import 'package:APN1_flutter/main.dart';

void main() {
  testWidgets('Home page loads', (WidgetTester tester) async {
    await tester.pumpWidget(const DemoFlutterApp());

    expect(find.text('Bienvenue !'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
  });
}
