import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_grade/grade.dart';

void main() {
  group('gradeFor boundaries', () {
    final cases = <double, String>{
      0: 'F',
      49.9: 'F',
      50: 'D',
      54.9: 'D',
      55: 'D+',
      59.9: 'D+',
      60: 'C',
      64.9: 'C',
      65: 'C+',
      69.9: 'C+',
      70: 'B',
      74.9: 'B',
      75: 'B+',
      79.9: 'B+',
      80: 'A',
      85: 'A',
      100: 'A',
    };
    for (final entry in cases.entries) {
      test('${entry.key} -> ${entry.value}', () {
        expect(gradeFor(entry.key), entry.value);
      });
    }
    for (final score in [-0.1, 101.0, double.nan, double.infinity]) {
      test('reject invalid score $score', () {
        expect(() => gradeFor(score), throwsRangeError);
      });
    }
  });
  test('Student displayName and grade', () {
    const nok = Student(name: 'Nok Example', nickname: 'Nok', score: 85);
    const unnamed = Student(name: 'Full Name', score: 49.9);
    expect(nok.displayName, 'Nok');
    expect(nok.grade, 'A');
    expect(unnamed.nickname, isNull);
    expect(unnamed.displayName, 'Full Name');
    expect(unnamed.grade, 'F');
  });
  test('average empty list', () => expect(average([]), 0));
  test('average three scores', () {
    const items = [
      Student(name: 'A', score: 85),
      Student(name: 'B', score: 79),
      Student(name: 'C', score: 49.9),
    ];
    expect(average(items), closeTo(71.3, 0.000001));
    expect(gradeFor(average(items)), 'B');
  });
}
