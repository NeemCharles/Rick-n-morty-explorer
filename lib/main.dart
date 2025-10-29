import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:rick_n_morty/core/services/storage/hive_boxes.dart';
import 'package:rick_n_morty/features/favourites/providers/favourites_provider.dart';

import 'core/models/character_model.dart';
import 'core/theme/theme_provider.dart';
import 'features/characters/presentation/character_screen.dart';
import 'features/favourites/presentation/favorites_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var path = Directory.systemTemp.path;
  Hive
    ..init(path)
    ..registerAdapter(CharacterModelAdapter())
    ..registerAdapter(LocationAdapter());

  // Open boxes
  await Hive.openBox<CharacterModel>(HiveBoxes.favorites);
  await Hive.openBox<CharacterModel>(HiveBoxes.cachedCharacters);
  await Hive.openBox<bool>(HiveBoxes.themeSettings);
  runApp(const ProviderScope(child: RickAndMortyApp()));
}

/// MAIN APP WIDGET
class RickAndMortyApp extends ConsumerStatefulWidget {
  const RickAndMortyApp({super.key});

  @override
  ConsumerState<RickAndMortyApp> createState() => _RickAndMortyAppState();
}

class _RickAndMortyAppState extends ConsumerState<RickAndMortyApp> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.watch(favoritesProvider.notifier).getFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeNotifierProvider);

    return MaterialApp(
      title: 'Rick & Morty',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.greenAccent, brightness: Brightness.light),
      darkTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.greenAccent, brightness: Brightness.dark),
      themeMode: themeMode,
      home: Scaffold(
        body: IndexedStack(index: _currentIndex, children: const [CharactersScreen(), FavoritesScreen()]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.person), label: 'Characters'),
            NavigationDestination(icon: Icon(Icons.star), label: 'Favorites'),
          ],
        ),
      ),
    );
  }
}
