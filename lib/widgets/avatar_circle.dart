import 'package:dream_atlas/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AvatarCircle extends StatelessWidget {
  final String name;
  final int colorIndex;
  final double size;

  const AvatarCircle({
    super.key,
    required this.name,
    required this.colorIndex,
    this.size = 64,
  });

  // turns a full name into initials to display in the avatar circle
  String get _initials {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) return '?';

    final words = trimmedName.split(' ').where((w) => w.isNotEmpty).toList();

    // if one word, use first letter
    if (words.length == 1) {
      return words[0][0].toUpperCase();
    }

    // if more words, use initials of 1st and last word
    final firstLetter = words.first[0];
    final lastLetter = words.last[0];
    return (firstLetter + lastLetter).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final color = AppColors.avatarColors[colorIndex % AppColors.avatarColors.length];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
      child: Center(
        child: Text(
          _initials,
          style: TextStyle(
            fontSize: size * 0.36,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}