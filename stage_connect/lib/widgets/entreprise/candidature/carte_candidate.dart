import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/candidature.dart';
import '../../../providers/candidature_provider.dart';
import '../../../theme.dart';
import '../../../screens/entreprise/candidature_detail_page.dart';
import '../../../data/data.dart';

class CarteCandidat extends StatelessWidget {
  final Candidature candidature;

  const CarteCandidat({super.key, required this.candidature});

  Color get _couleurStatut {
    switch (candidature.statut) {
      case StatutCandidature.envoyee:
        return AppColors.info;
      case StatutCandidature.entretien:
        return AppColors.coral;
      case StatutCandidature.acceptee:
        return AppColors.success;
      case StatutCandidature.refusee:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final etudiant = seedUsers.firstWhere(
      (u) => u.id == candidature.etudiantId,
    );

    final nomEtudiant = etudiant.nom;

    final initiale =
        nomEtudiant.isNotEmpty ? nomEtudiant[0].toUpperCase() : '?';

    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => CandidatureDetailPage(candidatureId: candidature.id),
            ),
          ),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.cardBR,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.peach,
              child: Text(
                initiale,
                style: const TextStyle(
                  color: AppColors.coral,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nomEtudiant,
                    style: AppTextStyles.label.copyWith(fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    candidature.poste,
                    style: AppTextStyles.help,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            // Badge statut coloré
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: _couleurStatut.withValues(alpha: 0.15),
                borderRadius: AppRadius.pillBR,
              ),
              child: Text(
                libelleStatut(candidature.statut),
                style: TextStyle(
                  color: _couleurStatut,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Menu pour changer le statut
            PopupMenuButton<StatutCandidature>(
              icon: const Icon(Icons.more_vert, color: AppColors.slate),
              onSelected:
                  (nouveauStatut) => context
                      .read<CandidatureProvider>()
                      .changerStatut(candidature.id, nouveauStatut),
              itemBuilder:
                  (context) =>
                      StatutCandidature.values
                          .map(
                            (statut) => PopupMenuItem<StatutCandidature>(
                              value: statut,
                              child: Text(libelleStatut(statut)),
                            ),
                          )
                          .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
