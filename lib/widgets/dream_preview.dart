import 'package:flutter/material.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/screens/dream_details_screen.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/star_widget.dart';

void showDreamPreview(
  BuildContext context, {
  required Dream dream,
  required int index,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // title
              Text(dream.title, style: AppStyles.titleMedium),
              const SizedBox(height: 6),

              // mood
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: moodColor(dream.mood),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(dream.mood, style: AppStyles.subtitle),
                ],
              ),
              const SizedBox(height: 16),

              // keywords
              if (dream.keywords.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: dream.keywords.map((keyword) {
                    return Chip(
                      backgroundColor: AppColors.secondary,
                      label: Text(keyword),
                    );
                  }).toList(),
                ),
              const SizedBox(height: 20),

              // view dream details btn
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DreamDetailsScreen(dream: dream, index: index),
                      ),
                    );
                  },
                  child: const Text('View dream details'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
