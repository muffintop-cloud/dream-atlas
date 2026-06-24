import 'package:dream_atlas/screens/dream_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:intl/intl.dart';

class DreamTile extends StatelessWidget {
  final Dream dream;
  final int index;
  
  const DreamTile({
    super.key,
    required this.dream,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      // space around each tile
      margin: const EdgeInsets.symmetric(
        horizontal: 16, vertical: 8
      ),
      decoration: AppStyles.cardDecoration,

      child: ListTile(
        onTap: () {
          Navigator.push(
            context, MaterialPageRoute(
              builder: (_) => DreamDetailsScreen(
                dream: dream,
                index: index,
              ),
            ),
          );
        },
        leading: Icon(Icons.auto_stories, color: AppColors.secondary, size: 22),
        title: Text(dream.title, style: AppStyles.dreamTitle),
        subtitle: Row(
          children: [
            Text(dream.mood, style: AppStyles.subtitle),
            const Spacer(),
            Text(
              DateFormat('dd.MM.yyyy').format(dream.date),
              style: AppStyles.subtitle,
            ),
          ],
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: AppColors.primary, size: 18),
      ),
    );
  }
}