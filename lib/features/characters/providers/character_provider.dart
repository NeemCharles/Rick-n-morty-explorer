import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_n_morty/core/models/character_model.dart';
import 'package:rick_n_morty/core/services/api_service.dart';
import 'package:rick_n_morty/core/services/storage/character_cache_service.dart';

/// Simple mock data provider
final charactersProvider = Provider<List<Map<String, dynamic>>>((ref) {
  return List.generate(
    10,
    (i) => {
      'id': i + 1,
      'name': 'Character ${i + 1}',
      'status': i % 2 == 0 ? 'Alive' : 'Dead',
      'species': 'Human',
      'image': 'https://rickandmortyapi.com/api/character/avatar/${i + 1}.jpeg',
    },
  );
});
final characterListProvider = StateNotifierProvider<CharactersNotifier, AsyncValue<List<CharacterModel>>>(
  (ref) => CharactersNotifier(),
);

class CharactersNotifier extends StateNotifier<AsyncValue<List<CharacterModel>>> {
  CharactersNotifier() : super(AsyncLoading());

  final _api = ApiService.instance;
  final _cacheService = CharacterCacheService.instance;
  int _page = 1;
  bool _isLastPage = false;
  bool _isLoadingMore = false;

  Future<void> getCharacterList() async {
    try {
      state = AsyncLoading();
      _page = 1;
      final result = (await _api.getCharacters(page: _page)) as Map<String, dynamic>;
      if (result case {'results': final List<dynamic> charactersJson}) {
        final characterList = charactersJson.map((e) => CharacterModel.fromJson(e as Map<String, dynamic>)).toList();
        state = AsyncData(characterList);
        await _cacheService.cacheCharacters(characterList);
      } else {
        state = AsyncData([]);
      }
      final totalPages = result['info']['pages'] as int;
      if (_page >= totalPages) {
        _isLastPage = true;
      } else {
        _page++;
      }
    } catch (e, s) {
      final cached = await _cacheService.getCachedCharacters();
      if (cached.isEmpty) {
        state = AsyncError(e, s);
      } else {
        state = AsyncData(cached);
      }
    }
  }

  Future<void> loadMore() async {
    try {
      if (_isLastPage || _isLoadingMore) return;
      _isLoadingMore = true;
      final result = (await _api.getCharacters(page: _page)) as Map<String, dynamic>;
      if (result case {'results': final List<dynamic> charactersJson}) {
        final characterList = charactersJson.map((e) => CharacterModel.fromJson(e as Map<String, dynamic>)).toList();

        state = AsyncData([...?state.value, ...characterList]);
        if (state.value != null) _cacheService.cacheCharacters(state.value!);
      }
      final totalPages = result['info']['pages'] as int;
      if (_page >= totalPages) {
        _isLastPage = true;
      } else {
        _page++;
      }
    } catch (_) {}
  }
}
