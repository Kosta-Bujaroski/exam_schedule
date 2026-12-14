import 'package:flutter/material.dart';

import '../models/exam.dart';
import 'app_colors.dart';
import 'calendar_leaf.dart';
import 'date_format.dart';
import 'info_row.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = exam.isPast ? AppColors.past : AppColors.upcoming;

    return Card(
      color: exam.isPast ? AppColors.pastPaper : Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CalendarLeaf(date: exam.dateTime, color: color),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subjectName,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.ink),
                    ),
                    InfoRow(icon: Icons.calendar_today, text: formatDate(exam.dateTime), color: color),
                    InfoRow(icon: Icons.access_time, text: formatTime(exam.dateTime), color: color),
                    InfoRow(icon: Icons.meeting_room, text: exam.rooms.join(', '), color: color),
                    if (exam.isPast)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Transform.rotate(angle: -0.12, child: const _PastStamp()),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PastStamp extends StatelessWidget {
  const _PastStamp();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.past, width: 2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'ПОМИНАТ',
        style: TextStyle(color: AppColors.past, fontWeight: FontWeight.w900, letterSpacing: 2),
      ),
    );
  }
}
