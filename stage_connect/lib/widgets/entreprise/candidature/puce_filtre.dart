import 'package:flutter/material.dart';

import '../../../theme.dart';

// Une puce de filtre : "Entretien 0"
class PuceFiltre extends StatelessWidget {
  final String libelle;
  final int nombre;
  final bool actif;
  final VoidCallback onTap;

  const PuceFiltre({
    super.key,
    required this.libelle,
    required this.nombre,
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color couleurFond = actif ? AppColors.orange : AppColors.blanc;
    final Color couleurTexte = actif ? AppColors.blanc : AppColors.texte;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 2),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: couleurFond,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: actif ? AppColors.orange : AppColors.bordure,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              libelle,
              style: TextStyle(
                color: couleurTexte,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$nombre',
              style: TextStyle(
                color: couleurTexte,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
