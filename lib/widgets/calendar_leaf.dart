import 'package:flutter/material.dart';

import 'date_format.dart';

class CalendarLeaf extends StatelessWidget {
  final DateTime date;
  final Color color;
  final double size;

  const CalendarLeaf({
    super.key,
    required this.date,
    required this.color,
    this.size = 76,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            color: color,
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Text(
              monthNames[date.month - 1].substring(0, 3),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: size * 0.18, fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            '${date.day}',
            style: TextStyle(color: color, fontSize: size * 0.44, fontWeight: FontWeight.w900, height: 1.2),
          ),
        ],
      ),
    );
  }
}
