import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/app_colors.dart';
import '../widgets/calendar_leaf.dart';
import '../widgets/date_format.dart';
import '../widgets/info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String _timeDifference() {
    final difference = exam.dateTime.difference(DateTime.now()).abs();
    return '${difference.inDays} дена, ${difference.inHours % 24} часа';
  }

  @override
  Widget build(BuildContext context) {
    final color = exam.isPast ? AppColors.past : AppColors.upcoming;

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CalendarLeaf(date: exam.dateTime, color: color, size: 150),
            const SizedBox(height: 20),
            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.ink),
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    InfoRow(icon: Icons.calendar_today, text: 'Датум: ${formatDate(exam.dateTime)}', color: color),
                    InfoRow(icon: Icons.access_time, text: 'Време: ${formatTime(exam.dateTime)}', color: color),
                    InfoRow(icon: Icons.meeting_room, text: 'Простории: ${exam.rooms.join(', ')}', color: color),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  const Icon(Icons.hourglass_bottom, color: Colors.white, size: 32),
                  const SizedBox(height: 8),
                  Text(
                    exam.isPast ? 'Испитот помина пред' : 'До испитот преостануваат',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _timeDifference(),
                    style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
