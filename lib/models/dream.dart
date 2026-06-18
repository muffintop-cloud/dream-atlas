import 'package:hive/hive.dart';
part 'dream.g.dart';

@HiveType(typeId: 0)
class Dream extends HiveObject{
  
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  List<String> keywords;

  @HiveField(4)
  String mood;

  @HiveField(5)
  double x;

  @HiveField(6)
  double y;

  Dream({
    required this.title,
    required this.description,
    required this.date,
    required this.keywords,
    required this.mood,
    required this.x,
    required this.y,
  });
}