import 'package:flutter/material.dart';
import '../../../theme.dart';

class OffreFavoriBouton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onToggle;

  const OffreFavoriBouton({
    super.key,
    required this.isFavorite,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onToggle,
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? AppColors.orange : AppColors.texteGris,
      ),
    );
  }
}