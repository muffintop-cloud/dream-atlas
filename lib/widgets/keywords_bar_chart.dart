import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/utils/insights_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

const int maxKeywordsShown = 5;

class KeywordsBarChart extends StatelessWidget {
  final List<Dream> dreams;

  const KeywordsBarChart({super.key, required this.dreams});

  @override
  Widget build(BuildContext context) {
    final allKeywords = sortedKeywordCounts(dreams);
    final topKeywords = allKeywords.take(maxKeywordsShown).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Keyword Comparison', style: AppStyles.labelBold),
          const SizedBox(height: 16),

          if (topKeywords.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Text('No keywords to compare', style: AppStyles.subtitle),
            )
          else
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  maxY:
                      _highestCount(topKeywords) +
                      1, // leaves a little space above the tallest bar
                  borderData: FlBorderData(show: false), // default border off
                  gridData: FlGridData(show: false), // grid lines off

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= topKeywords.length) {
                            return const SizedBox.shrink();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              topKeywords[index].keyword,
                              style: AppStyles.small,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // bar data, one group per keyword
                  barGroups: topKeywords.asMap().entries.map((entry) {
                    final index = entry.key;
                    final keyword = entry.value;

                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: keyword.count.toDouble(),
                          color: AppColors.secondary,
                          width: 22,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
        ],
      ),
    );
  }

  double _highestCount(List<KeywordCount> keywords) {
    double highest = 0;
    for (final keyword in keywords) {
      if (keyword.count.toDouble() > highest) {
        highest = keyword.count.toDouble();
      }
    }
    return highest;
  }
}
