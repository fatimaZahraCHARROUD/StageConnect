import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favorite_provider.dart';
import '../../style_guide.dart';
import '../../widgets/offer_card.dart';
import '../../widgets/sc_widgets.dart';

class FavoritesScreen extends StatelessWidget {
  /// Callback pour aller à l'onglet "Offres" depuis l'état vide.
  final VoidCallback? onGoToOffers;
  const FavoritesScreen({super.key, this.onGoToOffers});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoriteProvider>().favorites;

    return Scaffold(
      backgroundColor: SC.ivoire,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SC.margeEcran,
            SC.margeEcran,
            SC.margeEcran,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Mes favoris', style: SC.titreEcran),
              const SizedBox(height: 4),
              Text(
                favs.isEmpty
                    ? 'Vos offres sauvegardées apparaîtront ici.'
                    : '${favs.length} offre${favs.length > 1 ? 's' : ''} sauvegardée${favs.length > 1 ? 's' : ''}',
                style: SC.aide,
              ),
              const SizedBox(height: 20),
              Expanded(
                child:
                    favs.isEmpty
                        ? SCEmptyState(
                          icon: Icons.favorite_border,
                          titre: 'Aucun favori',
                          message:
                              'Appuyez sur le cœur d\'une offre pour la retrouver facilement.',
                          actionLabel: 'Explorer les offres',
                          onAction: onGoToOffers,
                        )
                        : ListView.builder(
                          itemCount: favs.length,
                          itemBuilder:
                              (_, i) => OfferCard(offer: favs[i].offer),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
