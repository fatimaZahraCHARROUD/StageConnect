import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/screens/student/application_form_screen.dart';

import '../../models/candidature.dart';
import '../../models/offre.dart';
import '../../providers/auth_provider.dart';
import '../../providers/candidature_provider.dart';
import '../../providers/offre_provider.dart';
import '../../theme.dart';
import '../../utils/date_helpers.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/pill_chip.dart';
import 'offre_detail_screen.dart';

class ApplicationsTrackingScreen extends StatefulWidget {
  const ApplicationsTrackingScreen({super.key});

  @override
  State<ApplicationsTrackingScreen> createState() =>
      _ApplicationsTrackingScreenState();
}

class _ApplicationsTrackingScreenState
    extends State<ApplicationsTrackingScreen> {
  StatutCandidature? _filtre;

  void _openDetail(Candidature c) {
    final offres = context.read<OffreProvider>().toutes;
    Offre? offre;
    for (final o in offres) {
      if (o.id == c.offreId) {
        offre = o;
        break;
      }
    }
    if (offre == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OffreDetailScreen(offre: offre!)),
    );
  }

  Future<void> _openEdit(Candidature c) async {
    // Retrouver l'offre liée
    final offres = context.read<OffreProvider>().toutes;
    Offre? offre;
    for (final o in offres) {
      if (o.id == c.offreId) {
        offre = o;
        break;
      }
    }
    if (offre == null) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ApplicationFormScreen(offre: offre!, candidature: c),
      ),
    );
    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Candidature modifié avec succès !'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  void _confirmerSuppression(Candidature c) {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Supprimer ?'),
            content: Text('Supprimer la candidature pour "${c.poste}" ?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Annuler'),
              ),
              TextButton(
                onPressed: () {
                  context.read<CandidatureProvider>().supprimer(c.id);
                  Navigator.pop(dialogContext);
                },
                child: const Text(
                  'Supprimer',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final provider = context.watch<CandidatureProvider>();
    final offresActives =
        context
            .watch<OffreProvider>()
            .toutes
            .where((o) => o.isActive)
            .map((o) => o.id)
            .toSet();

    final toutes =
        user == null
            ? <Candidature>[]
            : provider
                .parEtudiant(user.id)
                .where((c) => offresActives.contains(c.offreId))
                .toList();
    final liste =
        _filtre == null
            ? toutes
            : toutes.where((c) => c.statut == _filtre).toList();

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        backgroundColor: AppColors.ivory,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Mes candidatures',
          style: AppTextStyles.dashboardTitle,
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _chip('Toutes', _filtre == null, null, () {
                    setState(() => _filtre = null);
                  }),
                  for (final s in StatutCandidature.values)
                    _chip(
                      libelleStatut(s),
                      _filtre == s,
                      couleurStatut(s),
                      () => setState(() => _filtre = s),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child:
                    liste.isEmpty
                        ? const EmptyState(
                          message: 'Aucune candidature pour le moment',
                          icon: Icons.description_outlined,
                        )
                        : ListView.separated(
                          padding: const EdgeInsets.only(
                            bottom: AppSizes.navHeight + AppSpacing.section * 2,
                          ),
                          itemCount: liste.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(height: AppSpacing.md),
                          itemBuilder: (_, i) {
                            final c = liste[i];
                            final color = couleurStatut(c.statut);
                            return GestureDetector(
                              onTap: () => _openDetail(c),
                              child: Container(
                                padding: AppSpacing.card,
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: AppRadius.cardBR,
                                  boxShadow: AppShadows.soft,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            c.poste,
                                            style: AppTextStyles.label,
                                          ),
                                          const SizedBox(height: AppSpacing.xs),
                                          Text(
                                            'Envoyée le ${formatDate(c.dateEnvoi)}',
                                            style: AppTextStyles.help,
                                          ),
                                        ],
                                      ),
                                    ),
                                    PillChip(
                                      label: libelleStatut(c.statut),
                                      backgroundColor: color.withValues(
                                        alpha: 0.15,
                                      ),
                                      textColor: color,
                                    ),
                                    PopupMenuButton<String>(
                                      icon: const Icon(
                                        Icons.more_vert,
                                        color: AppColors.slate,
                                      ),
                                      onSelected: (v) {
                                        if (v == 'edit') _openEdit(c);
                                        if (v == 'delete')
                                          _confirmerSuppression(c);
                                      },
                                      itemBuilder:
                                          (_) => const [
                                            PopupMenuItem(
                                              value: 'edit',
                                              child: Text('Modifier'),
                                            ),
                                            PopupMenuItem(
                                              value: 'delete',
                                              child: Text('Supprimer'),
                                            ),
                                          ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(
    String label,
    bool active,
    Color? activeColor,
    VoidCallback onTap,
  ) {
    final color = activeColor ?? AppColors.coral;
    return GestureDetector(
      onTap: onTap,
      child: PillChip(
        label: label,
        backgroundColor: active ? color : AppColors.white,
        textColor: active ? AppColors.white : AppColors.slate,
      ),
    );
  }
}
