import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/data.dart';
import '../../models/candidature.dart';
import '../../models/user.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/info_row.dart';
import '../../widgets/common/initials_avatar.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/primary_button.dart';

class CandidatureDetailPage extends StatelessWidget {
  final String candidatureId;

  const CandidatureDetailPage({super.key, required this.candidatureId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CandidatureProvider>();
    final Candidature? candidature =
        provider.candidatures.where((c) => c.id == candidatureId).firstOrNull;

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
        title: const Text('Candidature', style: AppTextStyles.sectionTitle),
      ),
      body: SafeArea(
        top: false,
        child:
            candidature == null
                ? const EmptyState(
                  message: 'Candidature introuvable.',
                  icon: Icons.description_outlined,
                )
                : _Contenu(candidature: candidature),
      ),
    );
  }
}

class _Contenu extends StatelessWidget {
  final Candidature candidature;

  const _Contenu({required this.candidature});

  User? get _etudiant {
    for (final u in seedUsers) {
      if (u.id == candidature.etudiantId) return u;
    }
    return null;
  }

  String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    final etudiant = _etudiant;

    if (etudiant == null) {
      return const EmptyState(
        message: 'Profil du candidat introuvable.',
        icon: Icons.person_off_outlined,
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        // Carte candidat
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.cardBR,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              InitialsAvatar(
                name: etudiant.nom,
                size: 56,
                backgroundColor: AppColors.peach,
                textColor: AppColors.coral,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      etudiant.nom,
                      style: AppTextStyles.subtitle.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(candidature.poste, style: AppTextStyles.help),
                  ],
                ),
              ),
              PillChip(
                label: libelleStatut(candidature.statut),
                backgroundColor: AppColors.peach,
                textColor: AppColors.coral,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),

        // Informations candidature
        const Text('Informations', style: AppTextStyles.sectionTitle),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.cardBR,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              InfoRow(Icons.work_outline, 'Poste', candidature.poste),
              InfoRow(
                Icons.calendar_today_outlined,
                'Reçue le',
                _date(candidature.dateEnvoi),
              ),
              InfoRow(
                Icons.flag_outlined,
                'Statut',
                libelleStatut(candidature.statut),
              ),
              InfoRow(
                Icons.phone_outlined,
                'Téléphone',
                candidature.telephone,
                isLast: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),

        // Profil du candidat
        const Text('Profil du candidat', style: AppTextStyles.sectionTitle),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.cardBR,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              InfoRow(Icons.school_outlined, 'École', etudiant.ecole),
              InfoRow(Icons.menu_book_outlined, 'Année', etudiant.annee),
              InfoRow(
                Icons.category_outlined,
                'Domaine',
                etudiant.domaine,
                isLast:
                    etudiant.description == null ||
                    etudiant.description!.trim().isEmpty,
              ),
              if (etudiant.description != null &&
                  etudiant.description!.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      etudiant.description!,
                      style: AppTextStyles.body.copyWith(height: 1.4),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),

        if (etudiant.competences.isNotEmpty) ...[
          const Text('Compétences', style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final c in etudiant.competences)
                PillChip(
                  label: c,
                  backgroundColor: AppColors.white,
                  textColor: AppColors.ink,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],

        if (etudiant.langues.isNotEmpty) ...[
          const Text('Langues', style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final l in etudiant.langues)
                PillChip(
                  label: l,
                  backgroundColor: AppColors.white,
                  textColor: AppColors.ink,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],

        // Lettre de motivation
        if (candidature.lettreMotivation.trim().isNotEmpty) ...[
          const Text('Lettre de motivation', style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.cardBR,
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              candidature.lettreMotivation,
              style: AppTextStyles.body.copyWith(height: 1.45),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],

        // Changer le statut
        const Text('Changer le statut', style: AppTextStyles.sectionTitle),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final statut in StatutCandidature.values)
              GestureDetector(
                onTap:
                    () => context.read<CandidatureProvider>().changerStatut(
                      candidature.id,
                      statut,
                    ),
                child: PillChip(
                  label: libelleStatut(statut),
                  backgroundColor:
                      candidature.statut == statut
                          ? AppColors.coral
                          : AppColors.white,
                  textColor:
                      candidature.statut == statut
                          ? AppColors.white
                          : AppColors.ink,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),

        // Supprimer
        PrimaryButton(
          label: 'Supprimer la candidature',
          onPressed: () => _confirmerSuppression(context),
        ),
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }

  Future<void> _confirmerSuppression(BuildContext context) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: AppColors.white,
            title: const Text('Supprimer ?'),
            content: const Text(
              'Cette candidature sera définitivement supprimée.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: AppColors.slate),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text(
                  'Supprimer',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
    );
    if (confirme == true && context.mounted) {
      context.read<CandidatureProvider>().supprimer(candidature.id);
      Navigator.pop(context);
    }
  }
}
