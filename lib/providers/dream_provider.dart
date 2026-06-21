import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:dream_atlas/models/dream.dart';


final dreamProvider = NotifierProvider<DreamNotifier, List<Dream>>(
  DreamNotifier.new,
); // creates a provider (a DreamNotifier object that manages a List<Dream>)

class DreamNotifier extends Notifier<List<Dream>> {
  Box<Dream> get box => Hive.box<Dream>("dreams");

  @override
  List<Dream> build() {
    return box.values.toList();
  }
  void refresh() {
    state = box.values.toList(); // whenever state changes, ui rebuilds automatically
  }

  void addDream(Dream dream) {
    box.add(dream);
    refresh();
  }

  void deleteDream(int index) {
    box.deleteAt(index);
    refresh();
  }

  void updateDream(int index, Dream updatedDream) {
    box.putAt(index, updatedDream);
    refresh();
  }
}