// number of dreams logged this month
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:flutter/material.dart';

int dreamStreak(List<Dream> dreams) {
  if (dreams.isEmpty) return 0;

  // get the date of each dream
  final dreamDays = dreams.map((dream) {
    return DateTime(dream.date.year, dream.date.month, dream.date.day);
  }).toSet();

  final today = DateTime.now();
  var currentDay = DateTime(today.year, today.month, today.day);

  // streak continues from yesterday
  if (!dreamDays.contains(currentDay)) {
    currentDay = currentDay.subtract(const Duration(days: 1));
  }

  int streak = 0;
  while (dreamDays.contains(currentDay)) {
    streak++;
    currentDay = currentDay.subtract(const Duration(days: 1));
  }

  return streak;
}

int dreamsThisMonth(List<Dream> dreams) {
  final now = DateTime.now();
  return dreams.where((dream) {
    return dream.date.year == now.year && dream.date.month == now.month;
  }).length;
}

class HomeStatsRow extends StatelessWidget {
  final List<Dream> dreams;
  const HomeStatsRow({super.key, required this.dreams});

  @override
  Widget build(BuildContext context) {
    final streak = dreamStreak(dreams);
    final thisMonth = dreamsThisMonth(dreams);

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label: 'day \nstreak', 
            value: streak.toString(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label: 'dreams \nthis month',
            value: thisMonth.toString(),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 5),
          Text(value, style: AppStyles.titleLarge),
          const SizedBox(height: 10),
          Text(label, textAlign: TextAlign.center, style: AppStyles.body.copyWith(color: AppColors.darkText, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}