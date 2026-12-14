import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../models/exam_data.dart';
import '../widgets/exam_card.dart';
import '../widgets/total_badge.dart';
import 'exam_detail_screen.dart';

const String indexNumber = '231043';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [...examData]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Распоред за испити - $indexNumber'),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return ExamCard(
            exam: exam,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
            ),
          );
        },
      ),
      bottomNavigationBar: TotalBadge(count: exams.length),
    );
  }
}
