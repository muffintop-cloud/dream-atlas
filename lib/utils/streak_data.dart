import 'package:dream_atlas/models/dream.dart';

int longestStreak(List<Dream> dreams) {
  if (dreams.isEmpty) return 0;

  // get every day that a dream was logged
  final dreamDays = dreams.map((dream) {
    return DateTime(dream.date.year, dream.date.month, dream.date.day);
  }).toSet().toList();

  // sort them from earliest to latest, to allow checking if they're consecutive
  dreamDays.sort((a, b) => a.compareTo(b));

  int longest = 1;
  int current = 1;

  for (int i = 1; i < dreamDays.length; i++) {
    final previousDay = dreamDays[i - 1];
    final thisDay = dreamDays[i];

    final expectedNextDay = DateTime(
      previousDay.year,
      previousDay.month,
      previousDay.day + 1,
    );

    if (thisDay == expectedNextDay) {
      current++;
    }
    else { 
    current = 1; 
    }

    if (current > longest) {
      longest = current;
    }
  }

  return longest;
}