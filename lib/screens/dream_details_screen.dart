import 'package:dream_atlas/screens/edit_dream_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:dream_atlas/models/dream.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';

class DreamDetailsScreen extends ConsumerWidget {
  final Dream dream;
  final int index;
  const DreamDetailsScreen({
    super.key,
    required this.dream,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      
      // back button
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.darkText),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        
        actions: [
          PopupMenuButton<String>(
            color: AppColors.card,
            icon: Icon(Icons.more_vert, color: AppColors.darkText),
            onSelected: (value) {
              if (value == 'edit') {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => EditDreamScreen(dream: dream, index: index),
                ));
              }
              if (value == 'delete') {
                ref.read(dreamProvider.notifier).deleteDream(index);
                Navigator.pop(context);
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: 'edit',
                  child: Text('Edit dream', style: AppStyles.body)
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Text('Delete dream', style: AppStyles.body)
                ),
              ];
            }
          ),
        ],
      ),
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // title
              Text(dream.title, style: AppStyles.titleMedium),
              const SizedBox(height: 10),
              
              // date
              Text(
                DateFormat('dd.MM.yyyy').format(dream.date),
                style: AppStyles.subtitle
              ),
              const SizedBox(height: 25),
              
              // mood
              Container(
                width: double.infinity,
                decoration: AppStyles.cardDecoration,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mood', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Text(dream.mood, style: AppStyles.body),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // keywords
              Container(
                width: double.infinity,
                decoration: AppStyles.cardDecoration,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Keywords', style: AppStyles.subtitle),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      children: dream.keywords.map((keyword) {
                        return Chip(
                          backgroundColor: AppColors.secondary,
                          label: Text(keyword),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // description
              Container(
                width: double.infinity,
                decoration: AppStyles.cardDecoration,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Description', style: AppStyles.subtitle),
                    const SizedBox(height: 15),
                    Text(dream.description, style: AppStyles.body),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

