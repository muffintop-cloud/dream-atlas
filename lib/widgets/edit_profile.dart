import 'package:dream_atlas/models/user_profile.dart';
import 'package:dream_atlas/providers/profile_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/avatar_circle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void showEditProfile(BuildContext context, UserProfile currentProfile) {
  showDialog(
    context: context,
    builder: (context) {
      return _EditProfileDialog(currentProfile: currentProfile);
    },
  );
}

class _EditProfileDialog extends ConsumerStatefulWidget {
  final UserProfile currentProfile;
  const _EditProfileDialog({required this.currentProfile});

  @override
  ConsumerState<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends ConsumerState<_EditProfileDialog> {
  late TextEditingController _nameController;
  late int _selectedColorIndex;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.currentProfile.name,
    ); // fills the field with the name that's already saved
    _selectedColorIndex = widget.currentProfile.avatarColorIndex;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.tertiary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: AppColors.nightSky, width: 1.5)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 40, 24, 45),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Edit Profile', style: AppStyles.titleMedium),
            const SizedBox(height: 16),

            Center(
              child: AvatarCircle(
                name: _nameController.text,
                colorIndex: _selectedColorIndex,
                size: 72,
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _nameController,
              style: AppStyles.body,
              decoration: const InputDecoration(
                labelText: 'Name',
                filled: true,
                fillColor: AppColors.white,
              ),
            ),
            const SizedBox(height: 20),

            Text('Avatar Color', style: AppStyles.body),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(AppColors.avatarColors.length, (index) {
                final isSelected = index == _selectedColorIndex;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColorIndex = index;
                    });
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.avatarColors[index],
                      border: isSelected
                        ? Border.all(color: AppColors.nightSky, width: 3)
                        : null,
                    ),
                  ),
                );
              })
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final typedName = _nameController.text.trim();
                  final nameToSave = typedName.isEmpty
                      ? widget.currentProfile.name
                      : typedName;

                  ref
                      .read(profileProvider.notifier)
                      .updateProfile(
                        name: nameToSave,
                        avatarColorIndex:
                            _selectedColorIndex,
                      );
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
