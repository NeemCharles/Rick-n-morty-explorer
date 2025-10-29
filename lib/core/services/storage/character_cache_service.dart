import 'package:hive/hive.dart';
import 'package:rick_n_morty/core/models/character_model.dart';

import 'hive_boxes.dart';

class CharacterCacheService {
  CharacterCacheService._();

  static final instance = CharacterCacheService._();

  Future<void> cacheCharacters(List<CharacterModel> characters) async {
    final box = Hive.box<CharacterModel>(HiveBoxes.cachedCharacters);
    await box.clear();
    await box.addAll(characters);
  }

  Future<List<CharacterModel>> getCachedCharacters() async {
    final box = Hive.box<CharacterModel>(HiveBoxes.cachedCharacters);
    return box.values.toList();
  }

  Future<bool> hasCache() async {
    final box = Hive.box<CharacterModel>(HiveBoxes.cachedCharacters);
    return box.isNotEmpty;
  }

  Future<void> clearCache() async {
    final box = Hive.box<CharacterModel>(HiveBoxes.cachedCharacters);
    await box.clear();
  }
}
