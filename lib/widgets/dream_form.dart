import 'package:flutter/material.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';

class DreamForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController keywordsController;
  final String selectedMood;
  
  final Function(String?) onMoodChanged;

  final VoidCallback onSave;

  const DreamForm({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.keywordsController,
    required this.selectedMood,
    required this.onMoodChanged,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          children: [

            // title
            TextField(
              controller: titleController,
              style: AppStyles.body,
              decoration: const InputDecoration(
                labelText: 'Title'
              ),
            ),
            const SizedBox(height: 20),

            // description
            TextField(
              controller: descriptionController,
              maxLines: 8,
              style: AppStyles.body,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),
            const SizedBox(height: 20),

            // keywords
            TextField(
              controller: keywordsController,
              style: AppStyles.body,
              decoration: const InputDecoration(
                labelText: 'Keywords',
                hintText: 'word, word, word',
              ),
            ),
            const SizedBox(height: 20),

            // mood dropdown
            DropdownButton<String>(
              value: selectedMood,
              dropdownColor: AppColors.card,

              items: const [
                DropdownMenuItem(
                  value: 'Happy',
                  child: Text('Happy', style: TextStyle(color: AppColors.darkText)),
                ),
                DropdownMenuItem(
                  value: 'Scary',
                  child: Text('Scary', style: TextStyle(color: AppColors.darkText)),
                ),
                DropdownMenuItem(
                  value: 'Sad',
                  child: Text('Sad', style: TextStyle(color: AppColors.darkText)),
                ),
                DropdownMenuItem(
                  value: 'Funny',
                  child: Text('Funny', style: TextStyle(color: AppColors.darkText)),
                ),
                DropdownMenuItem(
                  value: 'Neutral',
                  child: Text('Neutral', style: TextStyle(color: AppColors.darkText)),
                ),
              ],
              onChanged: onMoodChanged,
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: onSave,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}