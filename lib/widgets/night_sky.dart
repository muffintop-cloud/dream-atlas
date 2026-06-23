import 'package:flutter/material.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/star_widget.dart';
import 'package:dream_atlas/widgets/dream_preview.dart';

const int maxStars = 12;

class NightSky extends StatelessWidget {
  final List<Dream> dreams;
  const NightSky({super.key, required this.dreams});

  @override
  Widget build(BuildContext context) {
    if (dreams.isEmpty) {
      return _EmptySky();
    }

    final recentDreams = dreams.reversed
        .take(maxStars)
        .toList(); // newest dreams first, capped to maxStars

    return Container(
      width: double.infinity,
      height: 150,
      decoration: AppStyles.skyDecoration,
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: recentDreams.map((dream) {
              final dreamIndex = dreams.indexOf(dream);
              final left = dream.x * (constraints.maxWidth - 22);
              final top = dream.y * (constraints.maxHeight - 22);
              return Positioned(
                left: left,
                top: top,
                child: DreamStar(
                  dream: dream,
                  onTap: () {
                    showDreamPreview(context, dream: dream, index: dreamIndex);
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _EmptySky extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 260,
      decoration: AppStyles.skyDecoration,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.nightlight, size: 50, color: AppColors.yellow),
            const SizedBox(height: 12),
            Text('Your sky is empty', style: AppStyles.body),
            const SizedBox(height: 4),
            Text(
              'Write about the dreams you have to decorate it with stars',
              style: AppStyles.subtitle,
              textAlign: TextAlign.center
            ),
          ],
        ),
      ),
    );
  }
}
