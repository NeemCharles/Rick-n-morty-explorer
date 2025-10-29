import 'package:flutter/material.dart';

class FavouriteButton extends StatefulWidget {
  final bool isFavourite;
  final VoidCallback onTap;

  const FavouriteButton({super.key, required this.isFavourite, required this.onTap});

  @override
  State<FavouriteButton> createState() => _FavouriteButtonState();
}

class _FavouriteButtonState extends State<FavouriteButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      lowerBound: 0.7,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
  }

  @override
  void didUpdateWidget(FavouriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavourite != widget.isFavourite) {
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: IconButton(
        onPressed: () {
          widget.onTap();
          _controller.forward(from: 0.7); // trigger animation
        },
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
          child: Icon(
            widget.isFavourite ? Icons.star_rounded : Icons.star_border_rounded,
            key: ValueKey(widget.isFavourite),
            color: widget.isFavourite ? Colors.amberAccent : Theme.of(context).iconTheme.color,
          ),
        ),
      ),
    );
  }
}
