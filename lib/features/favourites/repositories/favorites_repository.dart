import 'package:hive/hive.dart';
import 'package:rick_n_morty/core/services/storage/hive_boxes.dart';

import '../../../core/models/character_model.dart';

class FavoritesRepository {
  FavoritesRepository._();

  static final instance = FavoritesRepository._();

  final Box<CharacterModel> _favoritesBox = Hive.box<CharacterModel>(HiveBoxes.favorites);

  List<CharacterModel> getFavorites() => _favoritesBox.values.toList();

  Future<void> addFavorite(CharacterModel character) async {
    await _favoritesBox.put(character.id, character);
  }

  Future<void> removeFavorite(int id) async {
    await _favoritesBox.delete(id);
  }

  bool isFavorite(int id) => _favoritesBox.containsKey(id);
}
