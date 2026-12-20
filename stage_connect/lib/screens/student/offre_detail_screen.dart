import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/offre.dart';
import '../../providers/favorite_provider.dart';
import '../../theme.dart';
import '../../widgets/student/offre/offre_detail_candidature_bar.dart';
import '../../widgets/student/offre/offre_detail_entete.dart';
import '../../widgets/student/offre/offre_favori_bouton.dart';
import 'application_form_screen.dart';
import '../../widgets/common/pill_chip.dart';

class OffreDetailScreen extends StatefulWidget {
  final Offre offre;

  const OffreDetailScreen({super.key, required this.offre});

  @override
  State<OffreDetailScreen> createState() => _OffreDetailScreenState();
}

class _OffreDetailScreenState extends State<OffreDetailScreen> {
  Future<void> _onPostuler() async {
    final applied = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ApplicationFormScreen(offre: widget.offre),
      ),
    );

    if (applied == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Candidature envoyée avec succès !'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final offre = widget.offre;
    final fav = context.watch<FavoriteProvider>();

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        backgroundColor: AppColors.ivory,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          tooltip: 'Retour',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          offre.titre,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.label.copyWith(fontSize: 18),
        ),
        actions: [
          OffreFavoriBouton(
            isFavorite: fav.isFavorite(offre.id),
            onToggle: () => fav.toggle(offre),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            //pour contenu scrollable et une barre fix en bas
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OffreDetailEntete(
                      titre: offre.titre,
                      entreprise: offre.entreprise,
                      datePublication: offre.datePublication,
                      type: offre.type,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Expanded(
                          child: _infoCard(
                            Icons.schedule,
                            'Durée',
                            offre.dureeLabel,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _infoCard(
                            Icons.event_busy_outlined,
                            'Date limite',
                            offre.dateLimite ?? '',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _infoCard(
                            Icons.work_outline,
                            'Mode',
                            offre.modeTravail ?? '',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    const Text(
                      "Descrition",
                      style: AppTextStyles.sectionTitle,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      offre.description ?? '',
                      style: AppTextStyles.body.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    const Text(
                      'Profil recherché',
                      style: AppTextStyles.sectionTitle,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      offre.profilRecherche ?? '',
                      style: AppTextStyles.body.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    const Text(
                      'Compétences requises',
                      style: AppTextStyles.sectionTitle,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final c in offre.competences)
                          PillChip(
                            label: c,
                            backgroundColor: AppColors.ink,
                            textColor: AppColors.white,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    const Text(
                      'Missions principales',
                      style: AppTextStyles.sectionTitle,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    for (final m in offre.missions)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('•  ', style: AppTextStyles.body),
                            Expanded(
                              child: Text(
                                m,
                                style: AppTextStyles.body.copyWith(height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              decoration: BoxDecoration(
                color: AppColors.ivory,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: OffreDetailCandidatureBar(onPostuler: _onPostuler),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String label, String value) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBR,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.coral),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.help),
          const SizedBox(height: 2),
          Text(value, style: AppTextStyles.label),
        ],
      ),
    );
  }
}
