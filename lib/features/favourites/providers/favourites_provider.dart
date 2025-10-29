import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_n_morty/features/favourites/repositories/favorites_repository.dart';

import '../../../core/models/character_model.dart';

/// List of favorite characters
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<CharacterModel>>((ref) => FavoritesNotifier());

/// Favorites state manager
class FavoritesNotifier extends StateNotifier<List<CharacterModel>> {
  FavoritesNotifier() : super([]);

  final repo = FavoritesRepository.instance;

  void toggleFavorite(CharacterModel character) async {
    final exists = repo.isFavorite(character.id);
    if (exists) {
      await repo.removeFavorite(character.id);
    } else {
      await repo.addFavorite(character);
    }
    state = repo.getFavorites();
  }

  void getFavorites() {
    state = repo.getFavorites();
  }
}
