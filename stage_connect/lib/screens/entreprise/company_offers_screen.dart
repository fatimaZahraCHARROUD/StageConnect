import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/offer.dart';
import '../../providers/auth_provider.dart';
import '../../providers/offer_provider.dart';
import '../../theme.dart';
import 'offer_form_screen.dart';

class CompanyOffersScreen extends StatefulWidget {
  const CompanyOffersScreen({super.key});

  @override
  State<CompanyOffersScreen> createState() => _CompanyOffersScreenState();
}

class _CompanyOffersScreenState extends State<CompanyOffersScreen> {
  bool _showActive = true;

  Future<void> _openForm({Offer? offer}) async {
    final result = await Navigator.push<Offer>(
      context,
      MaterialPageRoute(builder: (_) => OfferFormScreen(offer: offer)),
    );
    if (!mounted || result == null) return;

    final provider = context.read<OfferProvider>();
    if (offer == null) {
      provider.addOffer(result);
    } else {
      provider.updateOffer(result);
    }
    setState(() => _showActive = result.isActive);
  }

  Future<void> _deleteOffer(Offer offer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: AppColors.white,
            title: const Text('Supprimer cette offre ?'),
            content: Text('« ${offer.title} » sera supprimée.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: AppColors.slate),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Supprimer',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
    );

    if (confirmed == true && mounted) {
      context.read<OfferProvider>().removeOffer(offer.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final company = context.watch<AuthProvider>().currentUser;
    if (company == null || !company.isEntreprise) {
      return const SafeArea(
        child: Center(child: Text('Connectez-vous à un compte entreprise.')),
      );
    }

    return Consumer<OfferProvider>(
      builder: (context, provider, child) {
        final offers = provider.offersByCompany(company.id);
        final activeCount = provider.activeCount(company.id);
        final closedCount = provider.closedCount(company.id);
        final filteredOffers =
            offers.where((offer) => offer.isActive == _showActive).toList();

        return SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSizes.navHeight + AppSpacing.section * 2,
            ),
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mes offres', style: AppTextStyles.screenTitle),
                        SizedBox(height: AppSpacing.xs),
                        Text(
                          'Consultez et gérez vos annonces.',
                          style: AppTextStyles.help,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilledButton.icon(
                    onPressed: () => _openForm(),
                    icon: const Icon(Icons.add, size: 20),
                    label: const Text('Publier'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      backgroundColor: AppColors.coral,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              _OfferFilter(
                showActive: _showActive,
                activeCount: activeCount,
                closedCount: closedCount,
                onChanged: (value) => setState(() => _showActive = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (filteredOffers.isEmpty)
                _OffersEmptyState(
                  showActive: _showActive,
                  onPublish: () => _openForm(),
                )
              else
                for (final offer in filteredOffers)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: _OfferCard(
                      offer: offer,
                      onEdit: () => _openForm(offer: offer),
                      onDelete: () => _deleteOffer(offer),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _OfferFilter extends StatelessWidget {
  final bool showActive;
  final int activeCount;
  final int closedCount;
  final ValueChanged<bool> onChanged;

  const _OfferFilter({
    required this.showActive,
    required this.activeCount,
    required this.closedCount,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.pillBR,
      ),
      child: Row(
        children: [
          Expanded(
            child: _FilterButton(
              label: 'Actives · $activeCount',
              selected: showActive,
              onPressed: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _FilterButton(
              label: 'Fermées · $closedCount',
              selected: !showActive,
              onPressed: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  const _FilterButton({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 48),
        backgroundColor: selected ? AppColors.ink : Colors.transparent,
        foregroundColor: selected ? AppColors.white : AppColors.slate,
        shape: const StadiumBorder(),
        textStyle: AppTextStyles.label,
      ),
      child: FittedBox(child: Text(label)),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final Offer offer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _OfferCard({
    required this.offer,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final initials = offer.candidateInitials.take(3).toList();
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.navBR,
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _StatusChip(isActive: offer.isActive),
              const Spacer(),
              Flexible(
                child: Text(
                  offer.dateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.help,
                  textAlign: TextAlign.end,
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Actions sur l’offre',
                icon: const Icon(Icons.more_horiz, color: AppColors.slate),
                onSelected: (action) {
                  if (action == 'edit') onEdit();
                  if (action == 'delete') onDelete();
                },
                itemBuilder:
                    (context) => const [
                      PopupMenuItem(value: 'edit', child: Text('Modifier')),
                      PopupMenuItem(value: 'delete', child: Text('Supprimer')),
                    ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            offer.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _InfoChip(
                icon: Icons.access_time,
                label: '${offer.durationMonths} mois',
              ),
              _InfoChip(icon: Icons.school_outlined, label: offer.type),
              _InfoChip(
                icon: Icons.location_on_outlined,
                label: offer.location,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              if (initials.isNotEmpty) ...[
                SizedBox(
                  width: initials.length * 22.0 + 8,
                  height: 32,
                  child: Stack(
                    children: [
                      for (var index = 0; index < initials.length; index++)
                        Positioned(
                          left: index * 20,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: _avatarColors[index],
                            child: Text(
                              initials[index],
                              style: AppTextStyles.nav.copyWith(
                                color: AppColors.ink,
                                fontSize: 9,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Expanded(
                child: Text(
                  '${offer.candidateCount} candidatures',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label,
                ),
              ),
              const Icon(Icons.arrow_forward, color: AppColors.ink),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool isActive;

  const _StatusChip({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final background = isActive ? AppColors.successLight : AppColors.border;
    final foreground = isActive ? AppColors.success : AppColors.slate;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillBR,
      ),
      child: Text(
        isActive ? '● Active' : '● Fermée',
        style: AppTextStyles.label.copyWith(color: foreground, fontSize: 12),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.ivory,
        borderRadius: AppRadius.pillBR,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.slate),
          const SizedBox(width: AppSpacing.xs),
          Text(label, style: AppTextStyles.label.copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}

class _OffersEmptyState extends StatelessWidget {
  final bool showActive;
  final VoidCallback onPublish;

  const _OffersEmptyState({required this.showActive, required this.onPublish});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.navBR,
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          Image.asset(
            'assets/images/mascotte_offre.png',
            width: 112,
            height: 112,
            cacheWidth: 336,
            cacheHeight: 336,
            fit: BoxFit.contain,
            errorBuilder:
                (context, error, stackTrace) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            showActive ? 'Aucune offre active' : 'Aucune offre fermée',
            textAlign: TextAlign.center,
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            showActive
                ? 'Publiez une offre pour recevoir des candidatures.'
                : 'Vos offres fermées apparaîtront ici.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.slate),
          ),
          if (showActive) ...[
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: onPublish,
              icon: const Icon(Icons.add),
              label: const Text('Publier une offre'),
            ),
          ],
        ],
      ),
    );
  }
}

const _avatarColors = [
  AppColors.infoLight,
  AppColors.successLight,
  AppColors.peach,
];
