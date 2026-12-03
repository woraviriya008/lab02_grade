String gradeFor(double score) {
  if (!score.isFinite || score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  return 'F';
}

class Student {
  final String name;
  final String? nickname;
  final double score;

  const Student({required this.name, this.nickname, required this.score});

  String get displayName => nickname ?? name;
  String get grade => gradeFor(score);
}

double average(List<Student> students) {
  if (students.isEmpty) return 0;
  var total = 0.0;
  for (final student in students) {
    total += student.score;
  }
  return total / students.length;
}
