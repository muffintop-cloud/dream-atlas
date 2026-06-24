import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dream_atlas/providers/dream_provider.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/widgets/dream_tile.dart';
import 'package:dream_atlas/screens/add_dream_screen.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dreams = ref.watch(
      dreamProvider,
    ); // gives a list of dreams, rebuilds whenever it changes

    // sorts dreams by date without changing the order in hive
    final sortedDreams = List.of(dreams);
    sortedDreams.sort((a, b) => b.date.compareTo(a.date)); // newest first

    return Scaffold(
      body: dreams.isEmpty
          ? Center(child: Text('No dreams yet.', style: AppStyles.body))
          : ListView.builder(
              itemCount: sortedDreams.length,
              itemBuilder: (context, index) {
                final dream = sortedDreams[index]; // sortedDreams: display only
                final dreamIndex = dreams.indexOf(dream); // dreamIndex: real position of a dream in hive
                return DreamTile(dream: dream, index: dreamIndex);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) {
                return const AddDreamScreen();
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
