import 'package:flutter/material.dart';
import '../../models/offer.dart';
import '../../theme.dart';
import 'offre_favori_bouton.dart';

class OffreCarte extends StatelessWidget {
  final Offre offre;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const OffreCarte({
    super.key,
    required this.offre,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.bordure),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.orangeClair,
                    child: Text(
                      offre.initiales,
                      style: const TextStyle(
                        color: AppColors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offre.titre,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.texte,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${offre.entreprise} · ${offre.ville}',
                          style: const TextStyle(
                            color: AppColors.texteGris,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OffreFavoriBouton(
                    isFavorite: isFavorite,
                    onToggle: onFavoriteToggle,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Chip(label: Text(offre.domaine)),
                  Chip(label: Text(offre.dureeLabel)),
                  Chip(label: Text(offre.type)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}