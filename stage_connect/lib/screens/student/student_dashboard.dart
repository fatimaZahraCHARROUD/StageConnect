import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/widgets/common/pill_chip.dart';

import '../../models/candidature.dart';
import '../../providers/auth_provider.dart';
import '../../providers/candidature_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/offre_provider.dart';
import '../../theme.dart';
import '../../widgets/student/offre/offre_carte.dart';
import 'offre_detail_screen.dart';

class StudentDashboard extends StatelessWidget {
  final VoidCallback onProfileTap;

  const StudentDashboard({super.key, required this.onProfileTap});

  void _openDetail(BuildContext context, var offre) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OffreDetailScreen(offre: offre)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final cand = context.watch<CandidatureProvider>();
    final offres = context.watch<OffreProvider>().toutes;
    final fav = context.watch<FavoriteProvider>();

    final mesCand = cand.parEtudiant(user!.id);
    final pfeCount =
        offres.where((o) => o.type == 'Stage PFE' && o.isActive).length;
        
    final activeOffreIds =
        offres.where((o) => o.isActive).map((o) => o.id).toSet();

    int count(StatutCandidature s) =>
        mesCand
            .where((c) => c.statut == s && activeOffreIds.contains(c.offreId))
            .length;

    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bonjour ${user.nom.split(' ')[0]} 👋',
                      style: AppTextStyles.help,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Trouve ton\nstage idéal',
                      style: AppTextStyles.dashboardTitle,
                    ),
                  ],
                ),
                IconButton(
                  tooltip: 'Profil',
                  onPressed: onProfileTap,
                  icon: const Icon(
                    Icons.person_outline,
                    color: AppColors.coral,
                    size: 28,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.peach,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(AppSpacing.sm),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            Container(
              width: double.infinity,
              padding: AppSpacing.card,
              decoration: const BoxDecoration(
                color: AppColors.coral,
                borderRadius: AppRadius.cardBR,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PillChip(
                          label:
                              '$pfeCount PFE disponible${pfeCount > 1 ? 's' : ''}',
                          backgroundColor: AppColors.ink,
                          textColor: AppColors.white,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const Text(
                          'Saison des PFE\n2026 - 2027',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.school, size: 80, color: AppColors.white),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            const Text('Mes candidatures', style: AppTextStyles.sectionTitle),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statusCard(
                  '${count(StatutCandidature.envoyee)}',
                  'Envoyée',
                  AppColors.infoLight,
                  AppColors.info,
                  Icons.send,
                ),
                _statusCard(
                  '${count(StatutCandidature.entretien)}',
                  'Entretien',
                  AppColors.peach,
                  AppColors.coral,
                  Icons.people,
                ),
                _statusCard(
                  '${count(StatutCandidature.acceptee)}',
                  'Acceptée',
                  AppColors.successLight,
                  AppColors.success,
                  Icons.check_circle,
                ),
                _statusCard(
                  '${count(StatutCandidature.refusee)}',
                  'Refusée',
                  AppColors.errorLight,
                  AppColors.error,
                  Icons.cancel,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            const Text('Offres récentes', style: AppTextStyles.sectionTitle),
            const SizedBox(height: AppSpacing.sm),
            for (final o in offres.where((o) => o.isActive).take(2))
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: OffreCarte(
                  offre: o,
                  isFavorite: fav.isFavorite(o.id),
                  onFavoriteToggle: () => fav.toggle(o),
                  onTap: () => _openDetail(context, o),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statusCard(
    String count,
    String label,
    Color bgColor,
    Color iconColor,
    IconData icon,
  ) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBR,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(count, style: AppTextStyles.label.copyWith(fontSize: 18)),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.help.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}
