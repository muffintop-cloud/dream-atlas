import 'package:hive_flutter/hive_flutter.dart';
import 'package:dream_atlas/models/dream.dart';

class HiveService {
  static Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapter(DreamAdapter());
    await Hive.openBox<Dream>("dreams");
  }
}