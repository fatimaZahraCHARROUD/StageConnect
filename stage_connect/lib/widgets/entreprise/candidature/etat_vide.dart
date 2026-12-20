import 'package:flutter/material.dart';

import '../../../theme.dart';

// Ce qui s'affiche quand la liste est vide
class EtatVide extends StatelessWidget {
  final String message;

  const EtatVide({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              color: AppColors.orangeClair,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search, size: 56, color: AppColors.orange),
          ),
          const SizedBox(height: 24),
          const Text(
            'Aucun candidat',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.texte,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: AppColors.texteGris),
          ),
        ],
      ),
    );
  }
}
