import 'package:flutter/material.dart';
import '../../models/offer.dart';
import '../../theme.dart';

class OffreDetailEntete extends StatelessWidget {
  final Offre offre;

  const OffreDetailEntete({
    super.key,
    required this.offre,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.orangeClair,
            child: Text(
              offre.initiales,
              style: const TextStyle(
                color: AppColors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            offre.titre,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.texte,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            '${offre.entreprise} · ${offre.datePublication}',
            style: const TextStyle(color: AppColors.texteGris),
          ),
        ],
      ),
    );
  }
}