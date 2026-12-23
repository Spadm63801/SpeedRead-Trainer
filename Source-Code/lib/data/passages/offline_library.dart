import '../models/passage.dart';
import 'passage_pack_easy.dart';
import 'passage_pack_hard.dart';
import 'passage_pack_medium.dart';

class OfflineLibrary {
  OfflineLibrary._();

  static final List<Passage> allPassages = List.unmodifiable([
    ...easyPassages,
    ...mediumPassages,
    ...hardPassages,
  ]);

  static List<String> get categories {
    final set = allPassages.map((p) => p.category).toSet().toList()..sort();
    return set;
  }

  static Passage? byId(String id) {
    for (final p in allPassages) {
      if (p.id == id) return p;
    }
    return null;
  }

  static List<Passage> byDifficulty(DifficultyLevel difficulty) {
    return allPassages
        .where((p) => p.difficulty == difficulty)
        .toList(growable: false);
  }
}
