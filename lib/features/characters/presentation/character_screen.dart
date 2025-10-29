import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_n_morty/core/theme/theme_provider.dart';
import 'package:rick_n_morty/features/shared/widgets/character_card_widget.dart';
import 'package:rick_n_morty/features/shared/widgets/character_error_widget.dart';

import '../providers/character_provider.dart';

/// CHARACTERS SCREEN
class CharactersScreen extends ConsumerStatefulWidget {
  const CharactersScreen({super.key});

  @override
  ConsumerState<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends ConsumerState<CharactersScreen> {
  final _controller = ScrollController();

  void _onScroll() {
    if (_controller.offset >= _controller.position.maxScrollExtent && _controller.position.outOfRange) {
      ref.read(characterListProvider.notifier).loadMore();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(characterListProvider.notifier).getCharacterList();
      _controller.addListener(_onScroll);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeNotifierProvider);

    return SafeArea(
      child: CustomScrollView(
        controller: _controller,
        slivers: [
          SliverAppBar(
            floating: true,
            title: const Text('Rick & Morty Characters'),
            actions: [
              IconButton(
                tooltip: 'Toggle Theme',
                icon: Icon(themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode),
                onPressed: () => ref.read(themeNotifierProvider.notifier).toggleTheme(),
              ),
            ],
          ),
          ref
              .watch(characterListProvider)
              .when(
                data: (characters) {
                  return SliverPadding(
                    padding: const EdgeInsets.all(8),
                    sliver: SliverGrid.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.72,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: characters.length,
                      itemBuilder: (context, index) {
                        final c = characters[index];
                        return CharacterCard(character: c, duration: 400 + index * 50);
                      },
                    ),
                  );
                },
                error: (e, s) {
                  return SliverToBoxAdapter(
                    child: CharacterErrorWidget(
                      message: '$e'.replaceAll('Exception:', ''),
                      onRetry: ref.read(characterListProvider.notifier).getCharacterList,
                    ),
                  );
                },
                loading: () {
                  return SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  );
                },
              ),
        ],
      ),
    );
  }
}
