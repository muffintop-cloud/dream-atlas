import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/utils/insights_data.dart';

String moodLine(List<Dream> dreams) {
  if(dreams.isEmpty) {
    return 'Your dream journal is just getting started';
  }

  final moodCounts = countMoods(dreams);

  String topMood = 'Happy';
  int topCount = 0;

  for (final entry in moodCounts.entries) {
    if (entry.value > topCount) {
      topMood = entry.key;
      topCount = entry.value;
    }
  }

  switch (topMood) {
    case 'Happy': return 'Lighthearted dreamer';
    case 'Scary': return 'Drawn to the eerie';
    case 'Sad': return 'Heartfelt yearner';
    case 'Funny': return 'Jester of dreams';
    default: return 'Dream adventurer';
  }
}