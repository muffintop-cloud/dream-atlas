import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/screens/add_dream_screen.dart';
import 'package:dream_atlas/widgets/home_stats_row.dart';
import 'package:dream_atlas/widgets/night_sky.dart';
import 'package:dream_atlas/widgets/sleep_card.dart';
import 'package:flutter/material.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;

    switch (hour) {
      case >= 00 && < 5:
        return 'Still up?';
      case >= 5 && < 12:
        return 'Good morning!';
      case >= 12 && < 18:
        return 'Welcome back!';
      default:
        return 'Good evening!';
    }
  }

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
              // greeting
              Text(_greeting(), style: AppStyles.titleLarge),
              const SizedBox(height: 20),

              // night sky display
              NightSky(dreams: dreams),
              const SizedBox(height: 20),

              // quick add button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddDreamScreen()),
                    );
                  },
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: Text(
                    'New dream',
                    style: AppStyles.body.copyWith(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20,),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                      side: BorderSide(
                        color: AppColors.nightSky,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // stats row
              HomeStatsRow(dreams: dreams),
              const SizedBox(height: 24),

              // log sleep
              const SleepCard(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
