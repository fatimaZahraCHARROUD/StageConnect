import 'package:flutter/material.dart';

import '../theme.dart';

// Champ de recherche + bouton filtre orange
class BarreRecherche extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const BarreRecherche({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: 'Nom, poste...',
              hintStyle: const TextStyle(color: AppColors.texteGris),
              prefixIcon: const Icon(Icons.search, color: AppColors.texteGris),
              filled: true,
              fillColor: AppColors.blanc,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: AppColors.bordure),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: AppColors.orange),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.orange,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.tune, color: AppColors.blanc),
        ),
      ],
    );
  }
}
