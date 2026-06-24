import 'package:flutter/material.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:intl/intl.dart';

class DreamForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController keywordsController;
  final String selectedMood;
  final DateTime selectedDate;
  
  final Function(String?) onMoodChanged;
  final Function(DateTime) onDateChanged; 

  final VoidCallback onSave;

  const DreamForm({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.keywordsController,
    required this.selectedMood,
    required this.selectedDate,
    required this.onMoodChanged,
    required this.onDateChanged,
    required this.onSave,
  });

  // date picker
  Future<void> _pickDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(), // user cant pick a future date
    );

    if (pickedDate != null) {
      onDateChanged(pickedDate);
    }
  }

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

            // date picker
            GestureDetector(
              onTap: () => _pickDate(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                decoration: AppStyles.cardDecoration,
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      DateFormat('dd.MM.yyyy').format(selectedDate),
                      style: AppStyles.body,
                    ),
                  ],
                ),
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