import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/offer.dart';
import '../../providers/offer_provider.dart';
import '../../theme.dart';
import '../../widgets/offer/offre_barre_recherche.dart';
import '../../widgets/offer/offre_carte.dart';
import '../../widgets/offer/offre_etat_vide.dart';
import '../../widgets/offer/offre_filtre_ligne.dart';
import 'offre_detail_screen.dart';

class OffresScreen extends StatefulWidget {
  const OffresScreen({super.key});

  @override
  State<OffresScreen> createState() => _OffresScreenState();
}

class _OffresScreenState extends State<OffresScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _localFavorites = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_localFavorites.contains(id)) {
        _localFavorites.remove(id);
      } else {
        _localFavorites.add(id);
      }
    });
  }

  void _openDetail(BuildContext context, Offre offre) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OffreDetailScreen(
          offre: offre,
          isFavorite: _localFavorites.contains(offre.id),
          onToggleFavorite: () => _toggleFavorite(offre.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OffreProvider>();
    final offres = provider.offresFiltrees;

    return Scaffold(
      backgroundColor: AppColors.fond,
      appBar: AppBar(
        title: const Text('Offres de stage'),
        backgroundColor: AppColors.fond,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${offres.length} offre(s) trouvée(s)',
              style: const TextStyle(color: AppColors.texteGris),
            ),
            const SizedBox(height: 10),
            OffreBarreRecherche(
              controller: _searchController,
              onChanged: provider.setRecherche,
              onClear: () {
                _searchController.clear();
                provider.setRecherche('');
              },
            ),
            const SizedBox(height: 10),
            OffreFiltreLigne(
              items: provider.domaines,
              selectedItem: provider.domaineChoisi,
              onSelected: provider.choisirDomaine,
            ),
            const SizedBox(height: 8),
            OffreFiltreLigne(
              items: OffreProvider.durees,
              selectedItem: provider.dureeChoisie,
              onSelected: provider.choisirDuree,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: offres.isEmpty
                  ? OffreEtatVide(
                      onReset: () {
                        _searchController.clear();
                        provider.reinitialiserFiltres();
                      },
                    )
                  : ListView.builder(
                      itemCount: offres.length,
                      itemBuilder: (context, index) {
                        final offre = offres[index];
                        return OffreCarte(
                          offre: offre,
                          isFavorite: _localFavorites.contains(offre.id),
                          onFavoriteToggle: () => _toggleFavorite(offre.id),
                          onTap: () => _openDetail(context, offre),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}