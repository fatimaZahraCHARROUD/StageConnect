import 'package:flutter/material.dart';
import '../../theme.dart';

class OffreEtatVide extends StatelessWidget {
  final VoidCallback onReset;

  const OffreEtatVide({
    super.key,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppColors.orangeClair,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off,
                size: 44,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aucune offre',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.texte,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Aucune offre ne correspond à ces filtres.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.texteGris),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange,
                foregroundColor: AppColors.blanc,
              ),
              onPressed: onReset,
              child: const Text('Réinitialiser'),
            ),
          ],
        ),
      ),
    );
  }
}