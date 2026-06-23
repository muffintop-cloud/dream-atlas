import 'package:dream_atlas/models/dream.dart';

// counts how many times each keyword appears across every dream
Map<String, int> countKeywords(List<Dream> dreams) {
  final counts = <String, int>{};

  for (final dream in dreams) {
    for (final keyword in dream.keywords) {
      final cleanKeyword = keyword.trim().toLowerCase();
      if (cleanKeyword.isEmpty) continue; // skip empty keywords
      counts[cleanKeyword] = (counts[cleanKeyword] ?? 0) + 1;
    }
  }

  return counts;
}

// counts how many times a keyword showed up
class KeywordCount {
  final String keyword;
  final int count;

  KeywordCount(this.keyword, this.count);
}

// turns the keyword counts into a sorted list starting from the highest count
List<KeywordCount> sortedKeywordCounts(List<Dream> dreams) {
  final counts = countKeywords(dreams);

  final list = counts.entries
    .map((entry) => KeywordCount(entry.key, entry.value))
    .toList();

  list.sort((a, b) => b.count.compareTo(a.count));

  return list;
}

// finds the most repeated keyword
KeywordCount? mostRepeated(List<Dream> dreams) {
  final list = sortedKeywordCounts(dreams);
  if (list.isEmpty) return null;
  return list.first;
}

// counts dreams per mood
Map<String, int> countMoods(List<Dream> dreams) {
  final counts = <String, int>{};

  for (final dream in dreams) {
    counts[dream.mood] = (counts[dream.mood] ?? 0) + 1;
  }

  return counts;
}