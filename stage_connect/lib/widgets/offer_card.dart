import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/offer.dart';
import '../providers/application_provider.dart';
import '../providers/favorite_provider.dart';
import '../screens/student/application_form_screen.dart';
import '../style_guide.dart';
import 'sc_widgets.dart';

/// Carte d'offre avec cœur favori + bouton Postuler.
/// Réutilisable dans la liste des offres et le dashboard.
class OfferCard extends StatelessWidget {
  final Offer offer;
  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<FavoriteProvider>().isFavorite(offer.id);
    final applied = context.watch<ApplicationProvider>().hasApplied(offer.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SC.blanc,
        borderRadius: BorderRadius.circular(SC.rCarte),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: SC.pechePale,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.business, color: SC.corail),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: SC.encre,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${offer.company} • ${offer.location}',
                      style: SC.aide,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => context.read<FavoriteProvider>().toggle(offer),
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? SC.corail : SC.ardoise,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SCBadge(text: offer.type),
              const Spacer(),
              GestureDetector(
                onTap:
                    applied
                        ? null
                        : () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ApplicationFormScreen(offer: offer),
                          ),
                        ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: applied ? SC.ivoire : SC.encre,
                    borderRadius: BorderRadius.circular(SC.rPilule),
                  ),
                  child: Text(
                    applied ? 'Déjà postulé' : 'Postuler',
                    style: TextStyle(
                      color: applied ? SC.ardoise : SC.blanc,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
