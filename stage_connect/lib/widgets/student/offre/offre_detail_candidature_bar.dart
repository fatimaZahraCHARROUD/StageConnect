import 'package:flutter/material.dart';
import '../../../theme.dart';

class OffreDetailCandidatureBar extends StatelessWidget {
  final VoidCallback onPostuler;

  const OffreDetailCandidatureBar({
    super.key,
    required this.onPostuler,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(
            flex: 3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Intéressé·e ?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.texte,
                  ),
                ),
                Text(
                  'Candidature rapide',
                  style: TextStyle(
                    color: AppColors.texteGris,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  foregroundColor: AppColors.blanc,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  elevation: 0,
                ),
                onPressed: onPostuler,
                child: const Text(
                  'Postuler',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}