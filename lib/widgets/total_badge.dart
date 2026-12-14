import 'package:flutter/material.dart';

import 'app_colors.dart';

class TotalBadge extends StatelessWidget {
  final int count;

  const TotalBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.ink,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.school, color: Colors.white),
              const SizedBox(width: 10),
              const Text('Вкупно испити', style: TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(width: 10),
              Badge(
                label: Text('$count'),
                largeSize: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                backgroundColor: AppColors.upcoming,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
