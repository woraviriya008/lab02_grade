import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_grade/grade.dart';
import 'package:lab02_grade/main.dart';

void main() {
  Future<void> setSize(WidgetTester tester, Size size) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  for (final score in [85.0, 80.0, 79.9, 49.9]) {
    testWidgets('Nok score $score displays expected grade', (tester) async {
      await setSize(tester, const Size(412, 844));
      await tester.pumpWidget(
        MaterialApp(
          home: GradePage(
            items: [
              Student(name: 'Nok Example', nickname: 'Nok', score: score),
              ...students.skip(1),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(CircleAvatar).first,
          matching: find.text(gradeFor(score)),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Nok 101 raises RangeError during page build', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: GradePage(
          items: [
            Student(name: 'Nok', score: 101),
            ...students,
          ],
        ),
      ),
    );
    expect(tester.takeException(), isA<RangeError>());
  });

  for (final size in [const Size(412, 844), const Size(844, 412)]) {
    testWidgets('layout $size without overflow', (tester) async {
      await setSize(tester, size);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.text('Lab L2 · 67118687'), findsOneWidget);
      expect(find.text('Average: 71.3 · B'), findsOneWidget);
      expect(find.byType(ResultCard), findsNWidgets(3));
      final cards = find.byType(ResultCard);
      final first = tester.getTopLeft(cards.at(0));
      final second = tester.getTopLeft(cards.at(1));
      final third = tester.getTopLeft(cards.at(2));
      if (size.width > 632) {
        expect(first.dy, second.dy);
        expect(second.dy, third.dy);
        expect(first.dx, lessThan(second.dx));
        final paragraph = tester.renderObject<RenderParagraph>(
          find.text(students.last.displayName),
        );
        final painter = TextPainter(
          text: paragraph.text,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: paragraph.size.width);
        expect(painter.computeLineMetrics().length, greaterThan(1));
        painter.dispose();
      } else {
        expect(first.dx, second.dx);
        expect(first.dy, lessThan(second.dy));
        expect(second.dy, lessThan(third.dy));
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('removing name Expanded reproduces overflow', (tester) async {
    await setSize(tester, const Size(280, 200));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(child: Text('F')),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(students.last.displayName),
                      const Text('Score: 49.9'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final error = tester.takeException();
    expect(error, isA<FlutterError>());
    expect(error.toString(), contains('overflowed'));
    File('../overflow_actual.txt').writeAsStringSync(error.toString());
  });
}
