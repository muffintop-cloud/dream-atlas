import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/dream_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditDreamScreen extends ConsumerStatefulWidget {
  final Dream dream;
  final int index;

  const EditDreamScreen({super.key, required this.dream, required this.index});

  @override
  ConsumerState<EditDreamScreen> createState() {
    return _EditDreamScreenState();
  }
}

class _EditDreamScreenState extends ConsumerState<EditDreamScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController keywordsController;
  late String selectedMood;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.dream.title);
    descriptionController = TextEditingController(text: widget.dream.description);
    keywordsController = TextEditingController(text: widget.dream.keywords.join(','));
    selectedMood = widget.dream.mood;
    selectedDate = widget.dream.date;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Dream', style: AppStyles.titleMedium)),
      body: DreamForm(
        titleController: titleController,
        descriptionController: descriptionController,
        keywordsController: keywordsController,
        selectedMood: selectedMood,
        selectedDate: selectedDate,
        onMoodChanged: (value) {
          setState(() {
            selectedMood = value!;
          });
        },
        onDateChanged: (value) {
          setState(() {
            selectedDate = value;
          });
        },
        onSave: () {
          final updatedDream = Dream(
            title: titleController.text,
            description: descriptionController.text,
            date: selectedDate,
            keywords: keywordsController.text.split(',').map((e) => e.trim()).toList(),
            mood: selectedMood,
            x: widget.dream.x,
            y: widget.dream.y,
          );

          ref.read(dreamProvider.notifier).updateDream(widget.index, updatedDream);
          Navigator.pop(context);
        }
      ),
    );
  }
}
