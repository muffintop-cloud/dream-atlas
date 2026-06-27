import 'package:dream_atlas/models/sleep_entry.dart';

// calculates the sleep average
double averageSleepHours(List<SleepEntry> entries) {
  if (entries.isEmpty) return 0;

  double total = 0;
  for (final entry in entries) {
    total += entry.hours;
  }

  return total / entries.length;
}

// shows 7 instead of 7.0, but keeps the decimal if it's e.g. 7.5
String formatHours(double hours) {
  if (hours == hours.roundToDouble()) {
    return hours.toInt().toString();
  }
  return hours.toStringAsFixed(1);
}