// Keep the course's SDK-only Material import (also works on older Flutter).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'grade.dart';

const students = <Student>[
  Student(name: 'Nok Example', nickname: 'Nok', score: 85),
  Student(name: 'Chai Example', nickname: 'Chai', score: 79),
  Student(
    name: 'Student With A Very Long Full Name For Layout Testing',
    score: 49.9,
  ),
];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab L2 - 67118687',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const GradePage(),
    );
  }
}

class GradePage extends StatelessWidget {
  const GradePage({super.key, this.items = students});

  final List<Student> items;
  static const double breakpoint = 600;

  @override
  Widget build(BuildContext context) {
    final avg = average(items);
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L2 · 67118687')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final cards = [
                      for (final student in items) ResultCard(student: student),
                    ];
                    if (box.maxWidth > breakpoint) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final card in cards) Expanded(child: card),
                        ],
                      );
                    }
                    return SingleChildScrollView(
                      child: Column(children: cards),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(child: Text(student.grade)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(student.displayName),
                  const SizedBox(height: 4),
                  Text('Score: ${student.score.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
