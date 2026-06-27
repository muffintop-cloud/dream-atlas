import 'package:dream_atlas/providers/profile_provider.dart';
import 'package:dream_atlas/providers/sleep_provider.dart';
import 'package:dream_atlas/utils/mood_line.dart';
import 'package:dream_atlas/utils/sleep_data.dart';
import 'package:dream_atlas/utils/streak_data.dart';
import 'package:dream_atlas/widgets/avatar_circle.dart';
import 'package:dream_atlas/widgets/edit_profile.dart';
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
    final sleepEntries = ref.watch(sleepProvider);

    int totalDreams = dreams.length; // count total number of dreams
     
    final streak = longestStreak(dreams);
    final avgSleep = averageSleepHours(sleepEntries);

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

                    TextButton.icon(
                      onPressed: () {
                        showEditProfile(context, profile);
                      },
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit Profile'),
                      style: TextButton.styleFrom(foregroundColor: AppColors.nightSky),
                    ),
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

              // card: longest streak
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,

                child: Column(
                  children: [
                    Text('Longest Streak', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(
                      streak == 1 ? '1 day' : '$streak days',
                      style: AppStyles.body,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // card: average sleep length
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppStyles.cardDecoration,

                child: Column(
                  children: [
                    Text('Average Sleep Length', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(
                      sleepEntries.isEmpty
                        ? 'No sleep logged yet'
                        : '${formatHours(avgSleep)} hours',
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