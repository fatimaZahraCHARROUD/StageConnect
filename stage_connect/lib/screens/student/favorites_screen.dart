import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/providers/offre_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../theme.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/student/offre/offre_carte.dart';
import 'offre_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final VoidCallback? onGoToOffers;
  const FavoritesScreen({super.key, this.onGoToOffers});

  @override
  Widget build(BuildContext context) {
    final favProvider = context.watch<FavoriteProvider>();
    final offresActives =
        context
            .watch<OffreProvider>()
            .toutes
            .where((o) => o.isActive)
            .map((o) => o.id)
            .toSet();
    //fav de offre active
    final favs =
        favProvider.favorites
            .where((f) => offresActives.contains(f.offre.id))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: const Text('Favoris', style: AppTextStyles.dashboardTitle),
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child:
              favs.isEmpty
                  ? const EmptyState(
                    icon: Icons.favorite_border,
                    message:
                        'Appuyez sur le cœur d\'une offre pour la retrouver facilement.',
                  )
                  : ListView.separated(
                    padding: const EdgeInsets.only(
                      bottom: AppSizes.navHeight + AppSpacing.section * 2,
                    ),
                    itemCount: favs.length,
                    separatorBuilder:
                        (_, __) => const SizedBox(height: AppSpacing.md),
                    itemBuilder: (_, i) {
                      final offre = favs[i].offre;
                      return OffreCarte(
                        offre: offre,
                        isFavorite: true,
                        onFavoriteToggle:
                            () =>
                                context.read<FavoriteProvider>().toggle(offre),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OffreDetailScreen(offre: offre),
                            ),
                          );
                        },
                      );
                    },
                  ),
        ),
      ),
    );
  }
}
