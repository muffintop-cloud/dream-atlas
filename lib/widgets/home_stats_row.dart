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
            icon: Icons.local_fire_department, 
            label: 'day streak', 
            value: streak.toString(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            icon: Icons.calendar_month,
            label: 'dreams this month',
            value: thisMonth.toString(),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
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
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 10),
          Text(value, style: AppStyles.labelBold),
          const SizedBox(height: 2),
          Text(label, style: AppStyles.small)
        ],
      ),
    );
  }
}