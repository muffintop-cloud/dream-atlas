import 'package:hive/hive.dart';
part 'user_profile.g.dart';

@HiveType(typeId: 1)
class UserProfile extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int avatarColorIndex;

  UserProfile({
    required this.name,
    required this.avatarColorIndex,
  });
}