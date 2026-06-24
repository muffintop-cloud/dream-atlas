import 'package:dream_atlas/models/user_profile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

const String profileKey = 'user';

final profileProvider = NotifierProvider<ProfileNotifier, UserProfile>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<UserProfile> {
  Box<UserProfile> get box => Hive.box<UserProfile>('profile');

  @override
  UserProfile build() {
    final savedProfile = box.get(profileKey);

    if (savedProfile == null) {
      final defaultProfile = UserProfile(
        name: 'Dreamer',
        avatarColorIndex: 0,
      );
      box.put(profileKey, defaultProfile);
      return defaultProfile;
    }
    return savedProfile;
  }

  void updateProfile({required String name, required int avatarColorIndex}) {
    final updatedProfile = UserProfile(
      name: name,
      avatarColorIndex: avatarColorIndex,
    );

    box.put(profileKey, updatedProfile);
    state = updatedProfile;
  }
}