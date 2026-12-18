import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/candidature_provider.dart';
import '../../models/candidature.dart';
import '../../theme.dart';
import 'libelle_statut.dart';
import '../../screens/enterprise/candidature_detail_page.dart';

// Carte d'un candidat dans la liste
class CarteCandidat extends StatelessWidget {
  final Candidature candidature;

  const CarteCandidat({super.key, required this.candidature});

  @override
  Widget build(BuildContext context) {
    // Première lettre du nom pour le petit rond
    final String initiale =
        candidature.nomCandidat.isNotEmpty
            ? candidature.nomCandidat[0].toUpperCase()
            : '?';

    return GestureDetector(
      // Ouvre la page de détail au tap
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => CandidatureDetailPage(candidatureId: candidature.id),
            ),
          ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.blanc,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.bordure),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.orangeClair,
              child: Text(
                initiale,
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
                    candidature.nomCandidat,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.texte,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    candidature.poste,
                    style: const TextStyle(color: AppColors.texteGris),
                  ),
                ],
              ),
            ),
            // Petit badge avec le statut actuel
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.orangeClair,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                libelleStatut(candidature.statut),
                style: const TextStyle(
                  color: AppColors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            // Menu pour changer le statut
            PopupMenuButton<StatutCandidature>(
              icon: const Icon(Icons.more_vert, color: AppColors.texteGris),
              onSelected: (nouveauStatut) {
                context.read<CandidatureProvider>().changerStatut(
                  candidature.id,
                  nouveauStatut,
                );
              },
              itemBuilder: (context) {
                return StatutCandidature.values.map((statut) {
                  return PopupMenuItem<StatutCandidature>(
                    value: statut,
                    child: Text(libelleStatut(statut)),
                  );
                }).toList();
              },
            ),
          ],
        ),
      ),
    );
  }
}
