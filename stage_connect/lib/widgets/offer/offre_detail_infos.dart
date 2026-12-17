import 'package:flutter/material.dart';
import '../../models/offer.dart';
import '../../theme.dart';

class OffreDetailInfos extends StatelessWidget {
  final Offre offre;

  const OffreDetailInfos({
    super.key,
    required this.offre,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _InfoCard(label: 'Lieu', value: offre.ville)),
        const SizedBox(width: 8),
        Expanded(child: _InfoCard(label: 'Durée', value: offre.dureeLabel)),
        const SizedBox(width: 8),
        Expanded(child: _InfoCard(label: 'Type', value: offre.type)),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;

  const _InfoCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.bordure),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.texteGris),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.texte,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}