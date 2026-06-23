import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/keywords_bar_chart.dart';
import 'package:dream_atlas/widgets/mood_comparison.dart';
import 'package:dream_atlas/widgets/most_recurring_keyword.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InsightsScreen extends ConsumerWidget{
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dreams = ref.watch(dreamProvider);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header
              Text('Insights', style: AppStyles.titleMedium),
              const SizedBox(height: 4),
              Text(
                dreams.isEmpty
                  ? 'Write about some dreams to see your patterns'
                  : 'Patterns across your dream journal',
                style: AppStyles.subtitle
              ),
              const SizedBox(height: 24),

              // most recurring keyword
              MostRecurringKeyword(dreams: dreams),
              const SizedBox(height: 20),

              // keyword comparison bar chart
              KeywordsBarChart(dreams: dreams),
              const SizedBox(height: 20),

              // mood distribution pie chart
              MoodComparison(dreams: dreams),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}