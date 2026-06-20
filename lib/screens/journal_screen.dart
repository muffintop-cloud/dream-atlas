import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_styles.dart';

class JournalScreen extends ConsumerWidget{
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dreams = ref.watch(dreamProvider); // gives a list of dreams, rebuilds whenever it changes
    return Scaffold(
      body: dreams.isEmpty
        ? Center(
          child: Text('No dreams yet.', style: AppStyles.body),
        )
        : ListView.builder(
          itemCount: dreams.length,
          itemBuilder: (context, index) {
            final dream = dreams[index];
            return Card(
              child: ListTile(
                title: Text(dream.title, style: AppStyles.body),
                subtitle: Text(dream.mood, style: AppStyles.subtitle),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            );
          }
        ),
    );
  }
}