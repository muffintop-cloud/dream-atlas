import 'package:hive/hive.dart';
part 'sleep_entry.g.dart';

@HiveType(typeId: 2)
class SleepEntry extends HiveObject {
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  double hours;

  SleepEntry({
    required this.date,
    required this.hours,
  });
}