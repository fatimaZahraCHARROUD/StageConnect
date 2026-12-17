import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/offer.dart';
import '../../providers/auth_provider.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../widgets/offer/offre_detail_candidature_bar.dart';
import '../../widgets/offer/offre_detail_competences.dart';
import '../../widgets/offer/offre_detail_entete.dart';
import '../../widgets/offer/offre_detail_infos.dart';
import '../../widgets/offer/offre_favori_bouton.dart';

class OffreDetailScreen extends StatelessWidget {
  final Offre offre;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const OffreDetailScreen({
    super.key,
    required this.offre,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fond,
      appBar: AppBar(
        title: Text(offre.titre),
        backgroundColor: AppColors.fond,
        actions: [
          OffreFavoriBouton(
            isFavorite: isFavorite,
            onToggle: onToggleFavorite,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OffreDetailEntete(offre: offre),
            const SizedBox(height: 16),
            OffreDetailInfos(offre: offre),
            const SizedBox(height: 16),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.texte,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              offre.description,
              style: const TextStyle(color: AppColors.texte),
            ),
            const SizedBox(height: 16),
            OffreDetailCompetences(competences: offre.competences),
            const Spacer(),
            OffreDetailCandidatureBar(
              onPostuler: () {
                final studentName =
                    context.read<AuthProvider>().currentUser?.nom ?? 'Étudiant';
                context.read<CandidatureProvider>().ajouterCandidature(
                      studentName,
                      offre.titre,
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Candidature envoyée !'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}