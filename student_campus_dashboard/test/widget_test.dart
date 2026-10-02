import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:student_campus_dashboard/main.dart';

void main() {
  testWidgets(
    'Student Campus Dashboard loads correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // AppBar
      expect(
        find.text('Campus Dashboard'),
        findsOneWidget,
      );

      // Welcome section
      expect(
        find.text('Welcome back, Fatimah!'),
        findsOneWidget,
      );

      // Student Digital ID
      expect(
        find.text('Student Digital ID'),
        findsOneWidget,
      );

      expect(
        find.text('STUDENT ID CARD'),
        findsOneWidget,
      );

      // Student Name
      expect(
        find.text('Fatimah Zahra'),
        findsOneWidget,
      );

      // Search Icon
      expect(
        find.byIcon(Icons.search_rounded),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Drawer opens and displays navigation options',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Open Drawer
      final scaffoldState = tester.state<ScaffoldState>(
        find.byType(Scaffold),
      );

      scaffoldState.openDrawer();

      await tester.pumpAndSettle();

      // Drawer Items
      expect(
        find.text('Profile'),
        findsOneWidget,
      );

      expect(
        find.text('Digital ID'),
        findsOneWidget,
      );

      expect(
        find.text('My Courses'),
        findsOneWidget,
      );

      expect(
        find.text('Quick Notes'),
        findsOneWidget,
      );

      expect(
        find.text('Settings'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Search opens successfully',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Tap Search Icon
      await tester.tap(
        find.byIcon(Icons.search_rounded),
      );

      await tester.pumpAndSettle();

      // Search Field
      expect(
        find.text('Search your courses...'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Course search returns Operating Systems',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Open Search
      await tester.tap(
        find.byIcon(Icons.search_rounded),
      );

      await tester.pumpAndSettle();

      // Enter Course Name
      await tester.enterText(
        find.byType(TextField),
        'Operating',
      );

      await tester.pumpAndSettle();

      // Matching Course
      expect(
        find.text('Operating Systems'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Courses section contains ListView and ListTile',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Scroll dashboard down
      await tester.scrollUntilVisible(
        find.text('Enrolled Courses'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      expect(
        find.text('Enrolled Courses'),
        findsOneWidget,
      );

      expect(
        find.byType(ListView),
        findsWidgets,
      );

      expect(
        find.byType(ListTile),
        findsWidgets,
      );
    },
  );

  testWidgets(
    'Quick Notes contains TextField and Submit button',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Scroll to Quick Notes
      await tester.scrollUntilVisible(
        find.text('Quick Notes'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      expect(
        find.text('Quick Notes'),
        findsOneWidget,
      );

      expect(
        find.byType(TextField),
        findsOneWidget,
      );

      expect(
        find.text('Submit Note'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Empty note shows validation message',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const StudentApp(),
      );

      // Scroll to Submit Note
      await tester.scrollUntilVisible(
        find.text('Submit Note'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      // Tap without entering note
      await tester.tap(
        find.text('Submit Note'),
      );

      await tester.pump();

      expect(
        find.text('Please enter a note first.'),
        findsOneWidget,
      );
    },
  );
}