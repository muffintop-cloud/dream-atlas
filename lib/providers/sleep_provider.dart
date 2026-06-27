import 'package:dream_atlas/models/sleep_entry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

String dateKey(DateTime date) {
  final year = date.month.toString();
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

final sleepProvider = NotifierProvider<SleepNotifier, List<SleepEntry>>( SleepNotifier.new);

class SleepNotifier extends Notifier<List<SleepEntry>> {
  Box<SleepEntry> get box => Hive.box<SleepEntry>('sleep');

  @override
  List<SleepEntry> build() {
    return box.values.toList();
  }

  void logSleep({required DateTime date, required double hours}) {
    final entry = SleepEntry(date: date, hours: hours);
    box.put(dateKey(date), entry);

    state = box.values.toList();
  }

  SleepEntry? get todayEntry {
    final today = DateTime.now();
    return box.get(dateKey(today));
  }
}
