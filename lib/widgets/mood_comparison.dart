import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/utils/insights_data.dart';
import 'package:dream_atlas/widgets/star_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MoodComparison extends StatelessWidget {
  final List<Dream> dreams;

  const MoodComparison({super.key, required this.dreams});

  @override
  Widget build(BuildContext context) {
    final moodCount = countMoods(dreams);
    final moodEntries = moodCount.entries.toList(); // e.g. ("happy", 3)

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mood Distribution', style: AppStyles.dreamTitle),
          const SizedBox(height: 16),

          if (moodEntries.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Text(
                'No logged moods',
                style: AppStyles.subtitle,
              ),
            )
          else
            Row(
              children: [
                // pie chart
                SizedBox(
                  height: 160,
                  width: 160,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2, // space between slices
                      centerSpaceRadius: 0, // no donut hole
                      sections: moodEntries.map((entry) {
                        final mood = entry.key;
                        final count = entry.value;

                        return PieChartSectionData(
                          value: count.toDouble(),
                          color: moodColor(mood),
                          title: count.toString(),
                          radius: 70,
                          titleStyle: AppStyles.labelBold,
                          
                        );
                      }).toList(),
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // legend
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: moodEntries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: moodColor(entry.key),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(entry.key, style: AppStyles.body),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}