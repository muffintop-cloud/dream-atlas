import 'package:dream_atlas/providers/profile_provider.dart';
import 'package:dream_atlas/utils/mood_line.dart';
import 'package:dream_atlas/widgets/avatar_circle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dreams = ref.watch(dreamProvider); // get all dreams
    final profile = ref.watch(profileProvider); // get saved profile

    int totalDreams = dreams.length; // count total number of dreams
    int longestDreamLength = 0; // used to find longest dream
    int totalCharacters = 0; // used to calculate avg length

    for (var dream in dreams) {
      int currentLength = dream.description.length;
      totalCharacters += currentLength;

      if (currentLength > longestDreamLength) {
        longestDreamLength = currentLength;
      }
    }

    double averageLength = 0;

    if (dreams.isNotEmpty) {
      averageLength = totalCharacters / dreams.length;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // avatar, name, mood line
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,
                child: Column(
                  children: [
                    AvatarCircle(
                      name: profile.name,
                      colorIndex: profile.avatarColorIndex,
                      size: 72,
                    ),
                    const SizedBox(height: 12),
                    Text(profile.name, style: AppStyles.titleMedium),
                    const SizedBox(height: 4),
                    Text(moodLine(dreams), style: AppStyles.subtitle),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // card: total dreams
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,

                child: Column(
                  children: [
                    Text('Total Dreams', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(totalDreams.toString(), style: AppStyles.titleMedium),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // card: longest dream
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,

                child: Column(
                  children: [
                    Text('Longest Dream', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(
                      '$longestDreamLength characters',
                      style: AppStyles.body,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // card: average dream length
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,

                child: Column(
                  children: [
                    Text('Average Dream Length', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(
                      averageLength.toStringAsFixed(0),
                      style: AppStyles.body,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // card: about
            ],
          ),
        ),
      ),
    );
  }
}