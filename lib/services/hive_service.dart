import 'package:dream_atlas/models/sleep_entry.dart';
import 'package:dream_atlas/models/user_profile.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dream_atlas/models/dream.dart';

class HiveService {
  static Future<void> initialize() async {
    await Hive.initFlutter();

    Hive.registerAdapter(DreamAdapter());
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(SleepEntryAdapter());

    await Hive.openBox<Dream>('dreams');
    await Hive.openBox<UserProfile>('profile');
    await Hive.openBox<SleepEntry>('sleep');
  }
}