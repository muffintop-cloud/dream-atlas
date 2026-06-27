import 'package:flutter/material.dart';
import 'package:dream_atlas/styles/app_colors.dart';

class AppStyles {
  
  // text styles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle labelBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.darkText,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    color: AppColors.lightText,
    fontStyle: FontStyle.italic,
  );

  static const TextStyle small = TextStyle(
    fontSize: 13,
    color: AppColors.lightText,
  );

  static const TextStyle dreamTitle = TextStyle(
    fontSize: 16,
    color: AppColors.darkText,
    fontWeight: FontWeight.bold,
  );

  // decorations
  static BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.card.withValues(alpha: 0.49),
    borderRadius: BorderRadius.circular(5),
    border: Border.all(color: AppColors.nightSky, width: 1.5)
  );

  static BoxDecoration skyDecoration = BoxDecoration(
    color: AppColors.nightSky,
    borderRadius: BorderRadius.circular(5),
    border: Border.all(color: AppColors.nightSky, width: 1.5)
  );
}

