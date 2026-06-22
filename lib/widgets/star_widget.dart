import 'package:flutter/material.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';

Color moodColor(String mood) {
  switch(mood) {
    case 'Happy': return AppColors.happy;
    case 'Scary': return AppColors.scary;
    case 'Sad': return AppColors.sad;
    case 'Funny': return AppColors.funny;
    default: return AppColors.neutral;
  }
}

class DreamStar extends StatelessWidget {
  final Dream dream;
  final VoidCallback onTap;

  const DreamStar({
    super.key,
    required this.dream,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final starColor = moodColor(dream.mood);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.star_rounded,
          size: 24,
          color: starColor,
        ),
      ),
    );
  }
}