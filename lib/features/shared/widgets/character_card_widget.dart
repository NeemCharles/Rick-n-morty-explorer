import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_n_morty/core/models/character_model.dart';
import 'package:rick_n_morty/features/favourites/providers/favourites_provider.dart';
import 'package:rick_n_morty/features/shared/widgets/image_error_widget.dart';
import 'package:rick_n_morty/features/shared/widgets/status_indicator.dart';

import 'favorite_button.dart';

/// CHARACTER CARD
class CharacterCard extends ConsumerStatefulWidget {
  const CharacterCard({super.key, required this.character, this.duration = 400});

  final CharacterModel character;
  final int duration;

  @override
  ConsumerState<CharacterCard> createState() => _CharacterCardState();
}

class _CharacterCardState extends ConsumerState<CharacterCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.duration),
      lowerBound: 0,
      upperBound: 1.0,
    );

    _opacityAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _controller
          ..reset()
          ..forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final character = widget.character;
    final isFav = ref.watch(favoritesProvider).where((e) => e.id == character.id).toList().isNotEmpty;
    return AnimatedBuilder(
      animation: _opacityAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Card(
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Image.network(
                        character.image,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return CharacterImageErrorWidget();
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        character.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          StatusIndicator(status: character.status),
                          SizedBox(width: 6),
                          Text(
                            '${character.status} • ${character.species}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
                Positioned(
                  right: 4,
                  top: 4,
                  child: FavouriteButton(
                    isFavourite: isFav,
                    onTap: () => ref.read(favoritesProvider.notifier).toggleFavorite(character),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
