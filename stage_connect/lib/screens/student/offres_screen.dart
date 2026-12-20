import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/offre.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/offre_provider.dart';
import '../../theme.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/search _bar.dart';
import '../../widgets/student/offre/offre_carte.dart';
import '../../widgets/student/offre/offre_filtre_deroulant.dart';
import 'offre_detail_screen.dart';

class OffresScreen extends StatelessWidget {
  const OffresScreen({super.key});

  void _openDetail(BuildContext context, Offre offre) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OffreDetailScreen(offre: offre)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OffreProvider>();
    final favProvider = context.watch<FavoriteProvider>();
    final offres = provider.offresFiltrees.where((o) => o.isActive).toList();

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: const Text('Offres', style: AppTextStyles.dashboardTitle),
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BarreRecherche(onChanged: provider.setRecherche),
              const SizedBox(height: AppSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: OffreFiltreDeroulant(
                      label: 'Domaine',
                      items: provider.domaines,
                      value: provider.domaineChoisi,
                      black: true,
                      onChanged: (v) {
                        if (v != null) provider.choisirDomaine(v);
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: OffreFiltreDeroulant(
                      label: 'Durée',
                      items: OffreProvider.durees,
                      value: provider.dureeChoisie,
                      onChanged: (v) {
                        if (v != null) provider.choisirDuree(v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              Expanded(
                child:
                    offres.isEmpty
                        ? const EmptyState(
                          icon: Icons.search_off,
                          title: 'Aucune offre',
                          message:
                              'Aucune offre ne correspond à vos critères de recherche.',
                        )
                        : ListView.separated(
                          padding: const EdgeInsets.only(
                            bottom: AppSizes.navHeight + AppSpacing.section * 2,
                          ),
                          itemCount: offres.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, index) {
                            final offre = offres[index];
                            return OffreCarte(
                              offre: offre,
                              isFavorite: favProvider.isFavorite(offre.id),
                              onFavoriteToggle: () => favProvider.toggle(offre),
                              onTap: () => _openDetail(context, offre),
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
