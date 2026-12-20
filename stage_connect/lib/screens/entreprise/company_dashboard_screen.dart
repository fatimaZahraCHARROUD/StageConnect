import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/candidature.dart';
import '../../providers/auth_provider.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../utils/date_helpers.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/initials_avatar.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/stat_card.dart';
import 'candidature_detail_page.dart';
import '../../providers/offre_provider.dart';
import 'offer_form_screen.dart';

const int _candidatesTab = 2;

class CompanyDashboardScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const CompanyDashboardScreen({super.key, required this.onNavigate});

  void _openAddOffer(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OfferFormScreen()),
    );
  }

  void _openDetail(BuildContext context, Candidature c) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CandidatureDetailPage(candidatureId: c.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final company = context.watch<AuthProvider>().currentUser;
    final provider = context.watch<CandidatureProvider>();

    final offerProvider = context.watch<OffreProvider>();
    // Offres ACTIVES de l'entreprise
    final offresEntreprise =
        offerProvider
            .offresParEntreprise(company?.id ?? '')
            .where((o) => o.isActive)
            .toList();
    final offreIds = offresEntreprise.map((o) => o.id).toSet();

    //Candidatures de CES offres
    final candidatures =
        provider.candidatures
            .where((c) => offreIds.contains(c.offreId))
            .toList();

    final activeOffers = offerProvider.activeCount(company?.id ?? '');

    final newCount =
        candidatures.where((c) => c.statut == StatutCandidature.envoyee).length;
    final interviewCount =
        candidatures
            .where((c) => c.statut == StatutCandidature.entretien)
            .length;
    final acceptedCount =
        candidatures
            .where((c) => c.statut == StatutCandidature.acceptee)
            .length;

    //Entretiens à venir triés par date
    final upcomingInterviews =
        candidatures
            .where(
              (c) =>
                  c.statut == StatutCandidature.entretien &&
                  c.dateEntretien != null,
            )
            .toList()
          ..sort((a, b) => a.dateEntretien!.compareTo(b.dateEntretien!));
    //Candidatures récentes triées par date d'envoi décroissante
    final recent = [...candidatures]
      ..sort((a, b) => b.dateEnvoi.compareTo(a.dateEnvoi));

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xxl,
          AppSpacing.xxl,
          AppSpacing.xxl,
          AppSizes.navHeight + AppSpacing.section * 2,
        ),
        children: [
          _Header(
            companyName: company?.nom ?? '',
            onAdd: () => _openAddOffer(context),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _HeroCard(
            newCount: newCount,
            onTap: () => onNavigate(_candidatesTab),
          ),
          const SizedBox(height: AppSpacing.md),
          _StatsGrid(
            activeOffers: activeOffers,
            total: candidatures.length,
            interviews: interviewCount,
            accepted: acceptedCount,
            onCandidatesTap: () => onNavigate(_candidatesTab),
          ),
          const SizedBox(height: AppSpacing.section),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Entretiens à venir',
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              TextButton(
                onPressed: () => onNavigate(_candidatesTab),
                child: const Text('Tout voir'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (upcomingInterviews.isEmpty)
            const EmptyState(
              message: 'Aucun entretien prévu',
              icon: Icons.event_available_outlined,
            )
          else
            for (final c in upcomingInterviews.take(3))
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _InterviewCard(
                  candidature: c,
                  onTap: () => _openDetail(context, c),
                ),
              ),
          const SizedBox(height: AppSpacing.xl),
          const Text(
            'Dernières candidatures',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppSpacing.md),
          if (recent.isEmpty)
            const EmptyState(
              message: 'Aucune candidature reçue pour le moment',
              icon: Icons.groups_outlined,
            )
          else
            for (final c in recent.take(3))
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _RecentApplicationCard(
                  candidature: c,
                  onTap: () => _openDetail(context, c),
                ),
              ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String companyName;
  final VoidCallback onAdd;

  const _Header({required this.companyName, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Espace recruteur',
                style: AppTextStyles.body.copyWith(color: AppColors.slate),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                companyName,
                style: AppTextStyles.screenTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Container(
          width: AppSizes.fab,
          height: AppSizes.fab,
          decoration: const BoxDecoration(
            color: AppColors.ink,
            shape: BoxShape.circle,
            boxShadow: AppShadows.strong,
          ),
          child: IconButton(
            tooltip: 'Publier une offre',
            icon: const Icon(Icons.add, color: AppColors.white, size: 32),
            onPressed: onAdd,
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  final int newCount;
  final VoidCallback onTap;

  const _HeroCard({required this.newCount, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasNew = newCount > 0;
    final chipLabel = newCount == 1 ? '1 nouvelle' : '$newCount nouvelles';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          borderRadius: AppRadius.navBR,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.coral, AppColors.coral.withValues(alpha: 0.85)],
          ),
        ),
        child: Row(
          children: [
            if (hasNew) ...[
              PillChip(
                label: chipLabel,
                backgroundColor: AppColors.ink,
                textColor: AppColors.white,
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final int activeOffers;
  final int total;
  final int interviews;
  final int accepted;
  final VoidCallback onCandidatesTap;

  const _StatsGrid({
    required this.activeOffers,
    required this.total,
    required this.interviews,
    required this.accepted,
    required this.onCandidatesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                dark: true,
                icon: Icons.work,
                iconColor: AppColors.coral,
                iconBackground: AppColors.coral.withValues(alpha: 0.25),
                value: activeOffers,
                caption: 'Offres actives',
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(
                icon: Icons.groups,
                iconColor: AppColors.info,
                iconBackground: AppColors.infoLight,
                value: total,
                caption: 'Candidatures',
                onTap: onCandidatesTap,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.event_available,
                iconColor: AppColors.coral,
                iconBackground: AppColors.peach,
                value: interviews,
                caption: 'Entretiens',
                onTap: onCandidatesTap,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(
                icon: Icons.check_circle,
                iconColor: AppColors.success,
                iconBackground: AppColors.successLight,
                value: accepted,
                caption: accepted == 1 ? 'Acceptée' : 'Acceptées',
                onTap: onCandidatesTap,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InterviewCard extends StatelessWidget {
  final Candidature candidature;
  final VoidCallback onTap;

  const _InterviewCard({required this.candidature, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final date = candidature.dateEntretien!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: const BoxDecoration(
          color: AppColors.peach,
          borderRadius: AppRadius.navBR,
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: AppRadius.cardBR,
              ),
              child: Column(
                children: [
                  Text(dayAbbreviation(date), style: AppTextStyles.help),
                  Text('${date.day}', style: AppTextStyles.sectionTitle),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            InitialsAvatar(name: candidature.etudiantNom, size: 40),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    candidature.etudiantNom,
                    style: AppTextStyles.label.copyWith(fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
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
            PillChip(label: formatTime(date)),
          ],
        ),
      ),
    );
  }
}

class _RecentApplicationCard extends StatelessWidget {
  final Candidature candidature;
  final VoidCallback onTap;

  const _RecentApplicationCard({
    required this.candidature,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.card,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.navBR,
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: [
            InitialsAvatar(
              name: candidature.etudiantNom,
              backgroundColor: AppColors.ivory,
              textColor: AppColors.ink,
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    candidature.etudiantNom,
                    style: AppTextStyles.label.copyWith(fontSize: 16),
                  ),
                  Text(
                    '${libelleStatut(candidature.statut)} · ${candidature.poste}',
                    style: AppTextStyles.help,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.slate),
          ],
        ),
      ),
    );
  }
}
