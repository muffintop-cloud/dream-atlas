import 'package:flutter/material.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/utils/insights_data.dart';

class MostRecurringKeyword extends StatelessWidget {
  final List<Dream> dreams;
  const MostRecurringKeyword({super.key, required this.dreams});

  @override
  Widget build(BuildContext context) {
    final topMotif = mostRepeated(dreams);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.repeat, color: AppColors.nightSky, size: 20),
              const SizedBox(width: 8),
              Text('Most recurring keyword', style: AppStyles.labelBold),
            ],
          ),
          const SizedBox(height: 12),

          if (topMotif == null)
            Text(
              'Write about a few dreams you have had to see your most recurring motif',
              style: AppStyles.subtitle
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(topMotif.keyword, style: AppStyles.titleMedium),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    topMotif.count == 1
                      ? 'appeared 1 time'
                      : 'appeared ${topMotif.count} times',
                    style: AppStyles.subtitle
                  ),
                ),
              ]
            ),
        ],
      ),
    );
  }
}