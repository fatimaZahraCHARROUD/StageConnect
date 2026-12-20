import 'package:flutter/material.dart';

import '../../../theme.dart';

// En-tête : bouton retour rond + titre + sous-titre
class EnTete extends StatelessWidget {
  final String titre;
  final String sousTitre;

  const EnTete({super.key, required this.titre, required this.sousTitre});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: AppColors.blanc,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.texte),
            onPressed: () {
              Navigator.maybePop(context);
            },
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titre,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.texte,
              ),
            ),
            Text(
              sousTitre,
              style: const TextStyle(fontSize: 15, color: AppColors.texteGris),
            ),
          ],
        ),
      ],
    );
  }
}
