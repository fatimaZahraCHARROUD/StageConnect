import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/offre.dart';
import '../../providers/auth_provider.dart';
import '../../providers/offre_provider.dart';
import '../../theme.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/student/offre/offre_carte.dart';
import 'offer_form_screen.dart';

class CompanyOffersScreen extends StatefulWidget {
  const CompanyOffersScreen({super.key});

  @override
  State<CompanyOffersScreen> createState() => _CompanyOffersScreenState();
}

class _CompanyOffersScreenState extends State<CompanyOffersScreen> {
  bool _activesSeulement = true;

  Future<void> _publier(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OfferFormScreen()),
    );
  }

  Future<void> _modifier(BuildContext context, Offre offre) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OfferFormScreen(offre: offre)),
    );
  }

  Future<void> _supprimer(BuildContext context, Offre offre) async {
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Supprimer ?'),
            content: Text('Supprimer "${offre.titre}" ?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Annuler'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Supprimer'),
              ),
            ],
          ),
    );
    if (ok == true && context.mounted) {
      context.read<OffreProvider>().removeOffre(offre.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final company = context.watch<AuthProvider>().currentUser;
    final provider = context.watch<OffreProvider>();
    if (company == null) {
      return const Scaffold(
        body: Center(child: Text('Utilisateur non connecté')),
      );
    }
    final toutes = provider.offresParEntreprise(company.id);
    final actives = toutes.where((o) => o.isActive).toList();
    final fermees = toutes.where((o) => !o.isActive).toList();
    final liste = _activesSeulement ? actives : fermees;

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: const Text('Mes offres', style: AppTextStyles.dashboardTitle),
        actions: [
          IconButton(
            onPressed: () => _publier(context),
            icon: const Icon(Icons.add_circle, color: AppColors.coral),
            tooltip: 'Publier',
          ),
        ],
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
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _activesSeulement = true),
                    child: PillChip(
                      label: 'Actives · ${actives.length}',
                      backgroundColor:
                          _activesSeulement ? AppColors.coral : AppColors.white,
                      textColor:
                          _activesSeulement ? AppColors.white : AppColors.ink,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _activesSeulement = false),
                    child: PillChip(
                      label: 'Fermées · ${fermees.length}',
                      backgroundColor:
                          !_activesSeulement
                              ? AppColors.coral
                              : AppColors.white,
                      textColor:
                          !_activesSeulement ? AppColors.white : AppColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child:
                    liste.isEmpty
                        ? const EmptyState(
                          icon: Icons.work_outline,
                          message: 'Aucune offre pour le moment',
                        )
                        : ListView.separated(
                          padding: const EdgeInsets.only(
                            bottom: AppSizes.navHeight + AppSpacing.section * 2,
                          ),
                          itemCount: liste.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, i) {
                            final offre = liste[i];
                            return OffreCarte(
                              offre: offre,
                              isFavorite: false,
                              onFavoriteToggle: () {},
                              onTap: () {},
                              actions: PopupMenuButton<String>(
                                icon: const Icon(
                                  Icons.more_horiz,
                                  color: AppColors.slate,
                                ),
                                onSelected: (v) {
                                  if (v == 'edit') _modifier(context, offre);
                                  if (v == 'delete') _supprimer(context, offre);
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
}
