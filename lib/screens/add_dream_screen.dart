import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              
              // title
              TextField(
                controller: titleController,
                style: AppStyles.body,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 20),
              
              // description
              TextField(
                controller: descriptionController,
                maxLines: 8,
                style: AppStyles.body,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 20),
              
              // keywords
              TextField(
                controller: keywordsController,
                style: AppStyles.body,
                decoration: const InputDecoration(labelText: 'Keywords'),
              ),
              const SizedBox(height: 20),
              
              // mood dropdown
              DropdownButton<String>(
                value: selectedMood,
                dropdownColor: AppColors.card,
                items: const [
                  DropdownMenuItem(value: 'Happy', child: Text('Happy', style: TextStyle(color: AppColors.darkText))),
                  DropdownMenuItem(value: 'Scary', child: Text('Scary', style: TextStyle(color: AppColors.darkText))),
                  DropdownMenuItem(value: 'Sad', child: Text('Sad', style: TextStyle(color: AppColors.darkText))),
                  DropdownMenuItem(value: 'Funny', child: Text('Funny', style: TextStyle(color: AppColors.darkText))),
                  DropdownMenuItem(value: 'Neutral', child: Text('Neutral', style: TextStyle(color: AppColors.darkText))),
                ],
                onChanged: (value) {
                  setState(() { selectedMood = value!;
                  });
                },
              ),
              const SizedBox(height: 30),

              // save button
              ElevatedButton(
                onPressed: () {
                  final keywords = keywordsController.text.split(',').map((e) => e.trim()).toList();
                  final dream = Dream(
                    title: titleController.text,
                    description: descriptionController.text,
                    date: DateTime.now(),
                    keywords: keywords,
                    mood: selectedMood,
                    x: random.nextDouble(),
                    y: random.nextDouble(),
                  );
                  ref.read(dreamProvider.notifier).addDream(dream);
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
