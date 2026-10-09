import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:medical_history_app/main.dart';
import 'package:medical_history_app/providers/medical_provider.dart';

void main() {
  testWidgets('Medical History App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => MedicalProvider()),
        ],
        child: const MedicalHistoryApp(),
      ),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.pumpAndSettle();
  });
}
