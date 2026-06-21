import 'dart:math';
import 'package:dream_atlas/widgets/dream_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_styles.dart';

class AddDreamScreen extends ConsumerStatefulWidget {
  const AddDreamScreen({super.key});

  @override
  ConsumerState<AddDreamScreen> createState() {
    return _AddDreamScreenState();
  }
}

class _AddDreamScreenState extends ConsumerState<AddDreamScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final keywordsController = TextEditingController();
  String selectedMood = 'Happy';
  final random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Dream', style: AppStyles.titleMedium)),
      body: DreamForm(
        titleController: titleController,
        descriptionController: descriptionController,
        keywordsController: keywordsController,
        selectedMood: selectedMood,
        onMoodChanged: (value) {
          setState(() {
            selectedMood = value!;
          });
        },
        onSave: () {
          final dream = Dream(
            title: titleController.text,
            description: descriptionController.text,
            date: DateTime.now(),
            keywords: keywordsController.text.split(',').map((e) => e.trim()).toList(),
            mood: selectedMood,
            x: random.nextDouble(),
            y: random.nextDouble(),
          );

          ref.read(dreamProvider.notifier).addDream(dream);
          Navigator.pop(context);
        }
      ),
    );
  }
}
