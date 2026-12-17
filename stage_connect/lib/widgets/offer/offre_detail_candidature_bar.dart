import 'package:flutter/material.dart';
import '../../theme.dart';

class OffreDetailCandidatureBar extends StatelessWidget {
  final VoidCallback onPostuler;

  const OffreDetailCandidatureBar({
    super.key,
    required this.onPostuler,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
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
                style: TextStyle(color: AppColors.texteGris, fontSize: 12),
              ),
            ],
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.blanc,
          ),
          onPressed: onPostuler,
          child: const Text('Postuler'),
        ),
      ],
    );
  }
}